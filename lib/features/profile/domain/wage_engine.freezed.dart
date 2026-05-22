// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wage_engine.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WageCalculationInput _$WageCalculationInputFromJson(Map<String, dynamic> json) {
  return _WageCalculationInput.fromJson(json);
}

/// @nodoc
mixin _$WageCalculationInput {
  WageType get wageType => throw _privateConstructorUsedError;
  int get wageAmountMinor => throw _privateConstructorUsedError;
  AttendanceType get attendanceType => throw _privateConstructorUsedError;
  int get totalMinutes => throw _privateConstructorUsedError;
  bool get overtimeEnabled => throw _privateConstructorUsedError;
  int get overtimeRatePercent => throw _privateConstructorUsedError;
  int get workingDaysPerMonth => throw _privateConstructorUsedError;
  int get standardHours => throw _privateConstructorUsedError;

  /// Serializes this WageCalculationInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WageCalculationInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WageCalculationInputCopyWith<WageCalculationInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WageCalculationInputCopyWith<$Res> {
  factory $WageCalculationInputCopyWith(WageCalculationInput value,
          $Res Function(WageCalculationInput) then) =
      _$WageCalculationInputCopyWithImpl<$Res, WageCalculationInput>;
  @useResult
  $Res call(
      {WageType wageType,
      int wageAmountMinor,
      AttendanceType attendanceType,
      int totalMinutes,
      bool overtimeEnabled,
      int overtimeRatePercent,
      int workingDaysPerMonth,
      int standardHours});
}

/// @nodoc
class _$WageCalculationInputCopyWithImpl<$Res,
        $Val extends WageCalculationInput>
    implements $WageCalculationInputCopyWith<$Res> {
  _$WageCalculationInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WageCalculationInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wageType = null,
    Object? wageAmountMinor = null,
    Object? attendanceType = null,
    Object? totalMinutes = null,
    Object? overtimeEnabled = null,
    Object? overtimeRatePercent = null,
    Object? workingDaysPerMonth = null,
    Object? standardHours = null,
  }) {
    return _then(_value.copyWith(
      wageType: null == wageType
          ? _value.wageType
          : wageType // ignore: cast_nullable_to_non_nullable
              as WageType,
      wageAmountMinor: null == wageAmountMinor
          ? _value.wageAmountMinor
          : wageAmountMinor // ignore: cast_nullable_to_non_nullable
              as int,
      attendanceType: null == attendanceType
          ? _value.attendanceType
          : attendanceType // ignore: cast_nullable_to_non_nullable
              as AttendanceType,
      totalMinutes: null == totalMinutes
          ? _value.totalMinutes
          : totalMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      overtimeEnabled: null == overtimeEnabled
          ? _value.overtimeEnabled
          : overtimeEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      overtimeRatePercent: null == overtimeRatePercent
          ? _value.overtimeRatePercent
          : overtimeRatePercent // ignore: cast_nullable_to_non_nullable
              as int,
      workingDaysPerMonth: null == workingDaysPerMonth
          ? _value.workingDaysPerMonth
          : workingDaysPerMonth // ignore: cast_nullable_to_non_nullable
              as int,
      standardHours: null == standardHours
          ? _value.standardHours
          : standardHours // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WageCalculationInputImplCopyWith<$Res>
    implements $WageCalculationInputCopyWith<$Res> {
  factory _$$WageCalculationInputImplCopyWith(_$WageCalculationInputImpl value,
          $Res Function(_$WageCalculationInputImpl) then) =
      __$$WageCalculationInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {WageType wageType,
      int wageAmountMinor,
      AttendanceType attendanceType,
      int totalMinutes,
      bool overtimeEnabled,
      int overtimeRatePercent,
      int workingDaysPerMonth,
      int standardHours});
}

/// @nodoc
class __$$WageCalculationInputImplCopyWithImpl<$Res>
    extends _$WageCalculationInputCopyWithImpl<$Res, _$WageCalculationInputImpl>
    implements _$$WageCalculationInputImplCopyWith<$Res> {
  __$$WageCalculationInputImplCopyWithImpl(_$WageCalculationInputImpl _value,
      $Res Function(_$WageCalculationInputImpl) _then)
      : super(_value, _then);

  /// Create a copy of WageCalculationInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wageType = null,
    Object? wageAmountMinor = null,
    Object? attendanceType = null,
    Object? totalMinutes = null,
    Object? overtimeEnabled = null,
    Object? overtimeRatePercent = null,
    Object? workingDaysPerMonth = null,
    Object? standardHours = null,
  }) {
    return _then(_$WageCalculationInputImpl(
      wageType: null == wageType
          ? _value.wageType
          : wageType // ignore: cast_nullable_to_non_nullable
              as WageType,
      wageAmountMinor: null == wageAmountMinor
          ? _value.wageAmountMinor
          : wageAmountMinor // ignore: cast_nullable_to_non_nullable
              as int,
      attendanceType: null == attendanceType
          ? _value.attendanceType
          : attendanceType // ignore: cast_nullable_to_non_nullable
              as AttendanceType,
      totalMinutes: null == totalMinutes
          ? _value.totalMinutes
          : totalMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      overtimeEnabled: null == overtimeEnabled
          ? _value.overtimeEnabled
          : overtimeEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      overtimeRatePercent: null == overtimeRatePercent
          ? _value.overtimeRatePercent
          : overtimeRatePercent // ignore: cast_nullable_to_non_nullable
              as int,
      workingDaysPerMonth: null == workingDaysPerMonth
          ? _value.workingDaysPerMonth
          : workingDaysPerMonth // ignore: cast_nullable_to_non_nullable
              as int,
      standardHours: null == standardHours
          ? _value.standardHours
          : standardHours // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WageCalculationInputImpl implements _WageCalculationInput {
  const _$WageCalculationInputImpl(
      {required this.wageType,
      required this.wageAmountMinor,
      required this.attendanceType,
      required this.totalMinutes,
      required this.overtimeEnabled,
      required this.overtimeRatePercent,
      required this.workingDaysPerMonth,
      required this.standardHours});

  factory _$WageCalculationInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$WageCalculationInputImplFromJson(json);

  @override
  final WageType wageType;
  @override
  final int wageAmountMinor;
  @override
  final AttendanceType attendanceType;
  @override
  final int totalMinutes;
  @override
  final bool overtimeEnabled;
  @override
  final int overtimeRatePercent;
  @override
  final int workingDaysPerMonth;
  @override
  final int standardHours;

  @override
  String toString() {
    return 'WageCalculationInput(wageType: $wageType, wageAmountMinor: $wageAmountMinor, attendanceType: $attendanceType, totalMinutes: $totalMinutes, overtimeEnabled: $overtimeEnabled, overtimeRatePercent: $overtimeRatePercent, workingDaysPerMonth: $workingDaysPerMonth, standardHours: $standardHours)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WageCalculationInputImpl &&
            (identical(other.wageType, wageType) ||
                other.wageType == wageType) &&
            (identical(other.wageAmountMinor, wageAmountMinor) ||
                other.wageAmountMinor == wageAmountMinor) &&
            (identical(other.attendanceType, attendanceType) ||
                other.attendanceType == attendanceType) &&
            (identical(other.totalMinutes, totalMinutes) ||
                other.totalMinutes == totalMinutes) &&
            (identical(other.overtimeEnabled, overtimeEnabled) ||
                other.overtimeEnabled == overtimeEnabled) &&
            (identical(other.overtimeRatePercent, overtimeRatePercent) ||
                other.overtimeRatePercent == overtimeRatePercent) &&
            (identical(other.workingDaysPerMonth, workingDaysPerMonth) ||
                other.workingDaysPerMonth == workingDaysPerMonth) &&
            (identical(other.standardHours, standardHours) ||
                other.standardHours == standardHours));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      wageType,
      wageAmountMinor,
      attendanceType,
      totalMinutes,
      overtimeEnabled,
      overtimeRatePercent,
      workingDaysPerMonth,
      standardHours);

  /// Create a copy of WageCalculationInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WageCalculationInputImplCopyWith<_$WageCalculationInputImpl>
      get copyWith =>
          __$$WageCalculationInputImplCopyWithImpl<_$WageCalculationInputImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WageCalculationInputImplToJson(
      this,
    );
  }
}

abstract class _WageCalculationInput implements WageCalculationInput {
  const factory _WageCalculationInput(
      {required final WageType wageType,
      required final int wageAmountMinor,
      required final AttendanceType attendanceType,
      required final int totalMinutes,
      required final bool overtimeEnabled,
      required final int overtimeRatePercent,
      required final int workingDaysPerMonth,
      required final int standardHours}) = _$WageCalculationInputImpl;

  factory _WageCalculationInput.fromJson(Map<String, dynamic> json) =
      _$WageCalculationInputImpl.fromJson;

  @override
  WageType get wageType;
  @override
  int get wageAmountMinor;
  @override
  AttendanceType get attendanceType;
  @override
  int get totalMinutes;
  @override
  bool get overtimeEnabled;
  @override
  int get overtimeRatePercent;
  @override
  int get workingDaysPerMonth;
  @override
  int get standardHours;

  /// Create a copy of WageCalculationInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WageCalculationInputImplCopyWith<_$WageCalculationInputImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WageCalculationResult _$WageCalculationResultFromJson(
    Map<String, dynamic> json) {
  return _WageCalculationResult.fromJson(json);
}

/// @nodoc
mixin _$WageCalculationResult {
  int get basePayMinor => throw _privateConstructorUsedError;
  int get overtimePayMinor => throw _privateConstructorUsedError;
  int get totalPayMinor => throw _privateConstructorUsedError;
  int get totalMinutes => throw _privateConstructorUsedError;
  int get standardMinutes => throw _privateConstructorUsedError;
  int get overtimeMinutes => throw _privateConstructorUsedError;

  /// Serializes this WageCalculationResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WageCalculationResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WageCalculationResultCopyWith<WageCalculationResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WageCalculationResultCopyWith<$Res> {
  factory $WageCalculationResultCopyWith(WageCalculationResult value,
          $Res Function(WageCalculationResult) then) =
      _$WageCalculationResultCopyWithImpl<$Res, WageCalculationResult>;
  @useResult
  $Res call(
      {int basePayMinor,
      int overtimePayMinor,
      int totalPayMinor,
      int totalMinutes,
      int standardMinutes,
      int overtimeMinutes});
}

/// @nodoc
class _$WageCalculationResultCopyWithImpl<$Res,
        $Val extends WageCalculationResult>
    implements $WageCalculationResultCopyWith<$Res> {
  _$WageCalculationResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WageCalculationResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? basePayMinor = null,
    Object? overtimePayMinor = null,
    Object? totalPayMinor = null,
    Object? totalMinutes = null,
    Object? standardMinutes = null,
    Object? overtimeMinutes = null,
  }) {
    return _then(_value.copyWith(
      basePayMinor: null == basePayMinor
          ? _value.basePayMinor
          : basePayMinor // ignore: cast_nullable_to_non_nullable
              as int,
      overtimePayMinor: null == overtimePayMinor
          ? _value.overtimePayMinor
          : overtimePayMinor // ignore: cast_nullable_to_non_nullable
              as int,
      totalPayMinor: null == totalPayMinor
          ? _value.totalPayMinor
          : totalPayMinor // ignore: cast_nullable_to_non_nullable
              as int,
      totalMinutes: null == totalMinutes
          ? _value.totalMinutes
          : totalMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      standardMinutes: null == standardMinutes
          ? _value.standardMinutes
          : standardMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      overtimeMinutes: null == overtimeMinutes
          ? _value.overtimeMinutes
          : overtimeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WageCalculationResultImplCopyWith<$Res>
    implements $WageCalculationResultCopyWith<$Res> {
  factory _$$WageCalculationResultImplCopyWith(
          _$WageCalculationResultImpl value,
          $Res Function(_$WageCalculationResultImpl) then) =
      __$$WageCalculationResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int basePayMinor,
      int overtimePayMinor,
      int totalPayMinor,
      int totalMinutes,
      int standardMinutes,
      int overtimeMinutes});
}

/// @nodoc
class __$$WageCalculationResultImplCopyWithImpl<$Res>
    extends _$WageCalculationResultCopyWithImpl<$Res,
        _$WageCalculationResultImpl>
    implements _$$WageCalculationResultImplCopyWith<$Res> {
  __$$WageCalculationResultImplCopyWithImpl(_$WageCalculationResultImpl _value,
      $Res Function(_$WageCalculationResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of WageCalculationResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? basePayMinor = null,
    Object? overtimePayMinor = null,
    Object? totalPayMinor = null,
    Object? totalMinutes = null,
    Object? standardMinutes = null,
    Object? overtimeMinutes = null,
  }) {
    return _then(_$WageCalculationResultImpl(
      basePayMinor: null == basePayMinor
          ? _value.basePayMinor
          : basePayMinor // ignore: cast_nullable_to_non_nullable
              as int,
      overtimePayMinor: null == overtimePayMinor
          ? _value.overtimePayMinor
          : overtimePayMinor // ignore: cast_nullable_to_non_nullable
              as int,
      totalPayMinor: null == totalPayMinor
          ? _value.totalPayMinor
          : totalPayMinor // ignore: cast_nullable_to_non_nullable
              as int,
      totalMinutes: null == totalMinutes
          ? _value.totalMinutes
          : totalMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      standardMinutes: null == standardMinutes
          ? _value.standardMinutes
          : standardMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      overtimeMinutes: null == overtimeMinutes
          ? _value.overtimeMinutes
          : overtimeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WageCalculationResultImpl implements _WageCalculationResult {
  const _$WageCalculationResultImpl(
      {required this.basePayMinor,
      required this.overtimePayMinor,
      required this.totalPayMinor,
      required this.totalMinutes,
      required this.standardMinutes,
      required this.overtimeMinutes});

  factory _$WageCalculationResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$WageCalculationResultImplFromJson(json);

  @override
  final int basePayMinor;
  @override
  final int overtimePayMinor;
  @override
  final int totalPayMinor;
  @override
  final int totalMinutes;
  @override
  final int standardMinutes;
  @override
  final int overtimeMinutes;

  @override
  String toString() {
    return 'WageCalculationResult(basePayMinor: $basePayMinor, overtimePayMinor: $overtimePayMinor, totalPayMinor: $totalPayMinor, totalMinutes: $totalMinutes, standardMinutes: $standardMinutes, overtimeMinutes: $overtimeMinutes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WageCalculationResultImpl &&
            (identical(other.basePayMinor, basePayMinor) ||
                other.basePayMinor == basePayMinor) &&
            (identical(other.overtimePayMinor, overtimePayMinor) ||
                other.overtimePayMinor == overtimePayMinor) &&
            (identical(other.totalPayMinor, totalPayMinor) ||
                other.totalPayMinor == totalPayMinor) &&
            (identical(other.totalMinutes, totalMinutes) ||
                other.totalMinutes == totalMinutes) &&
            (identical(other.standardMinutes, standardMinutes) ||
                other.standardMinutes == standardMinutes) &&
            (identical(other.overtimeMinutes, overtimeMinutes) ||
                other.overtimeMinutes == overtimeMinutes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, basePayMinor, overtimePayMinor,
      totalPayMinor, totalMinutes, standardMinutes, overtimeMinutes);

  /// Create a copy of WageCalculationResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WageCalculationResultImplCopyWith<_$WageCalculationResultImpl>
      get copyWith => __$$WageCalculationResultImplCopyWithImpl<
          _$WageCalculationResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WageCalculationResultImplToJson(
      this,
    );
  }
}

abstract class _WageCalculationResult implements WageCalculationResult {
  const factory _WageCalculationResult(
      {required final int basePayMinor,
      required final int overtimePayMinor,
      required final int totalPayMinor,
      required final int totalMinutes,
      required final int standardMinutes,
      required final int overtimeMinutes}) = _$WageCalculationResultImpl;

  factory _WageCalculationResult.fromJson(Map<String, dynamic> json) =
      _$WageCalculationResultImpl.fromJson;

  @override
  int get basePayMinor;
  @override
  int get overtimePayMinor;
  @override
  int get totalPayMinor;
  @override
  int get totalMinutes;
  @override
  int get standardMinutes;
  @override
  int get overtimeMinutes;

  /// Create a copy of WageCalculationResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WageCalculationResultImplCopyWith<_$WageCalculationResultImpl>
      get copyWith => throw _privateConstructorUsedError;
}
