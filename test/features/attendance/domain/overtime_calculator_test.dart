import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/features/attendance/domain/overtime_calculator.dart';

void main() {
  const calculator = OvertimeCalculator();

  test('overnight shift totals correctly', () {
    final shifts = [
      ShiftSpan(
        start: DateTime(2024, 5, 16, 22, 0),
        end: DateTime(2024, 5, 16, 6, 0),
        breakMinutes: 30,
      ),
    ];

    final result = calculator.calculate(
      shifts: shifts,
      attendanceType: AttendanceType.fullTime,
      standardHours: 8,
      overtimeEnabled: true,
    );

    expect(result.totalMinutes, 450);
    expect(result.overtimeMinutes, 0);
  });

  test('full time overtime applies when enabled', () {
    final shifts = [
      ShiftSpan(
        start: DateTime(2024, 5, 16, 8, 0),
        end: DateTime(2024, 5, 16, 17, 0),
        breakMinutes: 0,
      ),
    ];

    final result = calculator.calculate(
      shifts: shifts,
      attendanceType: AttendanceType.fullTime,
      standardHours: 8,
      overtimeEnabled: true,
    );

    expect(result.totalMinutes, 540);
    expect(result.standardMinutes, 480);
    expect(result.overtimeMinutes, 60);
  });

  test('overtime disabled returns zero overtime', () {
    final shifts = [
      ShiftSpan(
        start: DateTime(2024, 5, 16, 8, 0),
        end: DateTime(2024, 5, 16, 17, 0),
      ),
    ];

    final result = calculator.calculate(
      shifts: shifts,
      attendanceType: AttendanceType.fullTime,
      standardHours: 8,
      overtimeEnabled: false,
    );

    expect(result.overtimeMinutes, 0);
  });

  test('freelance treats all minutes as overtime when enabled', () {
    final shifts = [
      ShiftSpan(
        start: DateTime(2024, 5, 16, 10, 0),
        end: DateTime(2024, 5, 16, 15, 0),
      ),
    ];

    final result = calculator.calculate(
      shifts: shifts,
      attendanceType: AttendanceType.freelance,
      standardHours: 8,
      overtimeEnabled: true,
    );

    expect(result.totalMinutes, 300);
    expect(result.standardMinutes, 0);
    expect(result.overtimeMinutes, 300);
  });
}
