// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wage_engine.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WageCalculationInputImpl _$$WageCalculationInputImplFromJson(
        Map<String, dynamic> json) =>
    _$WageCalculationInputImpl(
      wageType: $enumDecode(_$WageTypeEnumMap, json['wageType']),
      wageAmountMinor: (json['wageAmountMinor'] as num).toInt(),
      attendanceType:
          $enumDecode(_$AttendanceTypeEnumMap, json['attendanceType']),
      totalMinutes: (json['totalMinutes'] as num).toInt(),
      overtimeEnabled: json['overtimeEnabled'] as bool,
      overtimeRatePercent: (json['overtimeRatePercent'] as num).toInt(),
      workingDaysPerMonth: (json['workingDaysPerMonth'] as num).toInt(),
      standardHours: (json['standardHours'] as num).toInt(),
    );

Map<String, dynamic> _$$WageCalculationInputImplToJson(
        _$WageCalculationInputImpl instance) =>
    <String, dynamic>{
      'wageType': _$WageTypeEnumMap[instance.wageType]!,
      'wageAmountMinor': instance.wageAmountMinor,
      'attendanceType': _$AttendanceTypeEnumMap[instance.attendanceType]!,
      'totalMinutes': instance.totalMinutes,
      'overtimeEnabled': instance.overtimeEnabled,
      'overtimeRatePercent': instance.overtimeRatePercent,
      'workingDaysPerMonth': instance.workingDaysPerMonth,
      'standardHours': instance.standardHours,
    };

const _$WageTypeEnumMap = {
  WageType.daily: 'daily',
  WageType.hourly: 'hourly',
  WageType.monthly: 'monthly',
};

const _$AttendanceTypeEnumMap = {
  AttendanceType.fullTime: 'fullTime',
  AttendanceType.halfDay: 'halfDay',
  AttendanceType.freelance: 'freelance',
  AttendanceType.field: 'field',
  AttendanceType.vacation: 'vacation',
  AttendanceType.sick: 'sick',
  AttendanceType.absent: 'absent',
};

_$WageCalculationResultImpl _$$WageCalculationResultImplFromJson(
        Map<String, dynamic> json) =>
    _$WageCalculationResultImpl(
      basePayMinor: (json['basePayMinor'] as num).toInt(),
      overtimePayMinor: (json['overtimePayMinor'] as num).toInt(),
      totalPayMinor: (json['totalPayMinor'] as num).toInt(),
      totalMinutes: (json['totalMinutes'] as num).toInt(),
      standardMinutes: (json['standardMinutes'] as num).toInt(),
      overtimeMinutes: (json['overtimeMinutes'] as num).toInt(),
    );

Map<String, dynamic> _$$WageCalculationResultImplToJson(
        _$WageCalculationResultImpl instance) =>
    <String, dynamic>{
      'basePayMinor': instance.basePayMinor,
      'overtimePayMinor': instance.overtimePayMinor,
      'totalPayMinor': instance.totalPayMinor,
      'totalMinutes': instance.totalMinutes,
      'standardMinutes': instance.standardMinutes,
      'overtimeMinutes': instance.overtimeMinutes,
    };
