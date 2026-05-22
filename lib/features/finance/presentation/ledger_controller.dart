import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/finance/data/transaction_repository.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final activeProfileProvider = activeProfileStreamProvider;

final transactionRepositoryProvider = Provider<TransactionRepository?>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) {
    return null;
  }
  return DriftTransactionRepository(
    transactionsDao: db.transactionsDao,
    attachmentsDao: db.attachmentsDao,
  );
});

final ledgerStateProvider = StreamProvider<LedgerState>((ref) {
  final repo = ref.watch(transactionRepositoryProvider);
  if (repo == null) {
    return Stream.value(LedgerState.empty());
  }

  final now = DateTime.now();
  final start = DateTime.utc(now.year - 1, 1, 1);
  final end = DateTime.utc(now.year + 1, 12, 31);
  return repo.watchByDateRange(start, end).map(LedgerState.fromTransactions);
});

class LedgerState {
  const LedgerState({
    required this.entries,
    required this.summaries,
  });

  final List<LedgerEntry> entries;
  final Map<String, BalanceSummary> summaries;

  factory LedgerState.empty() {
    return const LedgerState(entries: [], summaries: {});
  }

  factory LedgerState.fromTransactions(List<Transaction> transactions) {
    final active = transactions
        .where((transaction) => transaction.status == RecordStatus.active)
        .toList();

    if (active.isEmpty) {
      return LedgerState.empty();
    }

    final summaries = BalanceCalculator().calculateByCurrency(
      active
          .map(
            (transaction) => BalanceLineItem(
              type: transaction.type,
              amountMinor: transaction.amountMinor,
              currency: transaction.currency,
            ),
          )
          .toList(),
    );

    final ordered = [...active]..sort(_compareAscending);
    final runningByCurrency = <String, int>{};
    final entries = <LedgerEntry>[];

    for (final transaction in ordered) {
      final signedAmount = _signedAmount(transaction);
      final running = (runningByCurrency[transaction.currency] ?? 0) + signedAmount;
      runningByCurrency[transaction.currency] = running;
      entries.add(
        LedgerEntry(
          transaction: transaction,
          signedAmountMinor: signedAmount,
          runningBalanceMinor: running,
        ),
      );
    }

    final displayEntries = [...entries]
      ..sort((a, b) => _compareDescending(a.transaction, b.transaction));

    return LedgerState(entries: displayEntries, summaries: summaries);
  }
}

class LedgerEntry {
  const LedgerEntry({
    required this.transaction,
    required this.signedAmountMinor,
    required this.runningBalanceMinor,
  });

  final Transaction transaction;
  final int signedAmountMinor;
  final int runningBalanceMinor;
}

int _signedAmount(Transaction transaction) {
  return _isEarning(transaction.type)
      ? transaction.amountMinor
      : -transaction.amountMinor;
}

bool _isEarning(TransactionType type) {
  switch (type) {
    case TransactionType.salary:
    case TransactionType.bonus:
      return true;
    case TransactionType.advance:
    case TransactionType.transport:
    case TransactionType.deduction:
    case TransactionType.custom:
      return false;
  }
}

int _compareAscending(Transaction a, Transaction b) {
  final dateCompare = a.date.compareTo(b.date);
  if (dateCompare != 0) {
    return dateCompare;
  }
  return a.id.compareTo(b.id);
}

int _compareDescending(Transaction a, Transaction b) {
  final dateCompare = b.date.compareTo(a.date);
  if (dateCompare != 0) {
    return dateCompare;
  }
  return b.id.compareTo(a.id);
}
