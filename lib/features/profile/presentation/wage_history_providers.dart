import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/features/profile/data/wage_history_repository.dart';
import 'package:workledger/features/profile/domain/wage_history_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final _wageHistoryRepositoryProvider = Provider<WageHistoryRepository?>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) return null;
  return DriftWageHistoryRepository(db.wageHistoryDao);
});

final wageHistoryServiceProvider = Provider<WageHistoryService?>((ref) {
  final repo = ref.watch(_wageHistoryRepositoryProvider);
  if (repo == null) return null;
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) return null;
  return WageHistoryService(
    repository: repo,
    transactionRunner: TransactionRunner(db),
  );
});

final wageHistoryListProvider = StreamProvider<List<WageHistoryData>>((ref) {
  final repo = ref.watch(_wageHistoryRepositoryProvider);
  if (repo == null) return const Stream.empty();
  return repo.watchAll();
});
