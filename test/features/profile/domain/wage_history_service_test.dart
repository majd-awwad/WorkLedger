import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/features/profile/data/wage_history_repository.dart';
import 'package:workledger/features/profile/domain/wage_history_service.dart';

class _FakeWageRepo implements WageHistoryRepository {
  final List<WageHistoryData> _data = [];
  int _nextId = 1;

  @override
  Stream<List<WageHistoryData>> watchAll() async* {
    yield List<WageHistoryData>.from(_data);
  }

  @override
  Future<WageHistoryData?> fetchLatest() async {
    if (_data.isEmpty) {
      return null;
    }
    _data.sort((a, b) => b.effectiveDate.compareTo(a.effectiveDate));
    return _data.first;
  }

  @override
  Future<int> createWageHistory(WageHistoryCompanion entry) async {
    final id = _nextId++;
    final data = WageHistoryData(
      id: id,
      wageType: entry.wageType.value,
      wageAmountMinor: entry.wageAmountMinor.value,
      currency: entry.currency.value,
      effectiveDate: entry.effectiveDate.value,
      endDate: entry.endDate.present ? entry.endDate.value : null,
      status: entry.status.value,
      createdAt: entry.createdAt.value,
      deletedAt: entry.deletedAt.present ? entry.deletedAt.value : null,
      archivedAt: entry.archivedAt.present ? entry.archivedAt.value : null,
    );
    _data.add(data);
    return id;
  }

  @override
  Future<void> updateWageHistory(WageHistoryData entry) async {
    final index = _data.indexWhere((item) => item.id == entry.id);
    if (index == -1) {
      throw StateError('Missing wage record');
    }
    _data[index] = entry;
  }

  @override
  Future<void> setEndDate(int id, DateTime endDate) async {
    final index = _data.indexWhere((item) => item.id == id);
    if (index == -1) {
      throw StateError('Missing wage record');
    }
    _data[index] = _data[index].copyWith(endDate: Value(endDate));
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

void main() {
  test('first wage record inserts without end date', () async {
    final repo = _FakeWageRepo();
    final runner = TransactionRunner(_NoopDb.instance);
    final service = WageHistoryService(
      repository: repo,
      transactionRunner: runner,
      now: () => DateTime(2024, 5, 16, 12, 0),
    );

    await service.recordWageChange(
      wageType: WageType.daily,
      wageAmountMinor: 10000,
      currency: 'USD',
      effectiveDate: DateTime.utc(2024, 5, 16),
    );

    final latest = await repo.fetchLatest();
    expect(latest, isNotNull);
    expect(latest!.endDate, isNull);
    expect(latest.createdAt.isUtc, true);
  });

  test('rejects non-increasing effective dates', () async {
    final repo = _FakeWageRepo();
    final runner = TransactionRunner(_NoopDb.instance);
    final service = WageHistoryService(
      repository: repo,
      transactionRunner: runner,
      now: () => DateTime(2024, 5, 16, 12, 0),
    );

    await service.recordWageChange(
      wageType: WageType.daily,
      wageAmountMinor: 10000,
      currency: 'USD',
      effectiveDate: DateTime.utc(2024, 5, 16),
    );

    expect(
      () => service.recordWageChange(
        wageType: WageType.daily,
        wageAmountMinor: 11000,
        currency: 'USD',
        effectiveDate: DateTime.utc(2024, 5, 16),
      ),
      throwsArgumentError,
    );
  });

  test('sets end date on previous record', () async {
    final repo = _FakeWageRepo();
    final runner = TransactionRunner(_NoopDb.instance);
    final service = WageHistoryService(
      repository: repo,
      transactionRunner: runner,
      now: () => DateTime(2024, 5, 16, 12, 0),
    );

    await service.recordWageChange(
      wageType: WageType.daily,
      wageAmountMinor: 10000,
      currency: 'USD',
      effectiveDate: DateTime.utc(2024, 5, 16),
    );

    await service.recordWageChange(
      wageType: WageType.daily,
      wageAmountMinor: 11000,
      currency: 'USD',
      effectiveDate: DateTime.utc(2024, 5, 17),
    );

    final latest = await repo.fetchLatest();
    expect(latest, isNotNull);
    expect(latest!.wageAmountMinor, 11000);

    final previous = repo.watchAll().first;
    final records = await previous;
    final first = records.firstWhere((item) => item.wageAmountMinor == 10000);
    expect(first.endDate, DateTime.utc(2024, 5, 17));
  });
}
