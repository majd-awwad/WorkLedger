import 'package:drift/drift.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/profile/data/wage_history_repository.dart';
import 'package:workledger/features/profile/domain/wage_engine.dart';

typedef WageNowProvider = DateTime Function();

class WageHistoryService {
  WageHistoryService({
    required WageHistoryRepository repository,
    required TransactionRunner transactionRunner,
    WageEngine? engine,
    WageNowProvider? now,
  })  : _repository = repository,
        _transactionRunner = transactionRunner,
        _engine = engine ?? const WageEngine(),
        _now = now ?? DateTime.now;

  final WageHistoryRepository _repository;
  final TransactionRunner _transactionRunner;
  final WageEngine _engine;
  final WageNowProvider _now;

  Future<int> recordWageChange({
    required WageType wageType,
    required int wageAmountMinor,
    required String currency,
    DateTime? effectiveDate,
  }) async {
    final nowUtc = TimeHelpers.toUtc(_now());
    final effectiveUtc = TimeHelpers.toUtc(effectiveDate ?? nowUtc);

    final latest = await _repository.fetchLatest();
    _engine.ensureWageEffectiveDate(
      newEffectiveDate: effectiveUtc,
      lastEffectiveDate: latest?.effectiveDate,
    );

    return _transactionRunner.run(() async {
      if (latest != null) {
        final shouldSetEnd =
            latest.endDate == null || latest.endDate!.isAfter(effectiveUtc);
        if (shouldSetEnd) {
          await _repository.setEndDate(latest.id, effectiveUtc);
        }
      }

      final entry = WageHistoryCompanion.insert(
        wageType: wageType,
        wageAmountMinor: wageAmountMinor,
        currency: currency,
        effectiveDate: effectiveUtc,
        status: RecordStatus.active,
        createdAt: nowUtc,
        endDate: const Value.absent(),
        deletedAt: const Value.absent(),
        archivedAt: const Value.absent(),
      );

      return _repository.createWageHistory(entry);
    });
  }
}
