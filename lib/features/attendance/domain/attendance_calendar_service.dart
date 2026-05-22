import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/attendance/data/work_day_repository.dart';

class CalendarDayEntry {
  const CalendarDayEntry({
    required this.date,
    this.workDayId,
    this.attendanceType,
    this.status,
  });

  final DateTime date;
  final int? workDayId;
  final AttendanceType? attendanceType;
  final RecordStatus? status;

  bool get hasEntry => workDayId != null;
}

typedef MonthNowProvider = DateTime Function();

class AttendanceCalendarService {
  AttendanceCalendarService({
    required WorkDayRepository repository,
  }) : _repository = repository;

  final WorkDayRepository _repository;

  Stream<List<WorkDay>> watchMonthRaw({
    required int year,
    required int month,
  }) {
    final range = _monthRangeUtc(year, month);
    return _repository.watchByDateRange(range.start, range.end);
  }

  Stream<List<CalendarDayEntry>> watchMonthDays({
    required int year,
    required int month,
  }) {
    return watchMonthRaw(year: year, month: month).map(
      (days) => buildCalendarDays(
        year: year,
        month: month,
        workDays: days,
      ),
    );
  }

  List<CalendarDayEntry> buildCalendarDays({
    required int year,
    required int month,
    required Iterable<WorkDay> workDays,
  }) {
    final byDate = <DateTime, WorkDay>{};
    for (final day in workDays) {
      final localDate = TimeHelpers.localDateFromUtc(day.date);
      final existing = byDate[localDate];
      if (existing == null) {
        byDate[localDate] = day;
      } else if (existing.status != RecordStatus.active &&
          day.status == RecordStatus.active) {
        byDate[localDate] = day;
      }
    }

    final totalDays = _daysInMonth(year, month);
    final entries = <CalendarDayEntry>[];
    for (var day = 1; day <= totalDays; day++) {
      final date = DateTime(year, month, day);
      final workDay = byDate[date];
      entries.add(
        CalendarDayEntry(
          date: date,
          workDayId: workDay?.id,
          attendanceType: workDay?.attendanceType,
          status: workDay?.status,
        ),
      );
    }

    return entries;
  }
}

class MonthRange {
  const MonthRange({required this.start, required this.end});

  final DateTime start;
  final DateTime end;
}

MonthRange _monthRangeUtc(int year, int month) {
  final start = DateTime.utc(year, month, 1);
  final endExclusive = month == 12
      ? DateTime.utc(year + 1, 1, 1)
      : DateTime.utc(year, month + 1, 1);
  final endInclusive = endExclusive.subtract(const Duration(microseconds: 1));
  return MonthRange(start: start, end: endInclusive);
}

int _daysInMonth(int year, int month) {
  final start = DateTime(year, month, 1);
  final next = month == 12 ? DateTime(year + 1, 1, 1) : DateTime(year, month + 1, 1);
  return next.difference(start).inDays;
}
