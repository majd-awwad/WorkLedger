import 'package:drift/drift.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/audit/domain/audit_log_middleware.dart';
import 'package:workledger/features/finance/data/transaction_repository.dart';

class TransactionCreateInput {
  const TransactionCreateInput({
    required this.type,
    required this.amountMinor,
    required this.currency,
    required this.date,
    this.workDayId,
    this.notes,
  });

  final TransactionType type;
  final int amountMinor;
  final String currency;
  final DateTime date;
  final int? workDayId;
  final String? notes;
}

class TransactionUpdateInput {
  const TransactionUpdateInput({
    required this.id,
    this.type,
    this.amountMinor,
    this.currency,
    this.date,
    this.workDayId,
    this.notes,
  });

  final int id;
  final TransactionType? type;
  final int? amountMinor;
  final String? currency;
  final DateTime? date;
  final int? workDayId;
  final String? notes;
}

typedef TransactionNowProvider = DateTime Function();

class TransactionService {
  TransactionService({
    required TransactionRepository repository,
    required TransactionRunner transactionRunner,
    required AuditLogMiddleware auditLogMiddleware,
    TransactionNowProvider? now,
  })  : _repository = repository,
        _transactionRunner = transactionRunner,
        _auditLog = auditLogMiddleware,
        _now = now ?? DateTime.now;

  final TransactionRepository _repository;
  final TransactionRunner _transactionRunner;
  final AuditLogMiddleware _auditLog;
  final TransactionNowProvider _now;

  Stream<List<Transaction>> watchByDateRange(DateTime start, DateTime end) {
    return _repository.watchByDateRange(start, end);
  }

  Stream<List<Transaction>> watchByCurrency(String currency) {
    return _repository.watchByCurrency(currency);
  }

  Future<Transaction?> fetchById(int id) {
    return _repository.fetchById(id);
  }

  Stream<List<Attachment>> watchAttachments(int transactionId) {
    return _repository.watchAttachments(transactionId);
  }

  Future<int> addAttachment(AttachmentsCompanion entry) {
    return _repository.addAttachment(entry);
  }

  Future<void> deleteAttachment(int attachmentId) {
    return _repository.deleteAttachment(attachmentId);
  }

  Future<int> createTransaction(TransactionCreateInput input) async {
    _validateAmount(input.amountMinor);
    final currency = _validateCurrency(input.currency);

    final nowUtc = TimeHelpers.toUtc(_now());
    final dateUtc = TimeHelpers.utcDateOnly(input.date);

    final entry = TransactionsCompanion.insert(
      workDayId: input.workDayId == null
          ? const Value.absent()
          : Value(input.workDayId),
      type: input.type,
      amountMinor: input.amountMinor,
      currency: currency,
      date: dateUtc,
      notes: input.notes == null ? const Value.absent() : Value(input.notes),
      status: RecordStatus.active,
      createdAt: nowUtc,
      updatedAt: nowUtc,
      deletedAt: const Value.absent(),
      archivedAt: const Value.absent(),
    );

    return _transactionRunner.run(() async {
      final id = await _repository.createTransaction(entry);
      await _auditLog.log(
        tableName: _transactionTableName,
        recordId: id,
        action: AuditAction.create,
        newValues: _auditValues(
          id: id,
          type: input.type,
          amountMinor: input.amountMinor,
          currency: currency,
          date: dateUtc,
          workDayId: input.workDayId,
          notes: input.notes,
          status: RecordStatus.active,
          createdAt: nowUtc,
          updatedAt: nowUtc,
          archivedAt: null,
        ),
        performedAt: nowUtc,
      );
      return id;
    });
  }

  Future<Transaction> updateTransaction(TransactionUpdateInput input) async {
    final current = await _repository.fetchById(input.id);
    if (current == null) {
      throw StateError('Transaction not found');
    }

    if (input.amountMinor != null) {
      _validateAmount(input.amountMinor!);
    }

    final currency = input.currency == null
        ? current.currency
        : _validateCurrency(input.currency!);

    final updated = current.copyWith(
      type: input.type ?? current.type,
      amountMinor: input.amountMinor ?? current.amountMinor,
      currency: currency,
      date: input.date == null ? current.date : TimeHelpers.utcDateOnly(input.date!),
      workDayId: input.workDayId == null
          ? const Value.absent()
          : Value(input.workDayId),
      notes: input.notes == null ? const Value.absent() : Value(input.notes),
      updatedAt: TimeHelpers.toUtc(_now()),
    );

    return _transactionRunner.run(() async {
      await _repository.updateTransaction(updated);
      await _auditLog.log(
        tableName: _transactionTableName,
        recordId: updated.id,
        action: AuditAction.update,
        oldValues: _auditValuesFromTransaction(current),
        newValues: _auditValuesFromTransaction(updated),
        performedAt: updated.updatedAt,
      );
      return updated;
    });
  }

  Future<Transaction> deleteTransaction(int id) async {
    final current = await _repository.fetchById(id);
    if (current == null) {
      throw StateError('Transaction not found');
    }

    if (current.status == RecordStatus.archived) {
      return current;
    }

    final nowUtc = TimeHelpers.toUtc(_now());
    final updated = current.copyWith(
      status: RecordStatus.archived,
      updatedAt: nowUtc,
      archivedAt: Value(nowUtc),
    );

    return _transactionRunner.run(() async {
      await _repository.updateTransaction(updated);
      await _auditLog.log(
        tableName: _transactionTableName,
        recordId: updated.id,
        action: AuditAction.delete,
        oldValues: _auditValuesFromTransaction(current),
        newValues: _auditValuesFromTransaction(updated),
        performedAt: nowUtc,
      );
      return updated;
    });
  }
}

const String _transactionTableName = 'transactions';

void _validateAmount(int amountMinor) {
  if (amountMinor < 0) {
    throw ArgumentError.value(amountMinor, 'amountMinor', 'must be >= 0');
  }
}

String _validateCurrency(String currency) {
  final trimmed = currency.trim();
  if (trimmed.isEmpty) {
    throw ArgumentError.value(currency, 'currency', 'must not be empty');
  }
  return trimmed;
}

Map<String, Object?> _auditValuesFromTransaction(Transaction transaction) {
  return _auditValues(
    id: transaction.id,
    type: transaction.type,
    amountMinor: transaction.amountMinor,
    currency: transaction.currency,
    date: transaction.date,
    workDayId: transaction.workDayId,
    notes: transaction.notes,
    status: transaction.status,
    createdAt: transaction.createdAt,
    updatedAt: transaction.updatedAt,
    archivedAt: transaction.archivedAt,
  );
}

Map<String, Object?> _auditValues({
  required int id,
  required TransactionType type,
  required int amountMinor,
  required String currency,
  required DateTime date,
  required RecordStatus status,
  required DateTime createdAt,
  required DateTime updatedAt,
  int? workDayId,
  String? notes,
  DateTime? archivedAt,
}) {
  return {
    'id': id,
    'workDayId': workDayId,
    'type': type.name,
    'amountMinor': amountMinor,
    'currency': currency,
    'date': date.toIso8601String(),
    'notes': notes,
    'status': status.name,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'archivedAt': archivedAt?.toIso8601String(),
  };
}
