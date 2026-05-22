import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/reports/domain/report_models.dart';

abstract class ReportRepository {
  Future<List<WorkDay>> fetchWorkDays(ReportRange range);
  Future<List<Shift>> fetchShifts(ReportRange range);
  Future<List<Transaction>> fetchTransactions(ReportRange range);
}

class DriftReportRepository implements ReportRepository {
  DriftReportRepository({
    required WorkDaysDao workDaysDao,
    required ShiftsDao shiftsDao,
    required TransactionsDao transactionsDao,
  })  : _workDaysDao = workDaysDao,
        _shiftsDao = shiftsDao,
        _transactionsDao = transactionsDao;

  final WorkDaysDao _workDaysDao;
  final ShiftsDao _shiftsDao;
  final TransactionsDao _transactionsDao;

  @override
  Future<List<WorkDay>> fetchWorkDays(ReportRange range) {
    return _workDaysDao.watchByDateRange(range.start, range.end).first;
  }

  @override
  Future<List<Shift>> fetchShifts(ReportRange range) {
    return _shiftsDao.watchByWorkDayRange(range.start, range.end).first;
  }

  @override
  Future<List<Transaction>> fetchTransactions(ReportRange range) {
    return _transactionsDao.watchByDateRange(range.start, range.end).first;
  }
}
