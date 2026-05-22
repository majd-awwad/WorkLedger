import 'package:workledger/core/database/profile_database.dart';

abstract class AuditLogRepository {
  Stream<List<AuditLog>> watchByDateRange(DateTime start, DateTime end);
  Future<int> createAuditLog(AuditLogsCompanion entry);
}

class DriftAuditLogRepository implements AuditLogRepository {
  DriftAuditLogRepository(this._dao);

  final AuditLogsDao _dao;

  @override
  Stream<List<AuditLog>> watchByDateRange(DateTime start, DateTime end) {
    return _dao.watchByDateRange(start, end);
  }

  @override
  Future<int> createAuditLog(AuditLogsCompanion entry) {
    return _dao.insertAuditLog(entry);
  }
}
