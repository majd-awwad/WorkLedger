import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/attachments/presentation/attachment_providers.dart';
import 'package:workledger/features/attendance/domain/work_day_attachment_service.dart';
import 'package:workledger/features/finance/domain/transaction_service.dart';
import 'package:workledger/shared/widgets/confirm_dialog.dart';

class AttachmentSection extends ConsumerWidget {
  const AttachmentSection({
    super.key,
    required this.parentType,
    required this.parentId,
    this.transactionService,
  });

  final AttachmentParentType parentType;
  final int parentId;
  final TransactionService? transactionService;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    Stream<List<Attachment>> attachmentsStream;
    if (parentType == AttachmentParentType.workDay) {
      final service = ref.watch(workDayAttachmentServiceProvider);
      if (service == null) return const SizedBox.shrink();
      attachmentsStream = service.watchAttachments(parentId);
    } else {
      final service = transactionService;
      if (service == null) return const SizedBox.shrink();
      attachmentsStream = service.watchAttachments(parentId);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.attach_file_outlined, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text('Attachments', style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
            const Spacer(),
            TextButton.icon(
              onPressed: () => _addAttachment(context, ref),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add'),
            ),
          ],
        ),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          clipBehavior: Clip.antiAlias,
          child: StreamBuilder<List<Attachment>>(
            stream: attachmentsStream,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No attachments', style: TextStyle(color: Colors.grey)),
                );
              }
              final attachments = snapshot.data!;
              return Column(
                children: [
                  for (int i = 0; i < attachments.length; i++) ...[
                    ListTile(
                      leading: Icon(
                        attachments[i].fileType == AttachmentFileType.image ? Icons.image_outlined : Icons.picture_as_pdf_outlined,
                      ),
                      title: Text(attachments[i].originalName),
                      trailing: IconButton(
                        icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
                        onPressed: () => _deleteAttachment(context, ref, attachments[i]),
                      ),
                    ),
                    if (i < attachments.length - 1) const Divider(height: 1, indent: 72),
                  ],
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _addAttachment(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.any,
      allowMultiple: false,
    );
    if (result == null || result.files.single.path == null) return;

    final filePath = result.files.single.path!;
    final fileName = result.files.single.name;

    if (parentType == AttachmentParentType.workDay) {
      final service = ref.read(workDayAttachmentServiceProvider);
      if (service == null) return;
      await service.addAttachment(
        workDayId: parentId,
        input: WorkDayAttachmentInput(
          sourcePath: filePath,
          fileType: fileName.endsWith('.pdf') ? AttachmentFileType.pdf : AttachmentFileType.image,
          originalName: fileName,
        ),
      );
    } else {
      final service = transactionService;
      if (service == null) return;
      final file = File(filePath);
      final bytes = await file.readAsBytes();
      final now = DateTime.now();
      await service.addAttachment(
        AttachmentsCompanion.insert(
          parentType: AttachmentParentType.transaction,
          parentId: parentId,
          filePath: filePath,
          fileType: fileName.endsWith('.pdf') ? AttachmentFileType.pdf : AttachmentFileType.image,
          originalName: fileName,
          sizeBytes: bytes.length,
          compressed: false,
          status: RecordStatus.active,
          createdAt: now,
        ),
      );
    }
  }

  Future<void> _deleteAttachment(BuildContext context, WidgetRef ref, Attachment attachment) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Delete Attachment',
      message: 'Delete ${attachment.originalName}?',
      isDestructive: true,
    );
    if (confirmed != true) return;

    if (parentType == AttachmentParentType.workDay) {
      final service = ref.read(workDayAttachmentServiceProvider);
      if (service == null) return;
      await service.deleteAttachment(attachment);
    } else {
      final service = transactionService;
      if (service == null) return;
      await service.deleteAttachment(attachment.id);
    }
  }
}
