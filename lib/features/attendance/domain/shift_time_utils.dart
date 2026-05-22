import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/utils/time_helpers.dart';

bool isOvernightShift(DateTime start, DateTime end) {
  return TimeHelpers.isOvernight(start, end);
}

DateTime adjustedShiftEnd(DateTime start, DateTime end) {
  if (isOvernightShift(start, end)) {
    return end.add(const Duration(days: 1));
  }
  return end;
}

int shiftDurationMinutes({
  required DateTime start,
  required DateTime end,
  required int breakMinutes,
}) {
  if (breakMinutes < 0) {
    throw ArgumentError.value(
      breakMinutes,
      'breakMinutes',
      'must be >= 0',
    );
  }

  final adjustedEnd = adjustedShiftEnd(start, end);
  final duration = adjustedEnd.difference(start).inMinutes;
  final minutes = duration - breakMinutes;
  if (minutes <= 0) {
    return 0;
  }
  return minutes;
}

extension ShiftOvernightX on Shift {
  bool get isOvernight => isOvernightShift(startTime, endTime);

  DateTime get adjustedEnd => adjustedShiftEnd(startTime, endTime);

  int get durationMinutes => shiftDurationMinutes(
        start: startTime,
        end: endTime,
        breakMinutes: breakMinutes,
      );
}
