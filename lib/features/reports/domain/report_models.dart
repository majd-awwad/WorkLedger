import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';

enum ReportType {
  attendance,
  financial,
  comprehensive,
}

enum ReportPeriod {
  daily,
  weekly,
  monthly,
  yearly,
  custom,
}

class ReportRange {
  const ReportRange({required this.start, required this.end});

  final DateTime start;
  final DateTime end;
}

class ReportRequest {
  const ReportRequest({
    required this.type,
    required this.range,
    this.filters = const ReportFilters(),
    this.includeArchived = false,
  });

  final ReportType type;
  final ReportRange range;
  final ReportFilters filters;
  final bool includeArchived;
}

class ReportFilters {
  const ReportFilters({
    this.currencies,
    this.transactionTypes,
    this.attendanceTypes,
  });

  final List<String>? currencies;
  final List<TransactionType>? transactionTypes;
  final List<AttendanceType>? attendanceTypes;

  bool matchesCurrency(String currency) {
    if (currencies == null || currencies!.isEmpty) {
      return true;
    }
    return currencies!.contains(currency);
  }

  bool matchesTransactionType(TransactionType type) {
    if (transactionTypes == null || transactionTypes!.isEmpty) {
      return true;
    }
    return transactionTypes!.contains(type);
  }

  bool matchesAttendanceType(AttendanceType type) {
    if (attendanceTypes == null || attendanceTypes!.isEmpty) {
      return true;
    }
    return attendanceTypes!.contains(type);
  }
}

abstract class ReportResult {
  const ReportResult({required this.type, required this.range});

  final ReportType type;
  final ReportRange range;
}

class AttendanceReport extends ReportResult {
  const AttendanceReport({
    required super.range,
    required this.totalWorkDays,
    required this.totalShifts,
    required this.totalMinutes,
    required this.overtimeMinutes,
    required this.attendanceCounts,
  }) : super(type: ReportType.attendance);

  final int totalWorkDays;
  final int totalShifts;
  final int totalMinutes;
  final int overtimeMinutes;
  final Map<AttendanceType, int> attendanceCounts;

  double get totalHours => totalMinutes / 60.0;
  double get overtimeHours => overtimeMinutes / 60.0;
}

class FinancialReport extends ReportResult {
  const FinancialReport({
    required super.range,
    required this.transactionCount,
    required this.summaries,
    required this.totalsByType,
  }) : super(type: ReportType.financial);

  final int transactionCount;
  final Map<String, BalanceSummary> summaries;
  final Map<String, Map<TransactionType, int>> totalsByType;
}

class ComprehensiveReport extends ReportResult {
  const ComprehensiveReport({
    required super.range,
    required this.attendance,
    required this.financial,
  }) : super(type: ReportType.comprehensive);

  final AttendanceReport attendance;
  final FinancialReport financial;
}

ReportRange normalizeRange(ReportRange range) {
  final start = TimeHelpers.utcDateOnly(range.start);
  final end = TimeHelpers.utcDateOnly(range.end);
  if (end.isBefore(start)) {
    throw ArgumentError('Report range end precedes start');
  }
  return ReportRange(start: start, end: end);
}

ReportRange rangeFromPeriod({
  required ReportPeriod period,
  required DateTime anchor,
  DateTime? customStart,
  DateTime? customEnd,
  int weekStart = DateTime.monday,
}) {
  switch (period) {
    case ReportPeriod.daily:
      return dailyRange(anchor);
    case ReportPeriod.weekly:
      return weeklyRange(anchor, weekStart: weekStart);
    case ReportPeriod.monthly:
      return monthlyRange(anchor.year, anchor.month);
    case ReportPeriod.yearly:
      return yearlyRange(anchor.year);
    case ReportPeriod.custom:
      if (customStart == null || customEnd == null) {
        throw ArgumentError('Custom range requires start and end');
      }
      return customRange(customStart, customEnd);
  }
}

ReportRange dailyRange(DateTime date) {
  final day = TimeHelpers.utcDateOnly(date);
  return ReportRange(start: day, end: day);
}

ReportRange weeklyRange(DateTime date, {int weekStart = DateTime.monday}) {
  final day = TimeHelpers.utcDateOnly(date);
  final diff = (day.weekday - weekStart + DateTime.daysPerWeek) %
      DateTime.daysPerWeek;
  final start = day.subtract(Duration(days: diff));
  final end = start.add(const Duration(days: 6));
  return ReportRange(start: start, end: end);
}

ReportRange monthlyRange(int year, int month) {
  final start = DateTime.utc(year, month, 1);
  final end = DateTime.utc(year, month + 1, 0);
  return ReportRange(start: start, end: end);
}

ReportRange yearlyRange(int year) {
  final start = DateTime.utc(year, 1, 1);
  final end = DateTime.utc(year + 1, 1, 0);
  return ReportRange(start: start, end: end);
}

ReportRange customRange(DateTime start, DateTime end) {
  return normalizeRange(ReportRange(start: start, end: end));
}
