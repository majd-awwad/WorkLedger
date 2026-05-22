import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:workledger/core/constants/app_enums.dart';

part 'wage_engine.freezed.dart';
part 'wage_engine.g.dart';

@freezed
class WageCalculationInput with _$WageCalculationInput {
  const factory WageCalculationInput({
    required WageType wageType,
    required int wageAmountMinor,
    required AttendanceType attendanceType,
    required int totalMinutes,
    required bool overtimeEnabled,
    required int overtimeRatePercent,
    required int workingDaysPerMonth,
    required int standardHours,
  }) = _WageCalculationInput;

  factory WageCalculationInput.fromJson(Map<String, dynamic> json) =>
      _$WageCalculationInputFromJson(json);
}

@freezed
class WageCalculationResult with _$WageCalculationResult {
  const factory WageCalculationResult({
    required int basePayMinor,
    required int overtimePayMinor,
    required int totalPayMinor,
    required int totalMinutes,
    required int standardMinutes,
    required int overtimeMinutes,
  }) = _WageCalculationResult;

  factory WageCalculationResult.fromJson(Map<String, dynamic> json) =>
      _$WageCalculationResultFromJson(json);
}

class WageEngine {
  const WageEngine();

  WageCalculationResult calculate(WageCalculationInput input) {
    _validateInput(input);

    final totalMinutes = input.totalMinutes;
    final standardMinutes = _standardMinutes(
      input.attendanceType,
      input.standardHours,
    );
    final overtimeMinutes = input.overtimeEnabled
        ? _overtimeMinutes(totalMinutes, standardMinutes)
        : 0;
    final baseMinutes = totalMinutes - overtimeMinutes;

    final basePayMinor = _basePayMinor(input, baseMinutes);
    final overtimePayMinor = _overtimePayMinor(input, overtimeMinutes);

    return WageCalculationResult(
      basePayMinor: basePayMinor,
      overtimePayMinor: overtimePayMinor,
      totalPayMinor: basePayMinor + overtimePayMinor,
      totalMinutes: totalMinutes,
      standardMinutes: standardMinutes,
      overtimeMinutes: overtimeMinutes,
    );
  }

  void ensureWageEffectiveDate({
    required DateTime newEffectiveDate,
    DateTime? lastEffectiveDate,
  }) {
    if (lastEffectiveDate == null) {
      return;
    }

    final newUtc = newEffectiveDate.toUtc();
    final lastUtc = lastEffectiveDate.toUtc();
    if (!newUtc.isAfter(lastUtc)) {
      throw ArgumentError.value(
        newEffectiveDate,
        'newEffectiveDate',
        'must be after lastEffectiveDate',
      );
    }
  }
}

void _validateInput(WageCalculationInput input) {
  if (input.wageAmountMinor < 0) {
    throw ArgumentError.value(
      input.wageAmountMinor,
      'wageAmountMinor',
      'must be >= 0',
    );
  }
  if (input.totalMinutes < 0) {
    throw ArgumentError.value(
      input.totalMinutes,
      'totalMinutes',
      'must be >= 0',
    );
  }
  if (input.overtimeRatePercent <= 0) {
    throw ArgumentError.value(
      input.overtimeRatePercent,
      'overtimeRatePercent',
      'must be > 0',
    );
  }
  if (input.standardHours <= 0) {
    throw ArgumentError.value(
      input.standardHours,
      'standardHours',
      'must be > 0',
    );
  }
  if (input.wageType != WageType.hourly && input.workingDaysPerMonth <= 0) {
    throw ArgumentError.value(
      input.workingDaysPerMonth,
      'workingDaysPerMonth',
      'must be > 0',
    );
  }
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

int _basePayMinor(WageCalculationInput input, int baseMinutes) {
  switch (input.wageType) {
    case WageType.hourly:
      return _mulDivRound([input.wageAmountMinor, baseMinutes], 60);
    case WageType.daily:
      switch (input.attendanceType) {
        case AttendanceType.fullTime:
        case AttendanceType.freelance:
        case AttendanceType.field:
          return input.wageAmountMinor;
        case AttendanceType.halfDay:
          return _divRound(input.wageAmountMinor, 2);
        case AttendanceType.vacation:
        case AttendanceType.sick:
        case AttendanceType.absent:
          return 0;
      }
    case WageType.monthly:
      return 0;
  }
}

int _overtimePayMinor(WageCalculationInput input, int overtimeMinutes) {
  if (overtimeMinutes <= 0) {
    return 0;
  }

  switch (input.wageType) {
    case WageType.hourly:
      return _mulDivRound(
        [input.wageAmountMinor, overtimeMinutes, input.overtimeRatePercent],
        60 * 100,
      );
    case WageType.daily:
      return _mulDivRound(
        [input.wageAmountMinor, overtimeMinutes, input.overtimeRatePercent],
        input.workingDaysPerMonth * input.standardHours * 60 * 100,
      );
    case WageType.monthly:
      return _mulDivRound(
        [input.wageAmountMinor, overtimeMinutes, input.overtimeRatePercent],
        input.workingDaysPerMonth * input.standardHours * 60 * 100,
      );
  }
}

int _divRound(int numerator, int divisor) {
  return _mulDivRound([numerator], divisor);
}

int _mulDivRound(List<int> factors, int divisor) {
  var numerator = BigInt.one;
  for (final factor in factors) {
    numerator *= BigInt.from(factor);
  }
  final divisorBig = BigInt.from(divisor);
  final half = divisorBig ~/ BigInt.from(2);
  return ((numerator + half) ~/ divisorBig).toInt();
}
