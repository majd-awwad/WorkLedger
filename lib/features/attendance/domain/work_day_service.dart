import 'package:drift/drift.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/attendance/data/work_day_repository.dart';

class WorkDayCreateInput {
  const WorkDayCreateInput({
    required this.date,
    required this.attendanceType,
    this.notes,
  });

  final DateTime date;
  final AttendanceType attendanceType;
  final String? notes;
}

class WorkDayUpdateInput {
  const WorkDayUpdateInput({
    required this.id,
    this.attendanceType,
    this.notes,
    this.status,
  });

  final int id;
  final AttendanceType? attendanceType;
  final String? notes;
  final RecordStatus? status;
}

class WorkDayCreateResult {
  const WorkDayCreateResult({
    required this.workDay,
    required this.created,
  });

  final WorkDay workDay;
  final bool created;
}

class ShiftInput {
  const ShiftInput({
    required this.start,
    required this.end,
    this.breakMinutes = 0,
  });

  final DateTime start;
  final DateTime end;
  final int breakMinutes;
}

typedef WorkDayNowProvider = DateTime Function();

class WorkDayService {
  WorkDayService({
    required WorkDayRepository repository,
    required TransactionRunner transactionRunner,
    WorkDayNowProvider? now,
  })  : _repository = repository,
        _transactionRunner = transactionRunner,
        _now = now ?? DateTime.now;

  final WorkDayRepository _repository;
  final TransactionRunner _transactionRunner;
  final WorkDayNowProvider _now;

  Stream<List<WorkDay>> watchByDateRange(DateTime start, DateTime end) {
    return _repository.watchByDateRange(start, end);
  }

  Stream<WorkDay?> watchById(int id) {
    return _repository.watchById(id);
  }

  Future<int> createWorkDay(WorkDayCreateInput input) {
    _validateDate(input.date);
    final timestamp = TimeHelpers.toUtc(_now());
    final dateOnly = TimeHelpers.utcDateOnly(input.date);

    final entry = WorkDaysCompanion.insert(
      date: dateOnly,
      attendanceType: input.attendanceType,
      status: RecordStatus.active,
      createdAt: timestamp,
      updatedAt: timestamp,
      notes: input.notes == null ? const Value.absent() : Value(input.notes),
      deletedAt: const Value.absent(),
      archivedAt: const Value.absent(),
    );

    return _repository.createWorkDay(entry);
  }

  Future<WorkDayCreateResult> ensureWorkDay({
    required DateTime date,
    required AttendanceType attendanceType,
  }) async {
    final dateOnly = TimeHelpers.utcDateOnly(date);
    final existing = await _repository.fetchByDate(dateOnly);
    if (existing != null) {
      return WorkDayCreateResult(workDay: existing, created: false);
    }

    final id = await createWorkDay(
      WorkDayCreateInput(
        date: date,
        attendanceType: attendanceType,
      ),
    );

    final created = await _repository.fetchById(id);
    if (created == null) {
      throw StateError('Failed to create work day');
    }

    return WorkDayCreateResult(workDay: created, created: true);
  }

  Future<WorkDay> updateWorkDay(WorkDayUpdateInput input) async {
    final existing = await _repository.fetchById(input.id);
    if (existing == null) {
      throw StateError('Work day not found');
    }

    final updated = existing.copyWith(
      attendanceType: input.attendanceType ?? existing.attendanceType,
      notes: input.notes == null ? const Value.absent() : Value(input.notes),
      status: input.status ?? existing.status,
      updatedAt: TimeHelpers.toUtc(_now()),
    );

    await _repository.updateWorkDay(updated);
    return updated;
  }

  Future<void> addShift({
    required int workDayId,
    required ShiftInput shift,
  }) {
    _validateShift(shift);
    final timestamp = TimeHelpers.toUtc(_now());

    final entry = ShiftsCompanion.insert(
      workDayId: workDayId,
      startTime: TimeHelpers.toUtc(shift.start),
      endTime: TimeHelpers.toUtc(shift.end),
      breakMinutes: Value(shift.breakMinutes),
      status: RecordStatus.active,
      createdAt: timestamp,
      deletedAt: const Value.absent(),
      archivedAt: const Value.absent(),
    );

    return _repository.createShift(entry).then((_) => null);
  }

  Future<void> replaceShifts({
    required int workDayId,
    required List<ShiftInput> shifts,
  }) {
    for (final shift in shifts) {
      _validateShift(shift);
    }

    return _transactionRunner.run(() async {
      await _repository.deleteShiftForWorkDay(workDayId);
      for (final shift in shifts) {
        await addShift(workDayId: workDayId, shift: shift);
      }
    });
  }

  Future<void> deleteShift(int shiftId) {
    return _repository.deleteShift(shiftId);
  }

  Future<void> deleteWorkDay(int id) async {
    await _repository.deleteShiftForWorkDay(id);
    return _repository.deleteWorkDay(id);
  }
}

void _validateDate(DateTime value) {
  if (value.isUtc) {
    return;
  }
}

void _validateShift(ShiftInput shift) {
  if (shift.breakMinutes < 0) {
    throw ArgumentError.value(shift.breakMinutes, 'breakMinutes');
  }
  if (shift.start == shift.end) {
    throw ArgumentError('Shift start and end cannot be equal');
  }
}
