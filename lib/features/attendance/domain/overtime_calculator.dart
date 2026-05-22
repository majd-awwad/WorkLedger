import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/features/attendance/domain/shift_time_utils.dart';

class ShiftSpan {
  const ShiftSpan({
    required this.start,
    required this.end,
    this.breakMinutes = 0,
  });

  final DateTime start;
  final DateTime end;
  final int breakMinutes;
}

class OvertimeResult {
  const OvertimeResult({
    required this.totalMinutes,
    required this.standardMinutes,
    required this.overtimeMinutes,
  });

  final int totalMinutes;
  final int standardMinutes;
  final int overtimeMinutes;
}

class OvertimeCalculator {
  const OvertimeCalculator();

  OvertimeResult calculate({
    required List<ShiftSpan> shifts,
    required AttendanceType attendanceType,
    required int standardHours,
    required bool overtimeEnabled,
  }) {
    if (standardHours <= 0) {
      throw ArgumentError.value(
        standardHours,
        'standardHours',
        'must be > 0',
      );
    }

    final totalMinutes = _totalMinutes(shifts);
    final standardMinutes = _standardMinutes(attendanceType, standardHours);
    final overtimeMinutes = overtimeEnabled
        ? _overtimeMinutes(totalMinutes, standardMinutes)
        : 0;

    return OvertimeResult(
      totalMinutes: totalMinutes,
      standardMinutes: standardMinutes,
      overtimeMinutes: overtimeMinutes,
    );
  }
}

int _totalMinutes(List<ShiftSpan> shifts) {
  var total = 0;
  for (final shift in shifts) {
    total += _shiftMinutes(shift);
  }
  return total;
}

int _shiftMinutes(ShiftSpan shift) {
  return shiftDurationMinutes(
    start: shift.start,
    end: shift.end,
    breakMinutes: shift.breakMinutes,
  );
}

int _standardMinutes(AttendanceType type, int standardHours) {
  final standardMinutes = standardHours * 60;
  switch (type) {
    case AttendanceType.fullTime:
      return standardMinutes;
    case AttendanceType.halfDay:
      return standardMinutes ~/ 2;
    case AttendanceType.freelance:
    case AttendanceType.field:
      return 0;
    case AttendanceType.vacation:
    case AttendanceType.sick:
    case AttendanceType.absent:
      return 0;
  }
}

int _overtimeMinutes(int totalMinutes, int standardMinutes) {
  if (totalMinutes <= standardMinutes) {
    return 0;
  }
  return totalMinutes - standardMinutes;
}
