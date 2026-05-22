import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:archive/archive.dart';
import 'package:archive/archive_io.dart';
import 'package:cryptography/cryptography.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:workledger/core/constants/app_constants.dart';
import 'package:workledger/core/database/database_paths.dart';
import 'package:workledger/features/backup/domain/backup_models.dart';

class BackupService {
  BackupService({
    int? pbkdf2Iterations,
  }) : _pbkdf2Iterations = pbkdf2Iterations ?? 100000;

  final int _pbkdf2Iterations;

  Future<BackupExportPayload> createEncryptedBackup({
    required int profileId,
    required String password,
    String? appVersion,
  }) async {
    final dbPath = await DatabasePaths.profileDbPath(profileId);
    final dbFile = File(dbPath);
    if (!await dbFile.exists()) {
      throw StateError('Profile database not found');
    }

    final stagingDir = await _createStagingDir();
    final dbFileName = p.basename(dbPath);
    final dbStagedPath = p.join(stagingDir.path, dbFileName);
    await dbFile.copy(dbStagedPath);

    final attachmentsSource = await _profileAttachmentsDir(profileId);
    final attachmentsStaging = Directory(p.join(stagingDir.path, 'attachments'));
    if (await attachmentsSource.exists()) {
      await _copyDirectory(attachmentsSource, attachmentsStaging);
    }

    final attachmentChecksums =
        await _buildAttachmentChecksums(attachmentsStaging);

    final manifest = BackupManifest(
      schemaVersion: AppConstants.dbSchemaVersion,
      appVersion: appVersion ?? 'unknown',
      profileId: profileId,
      timestampUtc: DateTime.now().toUtc().toIso8601String(),
      dbFileName: dbFileName,
      attachmentChecksums: attachmentChecksums,
    );

    final manifestFile = File(p.join(stagingDir.path, 'manifest.json'));
    await manifestFile.writeAsString(manifest.toJsonString());

    final zipBytes = await _zipDirectory(stagingDir);
    final encryptedBytes = await _encrypt(zipBytes, password);

    final fileName =
        'workledger_backup_${profileId}_${DateTime.now().toUtc().millisecondsSinceEpoch}.wldb';

    await stagingDir.delete(recursive: true);

    return BackupExportPayload(
      bytes: encryptedBytes,
      fileName: fileName,
      manifest: manifest,
    );
  }

  Future<BackupRestoreResult> restoreEncryptedBackup({
    required String backupFilePath,
    required String password,
    bool allowCorruptAttachments = false,
  }) async {
    final encryptedFile = File(backupFilePath);
    if (!await encryptedFile.exists()) {
      throw StateError('Backup file not found');
    }

    final encryptedBytes = await encryptedFile.readAsBytes();
    final zipBytes = await _decrypt(encryptedBytes, password);

    final extractDir = await _createStagingDir();
    await _extractZip(zipBytes, extractDir);

    final manifestFile = File(p.join(extractDir.path, 'manifest.json'));
    if (!await manifestFile.exists()) {
      throw StateError('Backup manifest missing');
    }

    final manifestJson = jsonDecode(await manifestFile.readAsString())
        as Map<String, dynamic>;
    final manifest = BackupManifest.fromJson(manifestJson);

    if (manifest.schemaVersion != AppConstants.dbSchemaVersion) {
      throw StateError('Unsupported backup schema version');
    }

    final dbSource = File(p.join(extractDir.path, manifest.dbFileName));
    if (!await dbSource.exists()) {
      throw StateError('Database file missing in backup');
    }

    final mismatched = await _validateAttachmentChecksums(
      extractDir,
      manifest.attachmentChecksums,
    );

    if (mismatched.isNotEmpty && !allowCorruptAttachments) {
      throw StateError('Attachment checksum mismatch');
    }

    final profileDbPath = await DatabasePaths.profileDbPath(manifest.profileId);
    await dbSource.copy(profileDbPath);

    final destinationAttachments =
        await _profileAttachmentsDir(manifest.profileId);
    if (await destinationAttachments.exists()) {
      await destinationAttachments.delete(recursive: true);
    }

    final extractedAttachments = Directory(p.join(extractDir.path, 'attachments'));
    if (await extractedAttachments.exists()) {
      await _copyDirectory(
        extractedAttachments,
        destinationAttachments,
        skipRelativePaths: mismatched.toSet(),
      );
    }

    await extractDir.delete(recursive: true);

    return BackupRestoreResult(
      profileId: manifest.profileId,
      restoredAttachments:
          manifest.attachmentChecksums.length - mismatched.length,
      skippedAttachments: mismatched,
    );
  }

  Future<Directory> _createStagingDir() async {
    final tempDir = await getTemporaryDirectory();
    final staging = Directory(
      p.join(
        tempDir.path,
        'workledger_backup_${DateTime.now().millisecondsSinceEpoch}',
      ),
    );
    if (!await staging.exists()) {
      await staging.create(recursive: true);
    }
    return staging;
  }

  Future<Directory> _profileAttachmentsDir(int profileId) async {
    final docs = await getApplicationDocumentsDirectory();
    return Directory(
      p.join(docs.path, 'attachments', 'profile_$profileId'),
    );
  }

  Future<Map<String, String>> _buildAttachmentChecksums(
    Directory attachmentsRoot,
  ) async {
    final checksums = <String, String>{};
    if (!await attachmentsRoot.exists()) {
      return checksums;
    }

    final files = await _listFiles(attachmentsRoot);
    final hasher = Sha256();

    for (final file in files) {
      final bytes = await file.readAsBytes();
      final digest = await hasher.hash(bytes);
      final relative = _posixRelativePath(attachmentsRoot.path, file.path);
      checksums[relative] = base64Encode(digest.bytes);
    }

    return checksums;
  }

  Future<List<String>> _validateAttachmentChecksums(
    Directory extractDir,
    Map<String, String> expected,
  ) async {
    if (expected.isEmpty) {
      return <String>[];
    }

    final attachmentsRoot = Directory(p.join(extractDir.path, 'attachments'));
    if (!await attachmentsRoot.exists()) {
      return expected.keys.toList();
    }

    final mismatched = <String>[];
    final hasher = Sha256();

    for (final entry in expected.entries) {
      final localPath = _localPathFromPosix(attachmentsRoot.path, entry.key);
      final file = File(localPath);
      if (!await file.exists()) {
        mismatched.add(entry.key);
        continue;
      }

      final bytes = await file.readAsBytes();
      final digest = await hasher.hash(bytes);
      final actual = base64Encode(digest.bytes);
      if (actual != entry.value) {
        mismatched.add(entry.key);
      }
    }

    return mismatched;
  }

  Future<List<int>> _zipDirectory(Directory directory) async {
    final archive = Archive();
    final files = await _listFiles(directory);

    for (final file in files) {
      final relative = p.relative(file.path, from: directory.path);
      final data = await file.readAsBytes();
      archive.addFile(ArchiveFile(relative, data.length, data));
    }

    final encoder = ZipEncoder();
    final bytes = encoder.encode(archive);
    if (bytes == null) {
      throw StateError('Failed to create backup archive');
    }
    return bytes;
  }

  Future<void> _extractZip(List<int> bytes, Directory destination) async {
    final archive = ZipDecoder().decodeBytes(bytes);
    for (final file in archive) {
      final outputPath = p.join(destination.path, file.name);
      if (file.isFile) {
        final outFile = File(outputPath);
        await outFile.parent.create(recursive: true);
        await outFile.writeAsBytes(file.content as List<int>);
      } else {
        await Directory(outputPath).create(recursive: true);
      }
    }
  }

  Future<List<int>> _encrypt(List<int> data, String password) async {
    final random = Random.secure();
    final salt = List<int>.generate(16, (_) => random.nextInt(256));
    final nonce = List<int>.generate(12, (_) => random.nextInt(256));

    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: _pbkdf2Iterations,
      bits: 256,
    );

    final secretKey = await pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );

    final algorithm = AesGcm.with256bits();
    final box = await algorithm.encrypt(
      data,
      secretKey: secretKey,
      nonce: nonce,
    );

    final envelope = BackupEnvelope(
      version: 1,
      salt: base64Encode(salt),
      nonce: base64Encode(box.nonce),
      cipherText: base64Encode(box.cipherText),
      mac: base64Encode(box.mac.bytes),
    );

    return utf8.encode(jsonEncode(envelope.toJson()));
  }

  Future<List<int>> _decrypt(List<int> bytes, String password) async {
    final jsonMap = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    final envelope = BackupEnvelope.fromJson(jsonMap);

    if (envelope.version != 1) {
      throw StateError('Unsupported backup format');
    }

    final salt = base64Decode(envelope.salt);
    final nonce = base64Decode(envelope.nonce);
    final cipherText = base64Decode(envelope.cipherText);
    final macBytes = base64Decode(envelope.mac);

    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: _pbkdf2Iterations,
      bits: 256,
    );

    final secretKey = await pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );

    final algorithm = AesGcm.with256bits();
    final box = SecretBox(
      cipherText,
      nonce: nonce,
      mac: Mac(macBytes),
    );

    return algorithm.decrypt(box, secretKey: secretKey);
  }

  Future<List<File>> _listFiles(Directory directory) async {
    final files = <File>[];
    await for (final entity in directory.list(recursive: true)) {
      if (entity is File) {
        files.add(entity);
      }
    }
    return files;
  }

  Future<void> _copyDirectory(
    Directory source,
    Directory destination, {
    Set<String>? skipRelativePaths,
  }) async {
    if (!await destination.exists()) {
      await destination.create(recursive: true);
    }

    final skip = skipRelativePaths ?? <String>{};

    await for (final entity in source.list(recursive: true)) {
      final relative = p.relative(entity.path, from: source.path);
      final normalized = _posixPath(relative);
      if (skip.contains(normalized)) {
        continue;
      }
      final targetPath = p.join(destination.path, relative);
      if (entity is Directory) {
        await Directory(targetPath).create(recursive: true);
      } else if (entity is File) {
        await File(targetPath).parent.create(recursive: true);
        await entity.copy(targetPath);
      }
    }
  }

  String _posixRelativePath(String root, String path) {
    final relative = p.relative(path, from: root);
    return _posixPath(relative);
  }

  String _posixPath(String relative) {
    return p.posix.joinAll(p.split(relative));
  }

  String _localPathFromPosix(String root, String relative) {
    return p.joinAll([root, ...p.posix.split(relative)]);
  }
}
