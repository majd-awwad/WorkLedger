import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

class ArchiveService {
  ArchiveService({required ProfileDatabase db}) : _db = db;

  final ProfileDatabase _db;

  Future<List<WorkDay>> getArchivedWorkDays() async {
    final all = await _db.workDaysDao.watchByDateRange(
      DateTime(2000),
      DateTime(2100),
      includeNonActive: true,
    ).first;
    return all.where((wd) => wd.status == RecordStatus.archived).toList();
  }

  Future<List<Transaction>> getArchivedTransactions() async {
    final all = await _db.transactionsDao.watchByDateRange(
      DateTime(2000),
      DateTime(2100),
      includeNonActive: true,
    ).first;
    return all.where((t) => t.status == RecordStatus.archived).toList();
  }

  Future<void> restoreWorkDay(int id) async {
    final current = await _db.workDaysDao.fetchById(id);
    if (current == null) return;
    final restored = current.copyWith(
      status: RecordStatus.active,
      archivedAt: const Value(null),
    );
    await _db.workDaysDao.updateWorkDay(restored);
  }

  Future<void> restoreTransaction(int id) async {
    final current = await _db.transactionsDao.fetchById(id);
    if (current == null) return;
    final restored = current.copyWith(
      status: RecordStatus.active,
      archivedAt: const Value(null),
    );
    await _db.transactionsDao.updateTransaction(restored);
  }

  Future<void> permanentlyDeleteWorkDay(int id) async {
    await (_db.delete(_db.workDays)..where((t) => t.id.equals(id))).go();
  }

  Future<void> permanentlyDeleteTransaction(int id) async {
    await (_db.delete(_db.transactions)..where((t) => t.id.equals(id))).go();
  }
}

final archiveServiceProvider = Provider<ArchiveService?>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) return null;
  return ArchiveService(db: db);
});
