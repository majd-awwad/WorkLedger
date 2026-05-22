import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/constants/app_constants.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/attendance/domain/overtime_calculator.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final dashboardNowProvider = Provider<DateTime>((ref) => DateTime.now());

final dashboardActiveProfileProvider = activeProfileStreamProvider;

final dashboardProfileDatabaseProvider = activeProfileDatabaseProvider;

final dashboardMonthRangeProvider = Provider<DateRange>((ref) {
  final now = ref.watch(dashboardNowProvider);
  return monthRangeUtc(now);
});

final dashboardTrendRangeProvider = Provider<DateRange>((ref) {
  final now = ref.watch(dashboardNowProvider);
  return trendRangeUtc(now, 6);
});

final dashboardTransactionsProvider = StreamProvider<List<Transaction>>((ref) {
  final db = ref.watch(dashboardProfileDatabaseProvider);
  if (db == null) {
    return Stream.value(const []);
  }
  final range = ref.watch(dashboardTrendRangeProvider);
  return db.transactionsDao.watchByDateRange(range.start, range.end);
});

final dashboardWorkDaysProvider = StreamProvider<List<WorkDay>>((ref) {
  final db = ref.watch(dashboardProfileDatabaseProvider);
  if (db == null) {
    return Stream.value(const []);
  }
  final range = ref.watch(dashboardMonthRangeProvider);
  return db.workDaysDao.watchByDateRange(range.start, range.end);
});

final dashboardShiftsProvider = StreamProvider<List<Shift>>((ref) {
  final db = ref.watch(dashboardProfileDatabaseProvider);
  if (db == null) {
    return Stream.value(const []);
  }
  final range = ref.watch(dashboardMonthRangeProvider);
  return db.shiftsDao.watchByWorkDayRange(range.start, range.end);
});

final dashboardStateProvider = Provider<AsyncValue<DashboardState>>((ref) {
  final now = ref.watch(dashboardNowProvider);
  final transactions = ref.watch(dashboardTransactionsProvider);
  final workDays = ref.watch(dashboardWorkDaysProvider);
  final shifts = ref.watch(dashboardShiftsProvider);

  if (transactions.isLoading || workDays.isLoading || shifts.isLoading) {
    return const AsyncLoading();
  }

  if (transactions.hasError) {
    return AsyncValue.error(
      transactions.error!,
      transactions.stackTrace ?? StackTrace.current,
    );
  }

  if (workDays.hasError) {
    return AsyncValue.error(
      workDays.error!,
      workDays.stackTrace ?? StackTrace.current,
    );
  }

  if (shifts.hasError) {
    return AsyncValue.error(
      shifts.error!,
      shifts.stackTrace ?? StackTrace.current,
    );
  }

  return AsyncValue.data(
    DashboardState.fromData(
      now: now,
      transactions: transactions.value ?? const [],
      workDays: workDays.value ?? const [],
      shifts: shifts.value ?? const [],
    ),
  );
});

class DashboardState {
  const DashboardState({
    required this.monthStart,
    required this.monthEnd,
    required this.totalHours,
    required this.overtimeHours,
    required this.monthlySummaries,
    required this.trendMonths,
    required this.earningsTrend,
    required this.attendanceBreakdown,
    required this.expenseByCurrency,
    required this.recentTransactions,
    required this.debtAlerts,
    required this.missingEntries,
  });

  final DateTime monthStart;
  final DateTime monthEnd;
  final double totalHours;
  final double overtimeHours;
  final Map<String, BalanceSummary> monthlySummaries;
  final List<DateTime> trendMonths;
  final List<TrendSeries> earningsTrend;
  final List<AttendanceSlice> attendanceBreakdown;
  final Map<String, List<ExpenseSlice>> expenseByCurrency;
  final List<Transaction> recentTransactions;
  final List<MapEntry<String, BalanceSummary>> debtAlerts;
  final bool missingEntries;

  factory DashboardState.empty(DateTime now) {
    final range = monthRangeUtc(now);
    return DashboardState(
      monthStart: range.start,
      monthEnd: range.end,
      totalHours: 0,
      overtimeHours: 0,
      monthlySummaries: const {},
      trendMonths: const [],
      earningsTrend: const [],
      attendanceBreakdown: const [],
      expenseByCurrency: const {},
      recentTransactions: const [],
      debtAlerts: const [],
      missingEntries: false,
    );
  }

  factory DashboardState.fromData({
    required DateTime now,
    required List<Transaction> transactions,
    required List<WorkDay> workDays,
    required List<Shift> shifts,
  }) {
    final monthRange = monthRangeUtc(now);
    final trendRange = trendRangeUtc(now, 6);
    final trendMonths = buildTrendMonths(now, 6);

    final activeTransactions = transactions
        .where((transaction) => transaction.status == RecordStatus.active)
        .toList();
    final activeWorkDays = workDays
        .where((workDay) => workDay.status == RecordStatus.active)
        .toList();
    final activeShifts = shifts
        .where((shift) => shift.status == RecordStatus.active)
        .toList();

    final monthTransactions = activeTransactions
        .where((transaction) => _inRange(transaction.date, monthRange))
        .toList();

    final monthWorkDays = activeWorkDays
        .where((workDay) => _inRange(workDay.date, monthRange))
        .toList();

    final summaries = BalanceCalculator().calculateByCurrency(
      monthTransactions
          .map(
            (transaction) => BalanceLineItem(
              type: transaction.type,
              amountMinor: transaction.amountMinor,
              currency: transaction.currency,
            ),
          )
          .toList(),
    );

    final debtAlerts = summaries.entries
        .where((entry) => entry.value.netBalanceMinor < 0)
        .toList();

    final expenseByCurrency = _buildExpenseBreakdown(monthTransactions);
    final attendanceBreakdown = _buildAttendanceBreakdown(monthWorkDays);
    final hoursSummary = _buildHoursSummary(monthWorkDays, activeShifts);

    final recentTransactions = _buildRecentTransactions(activeTransactions, now);
    final missingEntries = _isMissingEntries(now, monthWorkDays);

    final earningsTrend = _buildEarningsTrend(
      activeTransactions,
      trendRange,
      trendMonths,
    );

    return DashboardState(
      monthStart: monthRange.start,
      monthEnd: monthRange.end,
      totalHours: hoursSummary.totalHours,
      overtimeHours: hoursSummary.overtimeHours,
      monthlySummaries: summaries,
      trendMonths: trendMonths,
      earningsTrend: earningsTrend,
      attendanceBreakdown: attendanceBreakdown,
      expenseByCurrency: expenseByCurrency,
      recentTransactions: recentTransactions,
      debtAlerts: debtAlerts,
      missingEntries: missingEntries,
    );
  }
}

class TrendSeries {
  const TrendSeries({
    required this.currency,
    required this.values,
  });

  final String currency;
  final List<double> values;
}

class AttendanceSlice {
  const AttendanceSlice({
    required this.type,
    required this.count,
  });

  final AttendanceType type;
  final int count;
}

class ExpenseSlice {
  const ExpenseSlice({
    required this.type,
    required this.amountMinor,
  });

  final TransactionType type;
  final int amountMinor;
}

class HoursSummary {
  const HoursSummary({
    required this.totalHours,
    required this.overtimeHours,
  });

  final double totalHours;
  final double overtimeHours;
}

class DateRange {
  const DateRange({required this.start, required this.end});

  final DateTime start;
  final DateTime end;
}

DateRange monthRangeUtc(DateTime date) {
  final start = DateTime.utc(date.year, date.month, 1);
  final endExclusive = date.month == 12
      ? DateTime.utc(date.year + 1, 1, 1)
      : DateTime.utc(date.year, date.month + 1, 1);
  final end = endExclusive.subtract(const Duration(microseconds: 1));
  return DateRange(start: start, end: end);
}

DateRange trendRangeUtc(DateTime date, int months) {
  final endRange = monthRangeUtc(date).end;
  final startMonth = _addMonths(DateTime.utc(date.year, date.month, 1), -(months - 1));
  return DateRange(start: startMonth, end: endRange);
}

List<DateTime> buildTrendMonths(DateTime date, int months) {
  final startMonth = _addMonths(DateTime.utc(date.year, date.month, 1), -(months - 1));
  return List<DateTime>.generate(
    months,
    (index) => _addMonths(startMonth, index),
  );
}

DateTime _addMonths(DateTime date, int months) {
  final totalMonths = date.year * 12 + (date.month - 1) + months;
  final year = totalMonths ~/ 12;
  final month = (totalMonths % 12) + 1;
  return DateTime.utc(year, month, 1);
}

bool _inRange(DateTime date, DateRange range) {
  return !date.isBefore(range.start) && !date.isAfter(range.end);
}

List<TrendSeries> _buildEarningsTrend(
  List<Transaction> transactions,
  DateRange range,
  List<DateTime> months,
) {
  final keys = months.map(_yearMonthKey).toList();
  final valuesByCurrency = <String, List<double>>{};

  for (final transaction in transactions) {
    if (!_isEarning(transaction.type)) {
      continue;
    }
    if (!_inRange(transaction.date, range)) {
      continue;
    }
    final key = _yearMonthKey(transaction.date);
    final index = keys.indexOf(key);
    if (index == -1) {
      continue;
    }

    final list = valuesByCurrency.putIfAbsent(
      transaction.currency,
      () => List<double>.filled(keys.length, 0),
    );
    list[index] += transaction.amountMinor / 100.0;
  }

  return valuesByCurrency.entries
      .map((entry) => TrendSeries(currency: entry.key, values: entry.value))
      .toList();
}

String _yearMonthKey(DateTime date) {
  return '${date.year}-${date.month.toString().padLeft(2, '0')}';
}

Map<String, List<ExpenseSlice>> _buildExpenseBreakdown(
  List<Transaction> transactions,
) {
  final result = <String, Map<TransactionType, int>>{};
  for (final transaction in transactions) {
    if (_isEarning(transaction.type)) {
      continue;
    }

    final byType = result.putIfAbsent(transaction.currency, () => {});
    byType[transaction.type] =
        (byType[transaction.type] ?? 0) + transaction.amountMinor;
  }

  final output = <String, List<ExpenseSlice>>{};
  result.forEach((currency, values) {
    final slices = <ExpenseSlice>[];
    for (final entry in values.entries) {
      if (entry.value <= 0) {
        continue;
      }
      slices.add(ExpenseSlice(type: entry.key, amountMinor: entry.value));
    }
    output[currency] = slices;
  });

  return output;
}

List<AttendanceSlice> _buildAttendanceBreakdown(List<WorkDay> workDays) {
  final counts = <AttendanceType, int>{};
  for (final day in workDays) {
    counts[day.attendanceType] = (counts[day.attendanceType] ?? 0) + 1;
  }

  final entries = counts.entries.toList()
    ..sort((a, b) => a.key.index.compareTo(b.key.index));

  return entries
      .map((entry) => AttendanceSlice(type: entry.key, count: entry.value))
      .toList();
}

HoursSummary _buildHoursSummary(List<WorkDay> workDays, List<Shift> shifts, {int standardHours = AppConstants.defaultStandardHours}) {
  final byWorkDay = <int, List<Shift>>{};
  for (final shift in shifts) {
    byWorkDay.putIfAbsent(shift.workDayId, () => []).add(shift);
  }

  var totalMinutes = 0;
  var overtimeMinutes = 0;
  const calculator = OvertimeCalculator();

  for (final day in workDays) {
    final dayShifts = byWorkDay[day.id] ?? const [];
    final spans = dayShifts
        .map(
          (shift) => ShiftSpan(
            start: shift.startTime,
            end: shift.endTime,
            breakMinutes: shift.breakMinutes,
          ),
        )
        .toList();

    if (spans.isEmpty) {
      if (day.attendanceType == AttendanceType.fullTime || day.attendanceType == AttendanceType.freelance) {
        totalMinutes += standardHours * 60;
      } else if (day.attendanceType == AttendanceType.halfDay) {
        totalMinutes += (standardHours * 60) ~/ 2;
      }
      continue;
    }

    final result = calculator.calculate(
      shifts: spans,
      attendanceType: day.attendanceType,
      standardHours: standardHours,
      overtimeEnabled: true,
    );

    totalMinutes += result.totalMinutes;
    overtimeMinutes += result.overtimeMinutes;
  }

  return HoursSummary(
    totalHours: totalMinutes / 60,
    overtimeHours: overtimeMinutes / 60,
  );
}

List<Transaction> _buildRecentTransactions(
  List<Transaction> transactions,
  DateTime now,
) {
  final today = TimeHelpers.utcDateOnly(now);
  final start = today.subtract(const Duration(days: 6));

  final recent = transactions
      .where((transaction) =>
          !transaction.date.isBefore(start) &&
          !transaction.date.isAfter(today))
      .toList();

  recent.sort(_compareDesc);
  return recent.take(10).toList();
}

int _compareDesc(Transaction a, Transaction b) {
  final dateCompare = b.date.compareTo(a.date);
  if (dateCompare != 0) {
    return dateCompare;
  }
  return b.id.compareTo(a.id);
}

bool _isMissingEntries(DateTime now, List<WorkDay> workDays) {
  final today = TimeHelpers.utcDateOnly(now);
  final yesterday = today.subtract(const Duration(days: 1));
  final dates = workDays
      .map((day) => TimeHelpers.utcDateOnly(day.date))
      .toSet();
  return !dates.contains(today) && !dates.contains(yesterday);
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
