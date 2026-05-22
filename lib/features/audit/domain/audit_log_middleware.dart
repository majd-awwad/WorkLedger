import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';

abstract class AuditLogWriter {
  Future<int> insertAuditLog(AuditLogsCompanion entry);
}

class DriftAuditLogWriter implements AuditLogWriter {
  DriftAuditLogWriter(this._dao);

  final AuditLogsDao _dao;

  @override
  Future<int> insertAuditLog(AuditLogsCompanion entry) {
    return _dao.insertAuditLog(entry);
  }
}

class AuditLogMiddleware {
  AuditLogMiddleware({
    required this.auditLogWriter,
    required this.transactionRunner,
  });

  final AuditLogWriter auditLogWriter;
  final TransactionRunner transactionRunner;

  Future<int> log({
    required String tableName,
    required int recordId,
    required AuditAction action,
    Map<String, Object?>? oldValues,
    Map<String, Object?>? newValues,
    DateTime? performedAt,
  }) {
    final timestamp = (performedAt ?? DateTime.now()).toUtc();
    return auditLogWriter.insertAuditLog(
      AuditLogsCompanion.insert(
        tableNameValue: tableName,
        recordId: recordId,
        action: action,
        oldValues: Value(oldValues == null ? null : jsonEncode(oldValues)),
        newValues: Value(newValues == null ? null : jsonEncode(newValues)),
        status: RecordStatus.active,
        performedAt: timestamp,
      ),
    );
  }

  Future<T> runWithAudit<T>({
    required Future<T> Function() action,
    required String tableName,
    required int recordId,
    required AuditAction auditAction,
    Map<String, Object?>? oldValues,
    Map<String, Object?>? newValues,
    DateTime? performedAt,
  }) {
    return transactionRunner.run(() async {
      final result = await action();
      await log(
        tableName: tableName,
        recordId: recordId,
        action: auditAction,
        oldValues: oldValues,
        newValues: newValues,
        performedAt: performedAt,
      );
      return result;
    });
  }
}
