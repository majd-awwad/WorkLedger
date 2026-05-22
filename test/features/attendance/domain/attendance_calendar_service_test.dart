import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/attendance/data/work_day_repository.dart';
import 'package:workledger/features/attendance/domain/attendance_calendar_service.dart';

class _RangeCaptureRepo implements WorkDayRepository {
  DateTime? start;
  DateTime? end;

  @override
  Stream<List<WorkDay>> watchByDateRange(DateTime start, DateTime end) async* {
    this.start = start;
    this.end = end;
    yield const [];
  }

  @override
  Stream<WorkDay?> watchById(int id) {
    throw UnimplementedError();
  }

  @override
  Future<WorkDay?> fetchById(int id) {
    throw UnimplementedError();
  }

  @override
  Future<WorkDay?> fetchByDate(DateTime date) {
    throw UnimplementedError();
  }

  @override
  Future<int> createWorkDay(WorkDaysCompanion entry) {
    throw UnimplementedError();
  }

  @override
  Future<void> updateWorkDay(WorkDay entry) {
    throw UnimplementedError();
  }

  @override
  Stream<List<Shift>> watchShifts(int workDayId) {
    throw UnimplementedError();
  }

  @override
  Future<int> createShift(ShiftsCompanion entry) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteShift(int shiftId) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteShiftForWorkDay(int workDayId) {
    throw UnimplementedError();
  }

  @override
  Stream<List<Attachment>> watchAttachments(int workDayId) {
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
  Future<void> deleteWorkDay(int id) {
    throw UnimplementedError();
  }
}

void main() {
  test('watchMonthRaw uses UTC month boundaries', () async {
    final repo = _RangeCaptureRepo();
    final service = AttendanceCalendarService(repository: repo);

    await service.watchMonthRaw(year: 2024, month: 5).first;

    expect(repo.start, DateTime.utc(2024, 5, 1));
    expect(
      repo.end,
      DateTime.utc(2024, 6, 1).subtract(const Duration(microseconds: 1)),
    );
  });

  test('buildCalendarDays includes entries per day', () {
    final service = AttendanceCalendarService(repository: _RangeCaptureRepo());

    final days = [
      WorkDay(
        id: 1,
        date: DateTime.utc(2024, 5, 5),
        attendanceType: AttendanceType.fullTime,
        notes: null,
        status: RecordStatus.active,
        createdAt: DateTime.utc(2024, 5, 5),
        updatedAt: DateTime.utc(2024, 5, 5),
        deletedAt: null,
        archivedAt: null,
      ),
      WorkDay(
        id: 2,
        date: DateTime.utc(2024, 5, 20),
        attendanceType: AttendanceType.sick,
        notes: null,
        status: RecordStatus.archived,
        createdAt: DateTime.utc(2024, 5, 20),
        updatedAt: DateTime.utc(2024, 5, 20),
        deletedAt: null,
        archivedAt: null,
      ),
    ];

    final entries = service.buildCalendarDays(
      year: 2024,
      month: 5,
      workDays: days,
    );

    expect(entries, hasLength(31));

    final day5 = entries.firstWhere((entry) => entry.date.day == 5);
    expect(day5.hasEntry, true);
    expect(day5.attendanceType, AttendanceType.fullTime);

    final day20 = entries.firstWhere((entry) => entry.date.day == 20);
    expect(day20.hasEntry, true);
    expect(day20.attendanceType, AttendanceType.sick);
  });
}
