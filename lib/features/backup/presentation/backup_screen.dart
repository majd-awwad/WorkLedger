import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:workledger/features/backup/presentation/backup_providers.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/gen/app_localizations.dart';

enum BackupMode { export, import }

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key, this.mode = BackupMode.export});

  final BackupMode mode;

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _filePathController = TextEditingController();
  bool _processing = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    _filePathController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isExport = widget.mode == BackupMode.export;

    return Scaffold(
      appBar: AppBar(
        title: Text(isExport ? l10n.settingsExportBackup : l10n.settingsImportBackup),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          if (!isExport) ...[
            OutlinedButton.icon(
              onPressed: _pickFile,
              icon: const Icon(Icons.folder_open_outlined),
              label: Text(
                _filePathController.text.isNotEmpty
                    ? _filePathController.text.split('\\').last.split('/').last
                    : 'Select backup file',
              ),
            ),
            const SizedBox(height: 16),
          ],
          TextFormField(
            controller: _passwordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: l10n.settingsBackupPassword,
              border: const OutlineInputBorder(),
            ),
          ),
          if (isExport) const SizedBox(height: 16),
          if (isExport)
            TextFormField(
              controller: _confirmController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.settingsBackupConfirmPassword,
                border: const OutlineInputBorder(),
              ),
            ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _processing
                ? null
                : isExport
                    ? _export
                    : _import,
            icon: _processing
                ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Icon(isExport ? Icons.file_upload_outlined : Icons.file_download_outlined),
            label: Text(isExport ? l10n.settingsExportBackup : l10n.settingsImportBackup),
          ),
        ],
      ),
    );
  }

  Future<void> _export() async {
    final l10n = AppLocalizations.of(context);
    final password = _passwordController.text.trim();
    final confirm = _confirmController.text.trim();
    final profile = ref.read(activeProfileStreamProvider).valueOrNull;

    if (profile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No active profile')),
      );
      return;
    }
    if (password.isEmpty || password != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.backupPasswordMismatch)),
      );
      return;
    }

    setState(() => _processing = true);
    try {
      final service = ref.read(backupServiceProvider);
      final payload = await service.createEncryptedBackup(
        profileId: profile.id,
        password: password,
      );

      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/${payload.fileName}');
      await file.writeAsBytes(payload.bytes);

      if (!mounted) return;
      await Share.shareXFiles([XFile(file.path)], text: 'WorkLedger Backup');

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.backupExportSuccess)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${l10n.backupExportFailed}: $e')),
      );
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  Future<void> _import() async {
    final l10n = AppLocalizations.of(context);
    final password = _passwordController.text.trim();
    final filePath = _filePathController.text.trim();

    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password required')),
      );
      return;
    }
    if (filePath.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('File path required')),
      );
      return;
    }

    setState(() => _processing = true);
    try {
      final service = ref.read(backupServiceProvider);
      final result = await service.restoreEncryptedBackup(
        backupFilePath: filePath,
        password: password,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n.backupImportSuccess} (${result.restoredAttachments} attachments)'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${l10n.backupImportFailed}: $e')),
      );
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.any,
      allowMultiple: false,
    );
    if (result != null && result.files.single.path != null) {
      setState(() => _filePathController.text = result.files.single.path!);
    }
  }
}
