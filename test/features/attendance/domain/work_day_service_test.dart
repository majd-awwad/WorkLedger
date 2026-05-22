import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/features/attendance/data/work_day_repository.dart';
import 'package:workledger/features/attendance/domain/work_day_service.dart';

class _FakeWorkDayRepository implements WorkDayRepository {
  final List<WorkDay> workDays = [];
  final List<Shift> shifts = [];
  int _nextWorkDayId = 1;
  int _nextShiftId = 1;

  @override
  Stream<List<WorkDay>> watchByDateRange(DateTime start, DateTime end) async* {
    yield workDays
        .where(
          (day) => day.date.isAfter(start) && day.date.isBefore(end),
        )
        .toList();
  }

  @override
  Stream<WorkDay?> watchById(int id) async* {
    yield workDays.where((day) => day.id == id).firstOrNull;
  }

  @override
  Future<WorkDay?> fetchById(int id) async {
    return workDays.where((day) => day.id == id).firstOrNull;
  }

  @override
  Future<WorkDay?> fetchByDate(DateTime date) async {
    return workDays.where((day) => day.date == date).firstOrNull;
  }

  @override
  Future<int> createWorkDay(WorkDaysCompanion entry) async {
    final id = _nextWorkDayId++;
    final data = WorkDay(
      id: id,
      date: entry.date.value,
      attendanceType: entry.attendanceType.value,
      notes: entry.notes.present ? entry.notes.value : null,
      status: entry.status.value,
      createdAt: entry.createdAt.value,
      updatedAt: entry.updatedAt.value,
      deletedAt: entry.deletedAt.present ? entry.deletedAt.value : null,
      archivedAt: entry.archivedAt.present ? entry.archivedAt.value : null,
    );
    workDays.add(data);
    return id;
  }

  @override
  Future<void> updateWorkDay(WorkDay entry) async {
    final index = workDays.indexWhere((day) => day.id == entry.id);
    if (index == -1) {
      throw StateError('Missing work day');
    }
    workDays[index] = entry;
  }

  @override
  Stream<List<Shift>> watchShifts(int workDayId) async* {
    yield shifts.where((shift) => shift.workDayId == workDayId).toList();
  }

  @override
  Future<int> createShift(ShiftsCompanion entry) async {
    final id = _nextShiftId++;
    final data = Shift(
      id: id,
      workDayId: entry.workDayId.value,
      startTime: entry.startTime.value,
      endTime: entry.endTime.value,
      breakMinutes: entry.breakMinutes.value,
      status: entry.status.value,
      createdAt: entry.createdAt.value,
      deletedAt: entry.deletedAt.present ? entry.deletedAt.value : null,
      archivedAt: entry.archivedAt.present ? entry.archivedAt.value : null,
    );
    shifts.add(data);
    return id;
  }

  @override
  Future<void> deleteShift(int shiftId) async {
    shifts.removeWhere((shift) => shift.id == shiftId);
  }

  @override
  Future<void> deleteShiftForWorkDay(int workDayId) async {
    shifts.removeWhere((shift) => shift.workDayId == workDayId);
  }

  @override
  Stream<List<Attachment>> watchAttachments(int workDayId) async* {
    throw UnimplementedError();
  }

  @override
  Future<int> addAttachment(AttachmentsCompanion entry) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteAttachment(int attachmentId) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteWorkDay(int id) async {
    workDays.removeWhere((day) => day.id == id);
    shifts.removeWhere((shift) => shift.workDayId == id);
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

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => this.isEmpty ? null : first;
}

void main() {
  test('createWorkDay stores date as UTC', () async {
    final repo = _FakeWorkDayRepository();
    final runner = TransactionRunner(_NoopDb.instance);
    final service = WorkDayService(
      repository: repo,
      transactionRunner: runner,
      now: () => DateTime(2024, 5, 16, 12, 0),
    );

    final id = await service.createWorkDay(
      WorkDayCreateInput(
        date: DateTime(2024, 5, 16, 8, 0),
        attendanceType: AttendanceType.fullTime,
      ),
    );

    final workDay = await repo.fetchById(id);
    expect(workDay, isNotNull);
    expect(workDay!.date.isUtc, true);
  });

  test('replaceShifts clears and inserts', () async {
    final repo = _FakeWorkDayRepository();
    final runner = TransactionRunner(_NoopDb.instance);
    final service = WorkDayService(
      repository: repo,
      transactionRunner: runner,
      now: () => DateTime(2024, 5, 16, 12, 0),
    );

    final workDayId = await service.createWorkDay(
      WorkDayCreateInput(
        date: DateTime(2024, 5, 16),
        attendanceType: AttendanceType.fullTime,
      ),
    );

    await service.addShift(
      workDayId: workDayId,
      shift: ShiftInput(
        start: DateTime(2024, 5, 16, 9, 0),
        end: DateTime(2024, 5, 16, 12, 0),
        breakMinutes: 0,
      ),
    );

    expect(repo.shifts, hasLength(1));

    await service.replaceShifts(
      workDayId: workDayId,
      shifts: [
        ShiftInput(
          start: DateTime(2024, 5, 16, 13, 0),
          end: DateTime(2024, 5, 16, 17, 0),
          breakMinutes: 15,
        ),
      ],
    );

    expect(repo.shifts, hasLength(1));
    expect(repo.shifts.first.breakMinutes, 15);
  });
}
