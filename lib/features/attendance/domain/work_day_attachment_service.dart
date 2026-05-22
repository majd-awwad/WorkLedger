import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:workledger/core/constants/app_constants.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/attendance/data/work_day_repository.dart';

class WorkDayAttachmentInput {
  const WorkDayAttachmentInput({
    required this.sourcePath,
    required this.fileType,
    this.originalName,
  });

  final String sourcePath;
  final AttachmentFileType fileType;
  final String? originalName;
}

typedef AttachmentNowProvider = DateTime Function();

class WorkDayAttachmentService {
  WorkDayAttachmentService({
    required WorkDayRepository repository,
    required TransactionRunner transactionRunner,
    required int profileId,
    AttachmentNowProvider? now,
  })  : _repository = repository,
        _transactionRunner = transactionRunner,
        _profileId = profileId,
        _now = now ?? DateTime.now;

  final WorkDayRepository _repository;
  final TransactionRunner _transactionRunner;
  final int _profileId;
  final AttachmentNowProvider _now;

  Stream<List<Attachment>> watchAttachments(int workDayId) {
    return _repository.watchAttachments(workDayId);
  }

  Future<int> addAttachment({
    required int workDayId,
    required WorkDayAttachmentInput input,
  }) async {
    final ids = await addAttachments(workDayId: workDayId, inputs: [input]);
    return ids.single;
  }

  Future<List<int>> addAttachments({
    required int workDayId,
    required List<WorkDayAttachmentInput> inputs,
  }) async {
    if (inputs.isEmpty) {
      return <int>[];
    }

    for (final input in inputs) {
      _validateInput(input);
    }

    final existing = await _repository.watchAttachments(workDayId).first;
    _validateCounts(existing, inputs);

    final now = _now();
    final stored = <_StoredAttachment>[];

    try {
      for (var i = 0; i < inputs.length; i++) {
        final input = inputs[i];
        stored.add(await _storeAttachment(workDayId, input, now, i));
      }

      final createdAt = TimeHelpers.toUtc(now);
      final ids = <int>[];

      await _transactionRunner.run(() async {
        for (final item in stored) {
          final entry = AttachmentsCompanion.insert(
            parentType: AttachmentParentType.workDay,
            parentId: workDayId,
            filePath: item.path,
            fileType: item.fileType,
            originalName: item.originalName,
            sizeBytes: item.sizeBytes,
            compressed: item.compressed,
            status: RecordStatus.active,
            createdAt: createdAt,
            deletedAt: const Value.absent(),
            archivedAt: const Value.absent(),
          );
          ids.add(await _repository.addAttachment(entry));
        }
      });

      return ids;
    } catch (error) {
      await _deleteStoredFiles(stored);
      rethrow;
    }
  }

  Future<void> deleteAttachment(Attachment attachment) async {
    await _deleteFileIfExists(attachment.filePath);
    await _repository.deleteAttachment(attachment.id);
  }

  void _validateInput(WorkDayAttachmentInput input) {
    if (input.sourcePath.trim().isEmpty) {
      throw ArgumentError.value(input.sourcePath, 'sourcePath');
    }
  }

  void _validateCounts(
    List<Attachment> existing,
    List<WorkDayAttachmentInput> incoming,
  ) {
    final active = existing.where((attachment) {
      return attachment.status == RecordStatus.active;
    });

    final existingImages =
        active.where((attachment) => attachment.fileType == AttachmentFileType.image).length;
    final existingPdfs =
        active.where((attachment) => attachment.fileType == AttachmentFileType.pdf).length;

    final incomingImages = incoming
        .where((attachment) => attachment.fileType == AttachmentFileType.image)
        .length;
    final incomingPdfs = incoming
        .where((attachment) => attachment.fileType == AttachmentFileType.pdf)
        .length;

    if (existingImages + incomingImages > AppConstants.maxWorkDayImages) {
      throw StateError('Work day image attachment limit exceeded');
    }
    if (existingPdfs + incomingPdfs > AppConstants.maxWorkDayPdfs) {
      throw StateError('Work day PDF attachment limit exceeded');
    }
  }

  Future<_StoredAttachment> _storeAttachment(
    int workDayId,
    WorkDayAttachmentInput input,
    DateTime batchTimestamp,
    int index,
  ) async {
    final sourceFile = File(input.sourcePath);
    if (!await sourceFile.exists()) {
      throw ArgumentError.value(input.sourcePath, 'sourcePath', 'File not found');
    }

    final originalName = input.originalName ?? p.basename(input.sourcePath);
    final directory = await _ensureWorkDayDirectory(workDayId);
    final targetPath = _buildTargetPath(
      directory.path,
      input.fileType,
      batchTimestamp,
      index,
    );

    if (input.fileType == AttachmentFileType.pdf) {
      final copied = await sourceFile.copy(targetPath);
      final sizeBytes = await copied.length();
      return _StoredAttachment(
        fileType: AttachmentFileType.pdf,
        path: copied.path,
        sizeBytes: sizeBytes,
        originalName: originalName,
        compressed: false,
      );
    }

    final compressed = await _compressImage(
      sourcePath: input.sourcePath,
      targetPath: targetPath,
    );
    final sizeBytes = await compressed.length();

    return _StoredAttachment(
      fileType: AttachmentFileType.image,
      path: compressed.path,
      sizeBytes: sizeBytes,
      originalName: originalName,
      compressed: true,
    );
  }

  Future<File> _compressImage({
    required String sourcePath,
    required String targetPath,
  }) async {
    final maxWidth = AppConstants.attachmentImageMaxWidthPx;
    final targetWidth = maxWidth;
    final targetHeight = maxWidth;

    final maxBytes = AppConstants.attachmentImageMaxKb * 1024;
    var quality = 80;

    while (true) {
      final output = await FlutterImageCompress.compressAndGetFile(
        sourcePath,
        targetPath,
        minWidth: targetWidth,
        minHeight: targetHeight,
        quality: quality,
        format: CompressFormat.jpeg,
      );

      if (output == null) {
        throw StateError('Image compression failed');
      }

      final outputFile = File(output.path);
      final sizeBytes = await outputFile.length();
      if (sizeBytes <= maxBytes || quality <= 40) {
        return outputFile;
      }

      quality -= 10;
    }
  }

  Future<Directory> _ensureWorkDayDirectory(int workDayId) async {
    final docs = await getApplicationDocumentsDirectory();
    final directory = Directory(
      p.join(
        docs.path,
        'attachments',
        'profile_$_profileId',
        'work_days',
        workDayId.toString(),
      ),
    );

    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }

    return directory;
  }

  String _buildTargetPath(
    String directory,
    AttachmentFileType fileType,
    DateTime timestamp,
    int index,
  ) {
    final extension = fileType == AttachmentFileType.pdf ? 'pdf' : 'jpg';
    final stamp = timestamp.microsecondsSinceEpoch;
    return p.join(directory, 'attachment_${stamp}_$index.$extension');
  }

  Future<void> _deleteStoredFiles(List<_StoredAttachment> stored) async {
    for (final item in stored) {
      await _deleteFileIfExists(item.path);
    }
  }

  Future<void> _deleteFileIfExists(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }
}

class _StoredAttachment {
  const _StoredAttachment({
    required this.fileType,
    required this.path,
    required this.sizeBytes,
    required this.originalName,
    required this.compressed,
  });

  final AttachmentFileType fileType;
  final String path;
  final int sizeBytes;
  final String originalName;
  final bool compressed;
}
