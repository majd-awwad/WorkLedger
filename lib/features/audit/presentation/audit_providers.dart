import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final auditLogsProvider = StreamProvider<List<AuditLog>>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) return const Stream.empty();
  final now = DateTime.now();
  return db.auditLogsDao.watchByDateRange(
    DateTime(now.year - 1, now.month, 1),
    DateTime(now.year + 1, now.month + 1, 0),
  );
});
