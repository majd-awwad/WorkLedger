import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/features/audit/domain/audit_log_middleware.dart';

class _FakeAuditLogWriter implements AuditLogWriter {
  final inserted = <AuditLogsCompanion>[];

  @override
  Future<int> insertAuditLog(AuditLogsCompanion entry) async {
    inserted.add(entry);
    return inserted.length;
  }
}

class _NoopDb extends GeneratedDatabase {
  _NoopDb._() : super(NativeDatabase.memory());

  static final _NoopDb instance = _NoopDb._();

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy();

  @override
  Iterable<TableInfo<Table, Object?>> get allTables => const [];

  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => const [];
}

class _FakeTransactionRunner extends TransactionRunner {
  _FakeTransactionRunner() : super(_NoopDb.instance);
}

void main() {
  test('log writes audit log entry', () async {
    final writer = _FakeAuditLogWriter();
    final runner = _FakeTransactionRunner();
    final middleware = AuditLogMiddleware(
      auditLogWriter: writer,
      transactionRunner: runner,
    );

    await middleware.log(
      tableName: 'transactions',
      recordId: 1,
      action: AuditAction.create,
      oldValues: {'a': 1},
      newValues: {'b': 'x'},
      performedAt: DateTime.utc(2024, 5, 16),
    );

    expect(writer.inserted, hasLength(1));
    final entry = writer.inserted.first;
    expect(entry.tableNameValue.value, 'transactions');
    expect(entry.recordId.value, 1);
    expect(entry.action.value, AuditAction.create);
    expect(entry.status.value, RecordStatus.active);
    expect(
      jsonDecode(entry.oldValues.value as String),
      {'a': 1},
    );
    expect(
      jsonDecode(entry.newValues.value as String),
      {'b': 'x'},
    );
  });

  test('runWithAudit executes action and logs', () async {
    final writer = _FakeAuditLogWriter();
    final runner = _FakeTransactionRunner();
    final middleware = AuditLogMiddleware(
      auditLogWriter: writer,
      transactionRunner: runner,
    );

    final result = await middleware.runWithAudit(
      action: () async => 'ok',
      tableName: 'wage_history',
      recordId: 7,
      auditAction: AuditAction.update,
      oldValues: {'old': true},
      newValues: {'new': false},
      performedAt: DateTime.utc(2024, 5, 17),
    );

    expect(result, 'ok');
    expect(writer.inserted, hasLength(1));
    expect(writer.inserted.first.action.value, AuditAction.update);
  });
}
