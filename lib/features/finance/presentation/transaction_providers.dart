import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/features/audit/domain/audit_log_middleware.dart';
import 'package:workledger/features/finance/domain/transaction_service.dart';
import 'package:workledger/features/finance/presentation/ledger_controller.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final _transactionRunnerProvider = Provider<TransactionRunner?>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) return null;
  return TransactionRunner(db);
});

final _auditLogWriterProvider = Provider<AuditLogWriter?>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) return null;
  return DriftAuditLogWriter(db.auditLogsDao);
});

final _auditLogMiddlewareProvider = Provider<AuditLogMiddleware?>((ref) {
  final writer = ref.watch(_auditLogWriterProvider);
  final runner = ref.watch(_transactionRunnerProvider);
  if (writer == null || runner == null) return null;
  return AuditLogMiddleware(
    auditLogWriter: writer,
    transactionRunner: runner,
  );
});

final transactionServiceProvider = Provider<TransactionService?>((ref) {
  final repo = ref.watch(transactionRepositoryProvider);
  final runner = ref.watch(_transactionRunnerProvider);
  final audit = ref.watch(_auditLogMiddlewareProvider);
  if (repo == null || runner == null || audit == null) return null;
  return TransactionService(
    repository: repo,
    transactionRunner: runner,
    auditLogMiddleware: audit,
  );
});
