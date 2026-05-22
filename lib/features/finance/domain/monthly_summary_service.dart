import 'package:workledger/core/constants/app_constants.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/attendance/domain/overtime_calculator.dart';
import 'package:workledger/features/finance/data/monthly_summary_repository.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';
import 'package:workledger/features/reports/data/report_repository.dart';
import 'package:workledger/features/reports/domain/report_models.dart';

class MonthlySummaryService {
  MonthlySummaryService({
    required MonthlySummaryRepository summaryRepository,
    required ReportRepository reportRepository,
    OvertimeCalculator? overtimeCalculator,
    BalanceCalculator? balanceCalculator,
    int? standardHours,
    String? defaultCurrency,
  })  : _summaryRepository = summaryRepository,
        _reportRepository = reportRepository,
        _overtimeCalculator = overtimeCalculator ?? const OvertimeCalculator(),
        _balanceCalculator = balanceCalculator ?? const BalanceCalculator(),
        _standardHours = standardHours ?? AppConstants.defaultStandardHours,
        _defaultCurrency = defaultCurrency ?? 'SAR';

  final MonthlySummaryRepository _summaryRepository;
  final ReportRepository _reportRepository;
  final OvertimeCalculator _overtimeCalculator;
  final BalanceCalculator _balanceCalculator;
  final int _standardHours;
  final String _defaultCurrency;

  Future<MonthlySummary> generateAndSave(int year, int month) async {
    final yearMonth = '${year}-${month.toString().padLeft(2, '0')}';
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 1);
    final range = ReportRange(start: start, end: end);

    final workDays = await _reportRepository.fetchWorkDays(range);
    final shifts = await _reportRepository.fetchShifts(range);
    final transactions = await _reportRepository.fetchTransactions(range);

    var totalMinutes = 0;
    var overtimeMinutes = 0;

    final shiftsByWorkDay = <int, List<Shift>>{};
    for (final shift in shifts) {
      shiftsByWorkDay.putIfAbsent(shift.workDayId, () => []).add(shift);
    }

    for (final day in workDays) {
      final dayShifts = shiftsByWorkDay[day.id] ?? const [];
      if (dayShifts.isEmpty) continue;
      final spans = dayShifts
          .map((s) => ShiftSpan(start: s.startTime, end: s.endTime, breakMinutes: s.breakMinutes))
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

    final activeTxs = transactions.where((t) => t.status == RecordStatus.active).toList();
    final lineItems = activeTxs
        .map((t) => BalanceLineItem(type: t.type, amountMinor: t.amountMinor, currency: t.currency))
        .toList();
    final balances = _balanceCalculator.calculateByCurrency(lineItems);
    final balance = balances[_defaultCurrency] ?? const BalanceSummary(
      earningsMinor: 0,
      deductionsMinor: 0,
      netBalanceMinor: 0,
      currency: 'SAR',
    );

    await _summaryRepository.upsertSummary(MonthlySummariesCompanion.insert(
      yearMonth: yearMonth,
      totalEarningsMinor: balance.earningsMinor,
      totalHours: totalMinutes / 60.0,
      overtimeHours: overtimeMinutes / 60.0,
      totalDeductionsMinor: balance.deductionsMinor,
      netBalanceMinor: balance.netBalanceMinor,
      currency: _defaultCurrency,
      status: RecordStatus.active,
      lastUpdated: DateTime.now(),
    ));

    return (await _summaryRepository.fetchByYearMonth(yearMonth))!;
  }
}
