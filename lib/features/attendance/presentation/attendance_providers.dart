import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/attendance/data/work_day_repository.dart';
import 'package:workledger/features/attendance/domain/attendance_calendar_service.dart';
import 'package:workledger/features/attendance/domain/work_day_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final attendanceActiveProfileProvider = activeProfileStreamProvider;

final attendanceProfileDatabaseProvider = activeProfileDatabaseProvider;

final attendanceWorkDayRepositoryProvider =
    Provider<WorkDayRepository?>((ref) {
  final db = ref.watch(attendanceProfileDatabaseProvider);
  if (db == null) {
    return null;
  }

  return DriftWorkDayRepository(
    workDaysDao: db.workDaysDao,
    shiftsDao: db.shiftsDao,
    attachmentsDao: db.attachmentsDao,
  );
});

final attendanceWorkDayServiceProvider = Provider<WorkDayService?>((ref) {
  final repository = ref.watch(attendanceWorkDayRepositoryProvider);
  final db = ref.watch(attendanceProfileDatabaseProvider);
  if (repository == null || db == null) {
    return null;
  }

  return WorkDayService(
    repository: repository,
    transactionRunner: TransactionRunner(db),
  );
});

final attendanceCalendarServiceProvider =
    Provider<AttendanceCalendarService?>((ref) {
  final repository = ref.watch(attendanceWorkDayRepositoryProvider);
  if (repository == null) {
    return null;
  }

  return AttendanceCalendarService(repository: repository);
});

final attendanceMonthProvider = StateProvider<DateTime>((ref) => DateTime.now());

final attendanceCalendarDaysProvider =
    StreamProvider<List<CalendarDayEntry>>((ref) {
  final service = ref.watch(attendanceCalendarServiceProvider);
  if (service == null) {
    return Stream.value(const []);
  }

  final month = ref.watch(attendanceMonthProvider);
  return service.watchMonthDays(year: month.year, month: month.month);
});

final attendanceWorkDayByDateProvider =
    StreamProvider.family<WorkDay?, DateTime>((ref, date) {
  final repository = ref.watch(attendanceWorkDayRepositoryProvider);
  if (repository == null) {
    return Stream.value(null);
  }

  final dayUtc = TimeHelpers.utcDateOnly(date);
  return repository.watchByDateRange(dayUtc, dayUtc).map(
        (entries) => entries.isEmpty ? null : entries.first,
      );
});

final attendanceShiftsProvider =
    StreamProvider.family<List<Shift>, int>((ref, workDayId) {
  final repository = ref.watch(attendanceWorkDayRepositoryProvider);
  if (repository == null) {
    return Stream.value(const []);
  }

  return repository.watchShifts(workDayId).map(
        (shifts) => shifts
            .where((shift) => shift.status == RecordStatus.active)
            .toList(),
      );
});

final attendanceDayControllerProvider =
    Provider<AttendanceDayController?>((ref) {
  final service = ref.watch(attendanceWorkDayServiceProvider);
  if (service == null) {
    return null;
  }
  return AttendanceDayController(service);
});

class AttendanceDayController {
  AttendanceDayController(this._service);

  final WorkDayService _service;

  Future<WorkDay> ensureDay({
    required DateTime date,
    required AttendanceType attendanceType,
  }) async {
    final result = await _service.ensureWorkDay(
      date: date,
      attendanceType: attendanceType,
    );

    if (!result.created && result.workDay.attendanceType != attendanceType) {
      return _service.updateWorkDay(
        WorkDayUpdateInput(
          id: result.workDay.id,
          attendanceType: attendanceType,
        ),
      );
    }

    return result.workDay;
  }

  Future<WorkDay> updateDay({
    required int workDayId,
    AttendanceType? attendanceType,
    String? notes,
  }) {
    return _service.updateWorkDay(
      WorkDayUpdateInput(
        id: workDayId,
        attendanceType: attendanceType,
        notes: notes,
      ),
    );
  }

  Future<void> addShift({
    required int workDayId,
    required ShiftInput shift,
  }) {
    return _service.addShift(workDayId: workDayId, shift: shift);
  }

  Future<void> deleteShift(int shiftId) {
    return _service.deleteShift(shiftId);
  }

  Future<void> deleteWorkDay(int id) {
    return _service.deleteWorkDay(id);
  }
}
