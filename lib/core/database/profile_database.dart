import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../constants/app_constants.dart';
import '../constants/app_enums.dart';
import 'database_paths.dart';

part 'profile_database.g.dart';

@TableIndex(name: 'idx_wage_history_effective_date', columns: {#effectiveDate})
class WageHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get wageType => textEnum<WageType>()();
  IntColumn get wageAmountMinor => integer()();
  TextColumn get currency => text()();
  DateTimeColumn get effectiveDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get status => textEnum<RecordStatus>()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

@TableIndex(name: 'idx_work_days_date', columns: {#date})
@TableIndex(name: 'idx_work_days_status', columns: {#status})
@TableIndex(name: 'idx_work_days_attendance_type', columns: {#attendanceType})
class WorkDays extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get attendanceType => textEnum<AttendanceType>()();
  TextColumn get notes => text().nullable()();
  TextColumn get status => textEnum<RecordStatus>()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

@TableIndex(name: 'idx_shifts_work_day_id', columns: {#workDayId})
class Shifts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get workDayId => integer().references(WorkDays, #id)();
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime()();
  IntColumn get breakMinutes => integer().withDefault(const Constant(0))();
  TextColumn get status => textEnum<RecordStatus>()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

@TableIndex(name: 'idx_transactions_date_type', columns: {#date, #type})
@TableIndex(name: 'idx_transactions_status', columns: {#status})
@TableIndex(name: 'idx_transactions_currency', columns: {#currency})
class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get workDayId => integer().nullable().references(WorkDays, #id)();
  TextColumn get type => textEnum<TransactionType>()();
  IntColumn get amountMinor => integer()();
  TextColumn get currency => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get notes => text().nullable()();
  TextColumn get status => textEnum<RecordStatus>()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

@TableIndex(name: 'idx_attachments_parent', columns: {#parentType, #parentId})
class Attachments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get parentType => textEnum<AttachmentParentType>()();
  IntColumn get parentId => integer()();
  TextColumn get filePath => text()();
  TextColumn get fileType => textEnum<AttachmentFileType>()();
  TextColumn get originalName => text()();
  IntColumn get sizeBytes => integer()();
  BoolColumn get compressed => boolean()();
  TextColumn get status => textEnum<RecordStatus>()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

@TableIndex(name: 'idx_audit_logs_performed_at', columns: {#performedAt})
class AuditLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tableNameValue => text().named('table_name')();
  IntColumn get recordId => integer()();
  TextColumn get action => textEnum<AuditAction>()();
  TextColumn get oldValues => text().nullable()();
  TextColumn get newValues => text().nullable()();
  TextColumn get status => textEnum<RecordStatus>()();
  DateTimeColumn get performedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

@TableIndex(name: 'idx_monthly_summaries_year_month', columns: {#yearMonth})
class MonthlySummaries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get yearMonth => text()();
  IntColumn get totalEarningsMinor => integer()();
  RealColumn get totalHours => real()();
  RealColumn get overtimeHours => real()();
  IntColumn get totalDeductionsMinor => integer()();
  IntColumn get netBalanceMinor => integer()();
  TextColumn get currency => text()();
  TextColumn get status => textEnum<RecordStatus>()();
  DateTimeColumn get lastUpdated => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

class AppSettings extends Table {
  TextColumn get settingKey => text().named('key')();
  TextColumn get value => text()();
  TextColumn get status => textEnum<RecordStatus>()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {settingKey};
}

@DriftDatabase(
  tables: [
    WageHistory,
    WorkDays,
    Shifts,
    Transactions,
    Attachments,
    AuditLogs,
    MonthlySummaries,
    AppSettings,
  ],
  daos: [
    WageHistoryDao,
    WorkDaysDao,
    ShiftsDao,
    TransactionsDao,
    AttachmentsDao,
    AuditLogsDao,
    MonthlySummariesDao,
    AppSettingsDao,
  ],
)
class ProfileDatabase extends _$ProfileDatabase {
  ProfileDatabase({required this.profileId}) : super(_openProfileConnection(profileId));

  final int profileId;

  @override
  int get schemaVersion => AppConstants.dbSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async => m.createAll(),
      );
}

@DriftAccessor(tables: [WageHistory])
class WageHistoryDao extends DatabaseAccessor<ProfileDatabase>
    with _$WageHistoryDaoMixin {
  WageHistoryDao(super.db);

  Stream<List<WageHistoryData>> watchAll() {
    return (select(wageHistory)
          ..orderBy([
            (t) => OrderingTerm(
                  expression: t.effectiveDate,
                  mode: OrderingMode.desc,
                ),
          ]))
        .watch();
  }

  Future<WageHistoryData?> fetchLatest() {
    return (select(wageHistory)
          ..orderBy([
            (t) => OrderingTerm(
                  expression: t.effectiveDate,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<int> insertWageHistory(WageHistoryCompanion entry) {
    return into(wageHistory).insert(entry);
  }

  Future<void> updateWageHistory(WageHistoryData entry) {
    return update(wageHistory).replace(entry);
  }

  Future<void> setEndDate(int id, DateTime endDate) {
    return (update(wageHistory)..where((t) => t.id.equals(id))).write(
      WageHistoryCompanion(endDate: Value(endDate)),
    );
  }
}

@DriftAccessor(tables: [WorkDays])
class WorkDaysDao extends DatabaseAccessor<ProfileDatabase>
    with _$WorkDaysDaoMixin {
  WorkDaysDao(super.db);

  Stream<List<WorkDay>> watchByDateRange(
    DateTime start,
    DateTime end, {
    bool includeNonActive = false,
  }) {
    return (select(workDays)
          ..where((t) {
            var condition = t.date.isBetweenValues(start, end);
            if (!includeNonActive) {
              condition &= t.status.equals(RecordStatus.active.name);
            }
            return condition;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Stream<WorkDay?> watchById(int id) {
    return (select(workDays)..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  Future<WorkDay?> fetchById(int id) {
    return (select(workDays)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<WorkDay?> fetchByDate(DateTime date) {
    return (select(workDays)
          ..where((t) =>
              t.date.equals(date) &
              t.status.equals(RecordStatus.active.name)))
        .getSingleOrNull();
  }

  Future<int> insertWorkDay(WorkDaysCompanion entry) {
    return into(workDays).insert(entry);
  }

  Future<void> updateWorkDay(WorkDay entry) {
    return update(workDays).replace(entry);
  }

  Future<void> deleteWorkDay(int id) {
    return (delete(workDays)..where((t) => t.id.equals(id))).go();
  }
}

@DriftAccessor(tables: [Shifts, WorkDays])
class ShiftsDao extends DatabaseAccessor<ProfileDatabase>
    with _$ShiftsDaoMixin {
  ShiftsDao(super.db);

  Stream<List<Shift>> watchForWorkDay(int workDayId) {
    return (select(shifts)
          ..where((t) => t.workDayId.equals(workDayId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.startTime, mode: OrderingMode.asc),
          ]))
        .watch();
  }

  Stream<List<Shift>> watchByWorkDayRange(
    DateTime start,
    DateTime end,
  ) {
    final query = select(shifts).join([
      innerJoin(workDays, workDays.id.equalsExp(shifts.workDayId)),
    ])
      ..where(workDays.date.isBetweenValues(start, end))
      ..orderBy([
        OrderingTerm(expression: shifts.startTime, mode: OrderingMode.asc),
      ]);

    return query.watch().map(
          (rows) => rows.map((row) => row.readTable(shifts)).toList(),
        );
  }

  Future<int> insertShift(ShiftsCompanion entry) {
    return into(shifts).insert(entry);
  }

  Future<void> deleteShift(int id) {
    return (delete(shifts)..where((t) => t.id.equals(id))).go();
  }

  Future<void> deleteForWorkDay(int workDayId) {
    return (delete(shifts)..where((t) => t.workDayId.equals(workDayId))).go();
  }
}

@DriftAccessor(tables: [Transactions])
class TransactionsDao extends DatabaseAccessor<ProfileDatabase>
    with _$TransactionsDaoMixin {
  TransactionsDao(super.db);

  Stream<List<Transaction>> watchByDateRange(
    DateTime start,
    DateTime end, {
    bool includeNonActive = false,
  }) {
    return (select(transactions)
          ..where((t) {
            var condition = t.date.isBetweenValues(start, end);
            if (!includeNonActive) {
              condition &= t.status.equals(RecordStatus.active.name);
            }
            return condition;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Stream<List<Transaction>> watchByCurrency(String currency) {
    return (select(transactions)
          ..where((t) =>
              t.currency.equals(currency) &
              t.status.equals(RecordStatus.active.name))
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<Transaction?> fetchById(int id) {
    return (select(transactions)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<Transaction>> fetchByDateRange(DateTime start, DateTime end) {
    return (select(transactions)
          ..where((t) =>
              t.date.isBetweenValues(start, end) &
              t.status.equals(RecordStatus.active.name)))
        .get();
  }

  Future<int> insertTransaction(TransactionsCompanion entry) {
    return into(transactions).insert(entry);
  }

  Future<void> updateTransaction(Transaction entry) {
    return update(transactions).replace(entry);
  }
}

@DriftAccessor(tables: [Attachments])
class AttachmentsDao extends DatabaseAccessor<ProfileDatabase>
    with _$AttachmentsDaoMixin {
  AttachmentsDao(super.db);

  Stream<List<Attachment>> watchForParent(
    AttachmentParentType parentType,
    int parentId,
  ) {
    return (select(attachments)
          ..where(
            (t) => t.parentType.equals(parentType.name) &
                t.parentId.equals(parentId),
          )
          ..orderBy([
            (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<int> insertAttachment(AttachmentsCompanion entry) {
    return into(attachments).insert(entry);
  }

  Future<void> deleteAttachment(int id) {
    return (delete(attachments)..where((t) => t.id.equals(id))).go();
  }
}

@DriftAccessor(tables: [AuditLogs])
class AuditLogsDao extends DatabaseAccessor<ProfileDatabase>
    with _$AuditLogsDaoMixin {
  AuditLogsDao(super.db);

  Stream<List<AuditLog>> watchByDateRange(
    DateTime start,
    DateTime end,
  ) {
    return (select(auditLogs)
          ..where((t) => t.performedAt.isBetweenValues(start, end))
          ..orderBy([
            (t) => OrderingTerm(expression: t.performedAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<int> insertAuditLog(AuditLogsCompanion entry) {
    return into(auditLogs).insert(entry);
  }
}

@DriftAccessor(tables: [MonthlySummaries])
class MonthlySummariesDao extends DatabaseAccessor<ProfileDatabase>
    with _$MonthlySummariesDaoMixin {
  MonthlySummariesDao(super.db);

  Stream<MonthlySummary?> watchByYearMonth(String yearMonth) {
    return (select(monthlySummaries)
          ..where((t) => t.yearMonth.equals(yearMonth)))
        .watchSingleOrNull();
  }

  Future<MonthlySummary?> fetchByYearMonth(String yearMonth) {
    return (select(monthlySummaries)
          ..where((t) => t.yearMonth.equals(yearMonth)))
        .getSingleOrNull();
  }

  Future<int> upsertSummary(MonthlySummariesCompanion entry) {
    return into(monthlySummaries)
        .insert(entry, mode: InsertMode.insertOrReplace);
  }
}

@DriftAccessor(tables: [AppSettings])
class AppSettingsDao extends DatabaseAccessor<ProfileDatabase>
    with _$AppSettingsDaoMixin {
  AppSettingsDao(super.db);

  Stream<AppSetting?> watchByKey(String key) {
    return (select(appSettings)..where((t) => t.settingKey.equals(key)))
        .watchSingleOrNull();
  }

  Future<AppSetting?> fetchByKey(String key) {
    return (select(appSettings)..where((t) => t.settingKey.equals(key)))
        .getSingleOrNull();
  }

  Future<int> upsertSetting(AppSettingsCompanion entry) {
    return into(appSettings).insert(entry, mode: InsertMode.insertOrReplace);
  }
}

LazyDatabase _openProfileConnection(int profileId) {
  return LazyDatabase(() async {
    final path = await DatabasePaths.profileDbPath(profileId);
    return NativeDatabase(File(path));
  });
}
