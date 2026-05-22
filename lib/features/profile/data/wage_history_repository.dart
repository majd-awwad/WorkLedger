import 'package:workledger/core/database/profile_database.dart';

abstract class WageHistoryRepository {
  Stream<List<WageHistoryData>> watchAll();
  Future<WageHistoryData?> fetchLatest();
  Future<int> createWageHistory(WageHistoryCompanion entry);
  Future<void> updateWageHistory(WageHistoryData entry);
  Future<void> setEndDate(int id, DateTime endDate);
}

class DriftWageHistoryRepository implements WageHistoryRepository {
  DriftWageHistoryRepository(this._dao);

  final WageHistoryDao _dao;

  @override
  Stream<List<WageHistoryData>> watchAll() {
    return _dao.watchAll();
  }

  @override
  Future<WageHistoryData?> fetchLatest() {
    return _dao.fetchLatest();
  }

  @override
  Future<int> createWageHistory(WageHistoryCompanion entry) {
    return _dao.insertWageHistory(entry);
  }

  @override
  Future<void> updateWageHistory(WageHistoryData entry) {
    return _dao.updateWageHistory(entry);
  }

  @override
  Future<void> setEndDate(int id, DateTime endDate) {
    return _dao.setEndDate(id, endDate);
  }
}
