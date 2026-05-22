import 'package:workledger/core/constants/app_enums.dart';

class BalanceLineItem {
  const BalanceLineItem({
    required this.type,
    required this.amountMinor,
    required this.currency,
  });

  final TransactionType type;
  final int amountMinor;
  final String currency;
}

class BalanceSummary {
  const BalanceSummary({
    required this.earningsMinor,
    required this.deductionsMinor,
    required this.netBalanceMinor,
    required this.currency,
  });

  final int earningsMinor;
  final int deductionsMinor;
  final int netBalanceMinor;
  final String currency;
}

class BalanceCalculator {
  const BalanceCalculator();

  Map<String, BalanceSummary> calculateByCurrency(List<BalanceLineItem> items) {
    final earnings = <String, int>{};
    final deductions = <String, int>{};

    for (final item in items) {
      if (item.amountMinor < 0) {
        throw ArgumentError.value(
          item.amountMinor,
          'amountMinor',
          'must be >= 0',
        );
      }

      if (_isEarning(item.type)) {
        earnings[item.currency] = (earnings[item.currency] ?? 0) +
            item.amountMinor;
      } else {
        deductions[item.currency] = (deductions[item.currency] ?? 0) +
            item.amountMinor;
      }
    }

    final currencies = {...earnings.keys, ...deductions.keys};
    final result = <String, BalanceSummary>{};
    for (final currency in currencies) {
      final earningTotal = earnings[currency] ?? 0;
      final deductionTotal = deductions[currency] ?? 0;
      result[currency] = BalanceSummary(
        earningsMinor: earningTotal,
        deductionsMinor: deductionTotal,
        netBalanceMinor: earningTotal - deductionTotal,
        currency: currency,
      );
    }

    return result;
  }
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
