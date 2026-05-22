import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/features/backup/domain/backup_service.dart';

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService();
});
