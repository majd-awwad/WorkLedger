import 'package:workledger/core/constants/app_constants.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/attendance/domain/overtime_calculator.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';
import 'package:workledger/features/reports/data/report_repository.dart';
import 'package:workledger/features/reports/domain/report_models.dart';

class ReportService {
  ReportService({
    required ReportRepository repository,
    OvertimeCalculator? overtimeCalculator,
    BalanceCalculator? balanceCalculator,
    int? standardHours,
  })  : _repository = repository,
        _overtimeCalculator = overtimeCalculator ?? const OvertimeCalculator(),
        _balanceCalculator = balanceCalculator ?? const BalanceCalculator(),
        _standardHours = standardHours ?? AppConstants.defaultStandardHours;

  final ReportRepository _repository;
  final OvertimeCalculator _overtimeCalculator;
  final BalanceCalculator _balanceCalculator;
  final int _standardHours;

  Future<ReportResult> generateReport(ReportRequest request) {
    switch (request.type) {
      case ReportType.attendance:
        return generateAttendanceReport(
          request.range,
          filters: request.filters,
          includeArchived: request.includeArchived,
        );
      case ReportType.financial:
        return generateFinancialReport(
          request.range,
          filters: request.filters,
          includeArchived: request.includeArchived,
        );
      case ReportType.comprehensive:
        return generateComprehensiveReport(
          request.range,
          filters: request.filters,
          includeArchived: request.includeArchived,
        );
    }
  }

  Future<AttendanceReport> generateAttendanceReport(
    ReportRange range, {
    ReportFilters filters = const ReportFilters(),
    bool includeArchived = false,
  }) async {
    final normalized = normalizeRange(range);
    final workDays = await _repository.fetchWorkDays(normalized);
    final shifts = await _repository.fetchShifts(normalized);

    final baseDays = includeArchived
      ? workDays
      : workDays.where((day) => day.status == RecordStatus.active).toList();

    final filteredDays = baseDays
      .where((day) => filters.matchesAttendanceType(day.attendanceType))
      .toList();

    if (filteredDays.isEmpty) {
      return AttendanceReport(
        range: normalized,
        totalWorkDays: 0,
        totalShifts: 0,
        totalMinutes: 0,
        overtimeMinutes: 0,
        attendanceCounts: const {},
      );
    }

    final allowedIds = filteredDays.map((day) => day.id).toSet();
    final filteredShifts = (includeArchived
            ? shifts
            : shifts.where((shift) => shift.status == RecordStatus.active))
        .where((shift) => allowedIds.contains(shift.workDayId))
        .toList();

    final shiftsByWorkDay = <int, List<Shift>>{};
    for (final shift in filteredShifts) {
      shiftsByWorkDay.putIfAbsent(shift.workDayId, () => []).add(shift);
    }

    final attendanceCounts = <AttendanceType, int>{};
    var totalMinutes = 0;
    var overtimeMinutes = 0;

    for (final day in filteredDays) {
      attendanceCounts[day.attendanceType] =
          (attendanceCounts[day.attendanceType] ?? 0) + 1;

      final dayShifts = shiftsByWorkDay[day.id] ?? const [];
      if (dayShifts.isEmpty) {
        continue;
      }

      final spans = dayShifts
          .map(
            (shift) => ShiftSpan(
              start: shift.startTime,
              end: shift.endTime,
              breakMinutes: shift.breakMinutes,
            ),
          )
          .toList();

      final result = _overtimeCalculator.calculate(
        shifts: spans,
        attendanceType: day.attendanceType,
        standardHours: _standardHours,
        overtimeEnabled: true,
      );

      totalMinutes += result.totalMinutes;
      overtimeMinutes += result.overtimeMinutes;
    }

    return AttendanceReport(
      range: normalized,
      totalWorkDays: filteredDays.length,
      totalShifts: filteredShifts.length,
      totalMinutes: totalMinutes,
      overtimeMinutes: overtimeMinutes,
      attendanceCounts: attendanceCounts,
    );
  }

  Future<FinancialReport> generateFinancialReport(
    ReportRange range, {
    ReportFilters filters = const ReportFilters(),
    bool includeArchived = false,
  }) async {
    final normalized = normalizeRange(range);
    final transactions = await _repository.fetchTransactions(normalized);

    final baseTransactions = includeArchived
      ? transactions
      : transactions
        .where((transaction) => transaction.status == RecordStatus.active)
        .toList();

    final filteredTransactions = baseTransactions
      .where((transaction) => filters.matchesCurrency(transaction.currency))
      .where(
        (transaction) =>
          filters.matchesTransactionType(transaction.type),
      )
      .toList();

    final summaries = _balanceCalculator.calculateByCurrency(
      filteredTransactions
          .map(
            (transaction) => BalanceLineItem(
              type: transaction.type,
              amountMinor: transaction.amountMinor,
              currency: transaction.currency,
            ),
          )
          .toList(),
    );

    final totalsByType = <String, Map<TransactionType, int>>{};
    for (final transaction in filteredTransactions) {
      final byType = totalsByType.putIfAbsent(transaction.currency, () => {});
      byType[transaction.type] =
          (byType[transaction.type] ?? 0) + transaction.amountMinor;
    }

    return FinancialReport(
      range: normalized,
      transactionCount: filteredTransactions.length,
      summaries: summaries,
      totalsByType: totalsByType,
    );
  }

  Future<ComprehensiveReport> generateComprehensiveReport(
    ReportRange range, {
    ReportFilters filters = const ReportFilters(),
    bool includeArchived = false,
  }) async {
    final normalized = normalizeRange(range);
    final attendance = await generateAttendanceReport(
      normalized,
      filters: filters,
      includeArchived: includeArchived,
    );
    final financial = await generateFinancialReport(
      normalized,
      filters: filters,
      includeArchived: includeArchived,
    );

    return ComprehensiveReport(
      range: normalized,
      attendance: attendance,
      financial: financial,
    );
  }
}
