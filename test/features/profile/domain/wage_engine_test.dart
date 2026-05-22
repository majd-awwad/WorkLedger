import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/features/profile/domain/wage_engine.dart';

void main() {
  const engine = WageEngine();

  test('hourly wage overtime calculation', () {
    final input = WageCalculationInput(
      wageType: WageType.hourly,
      wageAmountMinor: 1000,
      attendanceType: AttendanceType.fullTime,
      totalMinutes: 600,
      overtimeEnabled: true,
      overtimeRatePercent: 150,
      workingDaysPerMonth: 20,
      standardHours: 8,
    );

    final result = engine.calculate(input);

    expect(result.basePayMinor, 8000);
    expect(result.overtimePayMinor, 3000);
    expect(result.totalPayMinor, 11000);
    expect(result.overtimeMinutes, 120);
    expect(result.standardMinutes, 480);
  });

  test('daily wage half day uses half pay', () {
    final input = WageCalculationInput(
      wageType: WageType.daily,
      wageAmountMinor: 10000,
      attendanceType: AttendanceType.halfDay,
      totalMinutes: 240,
      overtimeEnabled: false,
      overtimeRatePercent: 150,
      workingDaysPerMonth: 20,
      standardHours: 8,
    );

    final result = engine.calculate(input);

    expect(result.basePayMinor, 5000);
    expect(result.overtimePayMinor, 0);
  });

  test('daily wage overtime uses monthly divisor', () {
    final input = WageCalculationInput(
      wageType: WageType.daily,
      wageAmountMinor: 10000,
      attendanceType: AttendanceType.fullTime,
      totalMinutes: 540,
      overtimeEnabled: true,
      overtimeRatePercent: 150,
      workingDaysPerMonth: 20,
      standardHours: 8,
    );

    final result = engine.calculate(input);

    expect(result.overtimeMinutes, 60);
    expect(result.overtimePayMinor, 94);
  });

  test('monthly wage overtime uses monthly wage', () {
    final input = WageCalculationInput(
      wageType: WageType.monthly,
      wageAmountMinor: 300000,
      attendanceType: AttendanceType.fullTime,
      totalMinutes: 540,
      overtimeEnabled: true,
      overtimeRatePercent: 150,
      workingDaysPerMonth: 20,
      standardHours: 8,
    );

    final result = engine.calculate(input);

    expect(result.basePayMinor, 0);
    expect(result.overtimeMinutes, 60);
    expect(result.overtimePayMinor, 2813);
  });

  test('wage effective date must be after last', () {
    final lastDate = DateTime.utc(2024, 5, 16);

    expect(
      () => engine.ensureWageEffectiveDate(
        newEffectiveDate: DateTime.utc(2024, 5, 16),
        lastEffectiveDate: lastDate,
      ),
      throwsArgumentError,
    );

    engine.ensureWageEffectiveDate(
      newEffectiveDate: DateTime.utc(2024, 5, 17),
      lastEffectiveDate: lastDate,
    );
  });
}
