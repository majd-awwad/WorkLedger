import 'package:workledger/core/database/profile_database.dart';

abstract class MonthlySummaryRepository {
  Stream<MonthlySummary?> watchByYearMonth(String yearMonth);
  Future<MonthlySummary?> fetchByYearMonth(String yearMonth);
  Future<int> upsertSummary(MonthlySummariesCompanion entry);
}

class DriftMonthlySummaryRepository implements MonthlySummaryRepository {
  DriftMonthlySummaryRepository(this._dao);

  final MonthlySummariesDao _dao;

  @override
  Stream<MonthlySummary?> watchByYearMonth(String yearMonth) {
    return _dao.watchByYearMonth(yearMonth);
  }

  @override
  Future<MonthlySummary?> fetchByYearMonth(String yearMonth) {
    return _dao.fetchByYearMonth(yearMonth);
  }

  @override
  Future<int> upsertSummary(MonthlySummariesCompanion entry) {
    return _dao.upsertSummary(entry);
  }
}
