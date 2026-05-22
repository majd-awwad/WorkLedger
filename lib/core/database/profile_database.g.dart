// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_database.dart';

// ignore_for_file: type=lint
class $WageHistoryTable extends WageHistory
    with TableInfo<$WageHistoryTable, WageHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WageHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  @override
  late final GeneratedColumnWithTypeConverter<WageType, String> wageType =
      GeneratedColumn<String>('wage_type', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<WageType>($WageHistoryTable.$converterwageType);
  static const VerificationMeta _wageAmountMinorMeta =
      const VerificationMeta('wageAmountMinor');
  @override
  late final GeneratedColumn<int> wageAmountMinor = GeneratedColumn<int>(
      'wage_amount_minor', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _effectiveDateMeta =
      const VerificationMeta('effectiveDate');
  @override
  late final GeneratedColumn<DateTime> effectiveDate =
      GeneratedColumn<DateTime>('effective_date', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<RecordStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecordStatus>($WageHistoryTable.$converterstatus);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        wageType,
        wageAmountMinor,
        currency,
        effectiveDate,
        endDate,
        status,
        createdAt,
        deletedAt,
        archivedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wage_history';
  @override
  VerificationContext validateIntegrity(Insertable<WageHistoryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('wage_amount_minor')) {
      context.handle(
          _wageAmountMinorMeta,
          wageAmountMinor.isAcceptableOrUnknown(
              data['wage_amount_minor']!, _wageAmountMinorMeta));
    } else if (isInserting) {
      context.missing(_wageAmountMinorMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('effective_date')) {
      context.handle(
          _effectiveDateMeta,
          effectiveDate.isAcceptableOrUnknown(
              data['effective_date']!, _effectiveDateMeta));
    } else if (isInserting) {
      context.missing(_effectiveDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WageHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WageHistoryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      wageType: $WageHistoryTable.$converterwageType.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wage_type'])!),
      wageAmountMinor: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}wage_amount_minor'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      effectiveDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}effective_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date']),
      status: $WageHistoryTable.$converterstatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $WageHistoryTable createAlias(String alias) {
    return $WageHistoryTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<WageType, String, String> $converterwageType =
      const EnumNameConverter<WageType>(WageType.values);
  static JsonTypeConverter2<RecordStatus, String, String> $converterstatus =
      const EnumNameConverter<RecordStatus>(RecordStatus.values);
}

class WageHistoryData extends DataClass implements Insertable<WageHistoryData> {
  final int id;
  final WageType wageType;
  final int wageAmountMinor;
  final String currency;
  final DateTime effectiveDate;
  final DateTime? endDate;
  final RecordStatus status;
  final DateTime createdAt;
  final DateTime? deletedAt;
  final DateTime? archivedAt;
  const WageHistoryData(
      {required this.id,
      required this.wageType,
      required this.wageAmountMinor,
      required this.currency,
      required this.effectiveDate,
      this.endDate,
      required this.status,
      required this.createdAt,
      this.deletedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['wage_type'] = Variable<String>(
          $WageHistoryTable.$converterwageType.toSql(wageType));
    }
    map['wage_amount_minor'] = Variable<int>(wageAmountMinor);
    map['currency'] = Variable<String>(currency);
    map['effective_date'] = Variable<DateTime>(effectiveDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    {
      map['status'] =
          Variable<String>($WageHistoryTable.$converterstatus.toSql(status));
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  WageHistoryCompanion toCompanion(bool nullToAbsent) {
    return WageHistoryCompanion(
      id: Value(id),
      wageType: Value(wageType),
      wageAmountMinor: Value(wageAmountMinor),
      currency: Value(currency),
      effectiveDate: Value(effectiveDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      status: Value(status),
      createdAt: Value(createdAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory WageHistoryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WageHistoryData(
      id: serializer.fromJson<int>(json['id']),
      wageType: $WageHistoryTable.$converterwageType
          .fromJson(serializer.fromJson<String>(json['wageType'])),
      wageAmountMinor: serializer.fromJson<int>(json['wageAmountMinor']),
      currency: serializer.fromJson<String>(json['currency']),
      effectiveDate: serializer.fromJson<DateTime>(json['effectiveDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      status: $WageHistoryTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'wageType': serializer.toJson<String>(
          $WageHistoryTable.$converterwageType.toJson(wageType)),
      'wageAmountMinor': serializer.toJson<int>(wageAmountMinor),
      'currency': serializer.toJson<String>(currency),
      'effectiveDate': serializer.toJson<DateTime>(effectiveDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'status': serializer
          .toJson<String>($WageHistoryTable.$converterstatus.toJson(status)),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  WageHistoryData copyWith(
          {int? id,
          WageType? wageType,
          int? wageAmountMinor,
          String? currency,
          DateTime? effectiveDate,
          Value<DateTime?> endDate = const Value.absent(),
          RecordStatus? status,
          DateTime? createdAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent()}) =>
      WageHistoryData(
        id: id ?? this.id,
        wageType: wageType ?? this.wageType,
        wageAmountMinor: wageAmountMinor ?? this.wageAmountMinor,
        currency: currency ?? this.currency,
        effectiveDate: effectiveDate ?? this.effectiveDate,
        endDate: endDate.present ? endDate.value : this.endDate,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  WageHistoryData copyWithCompanion(WageHistoryCompanion data) {
    return WageHistoryData(
      id: data.id.present ? data.id.value : this.id,
      wageType: data.wageType.present ? data.wageType.value : this.wageType,
      wageAmountMinor: data.wageAmountMinor.present
          ? data.wageAmountMinor.value
          : this.wageAmountMinor,
      currency: data.currency.present ? data.currency.value : this.currency,
      effectiveDate: data.effectiveDate.present
          ? data.effectiveDate.value
          : this.effectiveDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WageHistoryData(')
          ..write('id: $id, ')
          ..write('wageType: $wageType, ')
          ..write('wageAmountMinor: $wageAmountMinor, ')
          ..write('currency: $currency, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, wageType, wageAmountMinor, currency,
      effectiveDate, endDate, status, createdAt, deletedAt, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WageHistoryData &&
          other.id == this.id &&
          other.wageType == this.wageType &&
          other.wageAmountMinor == this.wageAmountMinor &&
          other.currency == this.currency &&
          other.effectiveDate == this.effectiveDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.deletedAt == this.deletedAt &&
          other.archivedAt == this.archivedAt);
}

class WageHistoryCompanion extends UpdateCompanion<WageHistoryData> {
  final Value<int> id;
  final Value<WageType> wageType;
  final Value<int> wageAmountMinor;
  final Value<String> currency;
  final Value<DateTime> effectiveDate;
  final Value<DateTime?> endDate;
  final Value<RecordStatus> status;
  final Value<DateTime> createdAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime?> archivedAt;
  const WageHistoryCompanion({
    this.id = const Value.absent(),
    this.wageType = const Value.absent(),
    this.wageAmountMinor = const Value.absent(),
    this.currency = const Value.absent(),
    this.effectiveDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  WageHistoryCompanion.insert({
    this.id = const Value.absent(),
    required WageType wageType,
    required int wageAmountMinor,
    required String currency,
    required DateTime effectiveDate,
    this.endDate = const Value.absent(),
    required RecordStatus status,
    required DateTime createdAt,
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  })  : wageType = Value(wageType),
        wageAmountMinor = Value(wageAmountMinor),
        currency = Value(currency),
        effectiveDate = Value(effectiveDate),
        status = Value(status),
        createdAt = Value(createdAt);
  static Insertable<WageHistoryData> custom({
    Expression<int>? id,
    Expression<String>? wageType,
    Expression<int>? wageAmountMinor,
    Expression<String>? currency,
    Expression<DateTime>? effectiveDate,
    Expression<DateTime>? endDate,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (wageType != null) 'wage_type': wageType,
      if (wageAmountMinor != null) 'wage_amount_minor': wageAmountMinor,
      if (currency != null) 'currency': currency,
      if (effectiveDate != null) 'effective_date': effectiveDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  WageHistoryCompanion copyWith(
      {Value<int>? id,
      Value<WageType>? wageType,
      Value<int>? wageAmountMinor,
      Value<String>? currency,
      Value<DateTime>? effectiveDate,
      Value<DateTime?>? endDate,
      Value<RecordStatus>? status,
      Value<DateTime>? createdAt,
      Value<DateTime?>? deletedAt,
      Value<DateTime?>? archivedAt}) {
    return WageHistoryCompanion(
      id: id ?? this.id,
      wageType: wageType ?? this.wageType,
      wageAmountMinor: wageAmountMinor ?? this.wageAmountMinor,
      currency: currency ?? this.currency,
      effectiveDate: effectiveDate ?? this.effectiveDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      deletedAt: deletedAt ?? this.deletedAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (wageType.present) {
      map['wage_type'] = Variable<String>(
          $WageHistoryTable.$converterwageType.toSql(wageType.value));
    }
    if (wageAmountMinor.present) {
      map['wage_amount_minor'] = Variable<int>(wageAmountMinor.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (effectiveDate.present) {
      map['effective_date'] = Variable<DateTime>(effectiveDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
          $WageHistoryTable.$converterstatus.toSql(status.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WageHistoryCompanion(')
          ..write('id: $id, ')
          ..write('wageType: $wageType, ')
          ..write('wageAmountMinor: $wageAmountMinor, ')
          ..write('currency: $currency, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $WorkDaysTable extends WorkDays with TableInfo<$WorkDaysTable, WorkDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<AttendanceType, String>
      attendanceType = GeneratedColumn<String>(
              'attendance_type', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<AttendanceType>(
              $WorkDaysTable.$converterattendanceType);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<RecordStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecordStatus>($WorkDaysTable.$converterstatus);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        date,
        attendanceType,
        notes,
        status,
        createdAt,
        updatedAt,
        deletedAt,
        archivedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'work_days';
  @override
  VerificationContext validateIntegrity(Insertable<WorkDay> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkDay(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      attendanceType: $WorkDaysTable.$converterattendanceType.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}attendance_type'])!),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      status: $WorkDaysTable.$converterstatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $WorkDaysTable createAlias(String alias) {
    return $WorkDaysTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AttendanceType, String, String>
      $converterattendanceType =
      const EnumNameConverter<AttendanceType>(AttendanceType.values);
  static JsonTypeConverter2<RecordStatus, String, String> $converterstatus =
      const EnumNameConverter<RecordStatus>(RecordStatus.values);
}

class WorkDay extends DataClass implements Insertable<WorkDay> {
  final int id;
  final DateTime date;
  final AttendanceType attendanceType;
  final String? notes;
  final RecordStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final DateTime? archivedAt;
  const WorkDay(
      {required this.id,
      required this.date,
      required this.attendanceType,
      this.notes,
      required this.status,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    {
      map['attendance_type'] = Variable<String>(
          $WorkDaysTable.$converterattendanceType.toSql(attendanceType));
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    {
      map['status'] =
          Variable<String>($WorkDaysTable.$converterstatus.toSql(status));
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  WorkDaysCompanion toCompanion(bool nullToAbsent) {
    return WorkDaysCompanion(
      id: Value(id),
      date: Value(date),
      attendanceType: Value(attendanceType),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory WorkDay.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkDay(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      attendanceType: $WorkDaysTable.$converterattendanceType
          .fromJson(serializer.fromJson<String>(json['attendanceType'])),
      notes: serializer.fromJson<String?>(json['notes']),
      status: $WorkDaysTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'attendanceType': serializer.toJson<String>(
          $WorkDaysTable.$converterattendanceType.toJson(attendanceType)),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer
          .toJson<String>($WorkDaysTable.$converterstatus.toJson(status)),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  WorkDay copyWith(
          {int? id,
          DateTime? date,
          AttendanceType? attendanceType,
          Value<String?> notes = const Value.absent(),
          RecordStatus? status,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent()}) =>
      WorkDay(
        id: id ?? this.id,
        date: date ?? this.date,
        attendanceType: attendanceType ?? this.attendanceType,
        notes: notes.present ? notes.value : this.notes,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  WorkDay copyWithCompanion(WorkDaysCompanion data) {
    return WorkDay(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      attendanceType: data.attendanceType.present
          ? data.attendanceType.value
          : this.attendanceType,
      notes: data.notes.present ? data.notes.value : this.notes,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkDay(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('attendanceType: $attendanceType, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, attendanceType, notes, status,
      createdAt, updatedAt, deletedAt, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkDay &&
          other.id == this.id &&
          other.date == this.date &&
          other.attendanceType == this.attendanceType &&
          other.notes == this.notes &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.archivedAt == this.archivedAt);
}

class WorkDaysCompanion extends UpdateCompanion<WorkDay> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<AttendanceType> attendanceType;
  final Value<String?> notes;
  final Value<RecordStatus> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime?> archivedAt;
  const WorkDaysCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.attendanceType = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  WorkDaysCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required AttendanceType attendanceType,
    this.notes = const Value.absent(),
    required RecordStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  })  : date = Value(date),
        attendanceType = Value(attendanceType),
        status = Value(status),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WorkDay> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? attendanceType,
    Expression<String>? notes,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (attendanceType != null) 'attendance_type': attendanceType,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  WorkDaysCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? date,
      Value<AttendanceType>? attendanceType,
      Value<String?>? notes,
      Value<RecordStatus>? status,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<DateTime?>? archivedAt}) {
    return WorkDaysCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      attendanceType: attendanceType ?? this.attendanceType,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (attendanceType.present) {
      map['attendance_type'] = Variable<String>(
          $WorkDaysTable.$converterattendanceType.toSql(attendanceType.value));
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] =
          Variable<String>($WorkDaysTable.$converterstatus.toSql(status.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkDaysCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('attendanceType: $attendanceType, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $ShiftsTable extends Shifts with TableInfo<$ShiftsTable, Shift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _workDayIdMeta =
      const VerificationMeta('workDayId');
  @override
  late final GeneratedColumn<int> workDayId = GeneratedColumn<int>(
      'work_day_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES work_days (id)'));
  static const VerificationMeta _startTimeMeta =
      const VerificationMeta('startTime');
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
      'start_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endTimeMeta =
      const VerificationMeta('endTime');
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
      'end_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _breakMinutesMeta =
      const VerificationMeta('breakMinutes');
  @override
  late final GeneratedColumn<int> breakMinutes = GeneratedColumn<int>(
      'break_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  late final GeneratedColumnWithTypeConverter<RecordStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecordStatus>($ShiftsTable.$converterstatus);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        workDayId,
        startTime,
        endTime,
        breakMinutes,
        status,
        createdAt,
        deletedAt,
        archivedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shifts';
  @override
  VerificationContext validateIntegrity(Insertable<Shift> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('work_day_id')) {
      context.handle(
          _workDayIdMeta,
          workDayId.isAcceptableOrUnknown(
              data['work_day_id']!, _workDayIdMeta));
    } else if (isInserting) {
      context.missing(_workDayIdMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(_startTimeMeta,
          startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta));
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(_endTimeMeta,
          endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta));
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('break_minutes')) {
      context.handle(
          _breakMinutesMeta,
          breakMinutes.isAcceptableOrUnknown(
              data['break_minutes']!, _breakMinutesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Shift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Shift(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      workDayId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}work_day_id'])!,
      startTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_time'])!,
      endTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_time'])!,
      breakMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}break_minutes'])!,
      status: $ShiftsTable.$converterstatus.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $ShiftsTable createAlias(String alias) {
    return $ShiftsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RecordStatus, String, String> $converterstatus =
      const EnumNameConverter<RecordStatus>(RecordStatus.values);
}

class Shift extends DataClass implements Insertable<Shift> {
  final int id;
  final int workDayId;
  final DateTime startTime;
  final DateTime endTime;
  final int breakMinutes;
  final RecordStatus status;
  final DateTime createdAt;
  final DateTime? deletedAt;
  final DateTime? archivedAt;
  const Shift(
      {required this.id,
      required this.workDayId,
      required this.startTime,
      required this.endTime,
      required this.breakMinutes,
      required this.status,
      required this.createdAt,
      this.deletedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['work_day_id'] = Variable<int>(workDayId);
    map['start_time'] = Variable<DateTime>(startTime);
    map['end_time'] = Variable<DateTime>(endTime);
    map['break_minutes'] = Variable<int>(breakMinutes);
    {
      map['status'] =
          Variable<String>($ShiftsTable.$converterstatus.toSql(status));
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  ShiftsCompanion toCompanion(bool nullToAbsent) {
    return ShiftsCompanion(
      id: Value(id),
      workDayId: Value(workDayId),
      startTime: Value(startTime),
      endTime: Value(endTime),
      breakMinutes: Value(breakMinutes),
      status: Value(status),
      createdAt: Value(createdAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory Shift.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Shift(
      id: serializer.fromJson<int>(json['id']),
      workDayId: serializer.fromJson<int>(json['workDayId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime>(json['endTime']),
      breakMinutes: serializer.fromJson<int>(json['breakMinutes']),
      status: $ShiftsTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'workDayId': serializer.toJson<int>(workDayId),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime>(endTime),
      'breakMinutes': serializer.toJson<int>(breakMinutes),
      'status': serializer
          .toJson<String>($ShiftsTable.$converterstatus.toJson(status)),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  Shift copyWith(
          {int? id,
          int? workDayId,
          DateTime? startTime,
          DateTime? endTime,
          int? breakMinutes,
          RecordStatus? status,
          DateTime? createdAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent()}) =>
      Shift(
        id: id ?? this.id,
        workDayId: workDayId ?? this.workDayId,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
        breakMinutes: breakMinutes ?? this.breakMinutes,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  Shift copyWithCompanion(ShiftsCompanion data) {
    return Shift(
      id: data.id.present ? data.id.value : this.id,
      workDayId: data.workDayId.present ? data.workDayId.value : this.workDayId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      breakMinutes: data.breakMinutes.present
          ? data.breakMinutes.value
          : this.breakMinutes,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Shift(')
          ..write('id: $id, ')
          ..write('workDayId: $workDayId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('breakMinutes: $breakMinutes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workDayId, startTime, endTime,
      breakMinutes, status, createdAt, deletedAt, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Shift &&
          other.id == this.id &&
          other.workDayId == this.workDayId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.breakMinutes == this.breakMinutes &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.deletedAt == this.deletedAt &&
          other.archivedAt == this.archivedAt);
}

class ShiftsCompanion extends UpdateCompanion<Shift> {
  final Value<int> id;
  final Value<int> workDayId;
  final Value<DateTime> startTime;
  final Value<DateTime> endTime;
  final Value<int> breakMinutes;
  final Value<RecordStatus> status;
  final Value<DateTime> createdAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime?> archivedAt;
  const ShiftsCompanion({
    this.id = const Value.absent(),
    this.workDayId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.breakMinutes = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  ShiftsCompanion.insert({
    this.id = const Value.absent(),
    required int workDayId,
    required DateTime startTime,
    required DateTime endTime,
    this.breakMinutes = const Value.absent(),
    required RecordStatus status,
    required DateTime createdAt,
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  })  : workDayId = Value(workDayId),
        startTime = Value(startTime),
        endTime = Value(endTime),
        status = Value(status),
        createdAt = Value(createdAt);
  static Insertable<Shift> custom({
    Expression<int>? id,
    Expression<int>? workDayId,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<int>? breakMinutes,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workDayId != null) 'work_day_id': workDayId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (breakMinutes != null) 'break_minutes': breakMinutes,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  ShiftsCompanion copyWith(
      {Value<int>? id,
      Value<int>? workDayId,
      Value<DateTime>? startTime,
      Value<DateTime>? endTime,
      Value<int>? breakMinutes,
      Value<RecordStatus>? status,
      Value<DateTime>? createdAt,
      Value<DateTime?>? deletedAt,
      Value<DateTime?>? archivedAt}) {
    return ShiftsCompanion(
      id: id ?? this.id,
      workDayId: workDayId ?? this.workDayId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      deletedAt: deletedAt ?? this.deletedAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (workDayId.present) {
      map['work_day_id'] = Variable<int>(workDayId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (breakMinutes.present) {
      map['break_minutes'] = Variable<int>(breakMinutes.value);
    }
    if (status.present) {
      map['status'] =
          Variable<String>($ShiftsTable.$converterstatus.toSql(status.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftsCompanion(')
          ..write('id: $id, ')
          ..write('workDayId: $workDayId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('breakMinutes: $breakMinutes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _workDayIdMeta =
      const VerificationMeta('workDayId');
  @override
  late final GeneratedColumn<int> workDayId = GeneratedColumn<int>(
      'work_day_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES work_days (id)'));
  @override
  late final GeneratedColumnWithTypeConverter<TransactionType, String> type =
      GeneratedColumn<String>('type', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<TransactionType>($TransactionsTable.$convertertype);
  static const VerificationMeta _amountMinorMeta =
      const VerificationMeta('amountMinor');
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
      'amount_minor', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<RecordStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecordStatus>($TransactionsTable.$converterstatus);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        workDayId,
        type,
        amountMinor,
        currency,
        date,
        notes,
        status,
        createdAt,
        updatedAt,
        deletedAt,
        archivedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(Insertable<Transaction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('work_day_id')) {
      context.handle(
          _workDayIdMeta,
          workDayId.isAcceptableOrUnknown(
              data['work_day_id']!, _workDayIdMeta));
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
          _amountMinorMeta,
          amountMinor.isAcceptableOrUnknown(
              data['amount_minor']!, _amountMinorMeta));
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      workDayId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}work_day_id']),
      type: $TransactionsTable.$convertertype.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!),
      amountMinor: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_minor'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      status: $TransactionsTable.$converterstatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TransactionType, String, String> $convertertype =
      const EnumNameConverter<TransactionType>(TransactionType.values);
  static JsonTypeConverter2<RecordStatus, String, String> $converterstatus =
      const EnumNameConverter<RecordStatus>(RecordStatus.values);
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int id;
  final int? workDayId;
  final TransactionType type;
  final int amountMinor;
  final String currency;
  final DateTime date;
  final String? notes;
  final RecordStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final DateTime? archivedAt;
  const Transaction(
      {required this.id,
      this.workDayId,
      required this.type,
      required this.amountMinor,
      required this.currency,
      required this.date,
      this.notes,
      required this.status,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || workDayId != null) {
      map['work_day_id'] = Variable<int>(workDayId);
    }
    {
      map['type'] =
          Variable<String>($TransactionsTable.$convertertype.toSql(type));
    }
    map['amount_minor'] = Variable<int>(amountMinor);
    map['currency'] = Variable<String>(currency);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    {
      map['status'] =
          Variable<String>($TransactionsTable.$converterstatus.toSql(status));
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      workDayId: workDayId == null && nullToAbsent
          ? const Value.absent()
          : Value(workDayId),
      type: Value(type),
      amountMinor: Value(amountMinor),
      currency: Value(currency),
      date: Value(date),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory Transaction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int>(json['id']),
      workDayId: serializer.fromJson<int?>(json['workDayId']),
      type: $TransactionsTable.$convertertype
          .fromJson(serializer.fromJson<String>(json['type'])),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      currency: serializer.fromJson<String>(json['currency']),
      date: serializer.fromJson<DateTime>(json['date']),
      notes: serializer.fromJson<String?>(json['notes']),
      status: $TransactionsTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'workDayId': serializer.toJson<int?>(workDayId),
      'type': serializer
          .toJson<String>($TransactionsTable.$convertertype.toJson(type)),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'currency': serializer.toJson<String>(currency),
      'date': serializer.toJson<DateTime>(date),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer
          .toJson<String>($TransactionsTable.$converterstatus.toJson(status)),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  Transaction copyWith(
          {int? id,
          Value<int?> workDayId = const Value.absent(),
          TransactionType? type,
          int? amountMinor,
          String? currency,
          DateTime? date,
          Value<String?> notes = const Value.absent(),
          RecordStatus? status,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent()}) =>
      Transaction(
        id: id ?? this.id,
        workDayId: workDayId.present ? workDayId.value : this.workDayId,
        type: type ?? this.type,
        amountMinor: amountMinor ?? this.amountMinor,
        currency: currency ?? this.currency,
        date: date ?? this.date,
        notes: notes.present ? notes.value : this.notes,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      workDayId: data.workDayId.present ? data.workDayId.value : this.workDayId,
      type: data.type.present ? data.type.value : this.type,
      amountMinor:
          data.amountMinor.present ? data.amountMinor.value : this.amountMinor,
      currency: data.currency.present ? data.currency.value : this.currency,
      date: data.date.present ? data.date.value : this.date,
      notes: data.notes.present ? data.notes.value : this.notes,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('workDayId: $workDayId, ')
          ..write('type: $type, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currency: $currency, ')
          ..write('date: $date, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workDayId, type, amountMinor, currency,
      date, notes, status, createdAt, updatedAt, deletedAt, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.workDayId == this.workDayId &&
          other.type == this.type &&
          other.amountMinor == this.amountMinor &&
          other.currency == this.currency &&
          other.date == this.date &&
          other.notes == this.notes &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.archivedAt == this.archivedAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int> id;
  final Value<int?> workDayId;
  final Value<TransactionType> type;
  final Value<int> amountMinor;
  final Value<String> currency;
  final Value<DateTime> date;
  final Value<String?> notes;
  final Value<RecordStatus> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime?> archivedAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.workDayId = const Value.absent(),
    this.type = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.currency = const Value.absent(),
    this.date = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    this.workDayId = const Value.absent(),
    required TransactionType type,
    required int amountMinor,
    required String currency,
    required DateTime date,
    this.notes = const Value.absent(),
    required RecordStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  })  : type = Value(type),
        amountMinor = Value(amountMinor),
        currency = Value(currency),
        date = Value(date),
        status = Value(status),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<int>? workDayId,
    Expression<String>? type,
    Expression<int>? amountMinor,
    Expression<String>? currency,
    Expression<DateTime>? date,
    Expression<String>? notes,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workDayId != null) 'work_day_id': workDayId,
      if (type != null) 'type': type,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (currency != null) 'currency': currency,
      if (date != null) 'date': date,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  TransactionsCompanion copyWith(
      {Value<int>? id,
      Value<int?>? workDayId,
      Value<TransactionType>? type,
      Value<int>? amountMinor,
      Value<String>? currency,
      Value<DateTime>? date,
      Value<String?>? notes,
      Value<RecordStatus>? status,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<DateTime?>? archivedAt}) {
    return TransactionsCompanion(
      id: id ?? this.id,
      workDayId: workDayId ?? this.workDayId,
      type: type ?? this.type,
      amountMinor: amountMinor ?? this.amountMinor,
      currency: currency ?? this.currency,
      date: date ?? this.date,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (workDayId.present) {
      map['work_day_id'] = Variable<int>(workDayId.value);
    }
    if (type.present) {
      map['type'] =
          Variable<String>($TransactionsTable.$convertertype.toSql(type.value));
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
          $TransactionsTable.$converterstatus.toSql(status.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('workDayId: $workDayId, ')
          ..write('type: $type, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currency: $currency, ')
          ..write('date: $date, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $AttachmentsTable extends Attachments
    with TableInfo<$AttachmentsTable, Attachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  @override
  late final GeneratedColumnWithTypeConverter<AttachmentParentType, String>
      parentType = GeneratedColumn<String>('parent_type', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<AttachmentParentType>(
              $AttachmentsTable.$converterparentType);
  static const VerificationMeta _parentIdMeta =
      const VerificationMeta('parentId');
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
      'parent_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _filePathMeta =
      const VerificationMeta('filePath');
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
      'file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<AttachmentFileType, String>
      fileType = GeneratedColumn<String>('file_type', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<AttachmentFileType>(
              $AttachmentsTable.$converterfileType);
  static const VerificationMeta _originalNameMeta =
      const VerificationMeta('originalName');
  @override
  late final GeneratedColumn<String> originalName = GeneratedColumn<String>(
      'original_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sizeBytesMeta =
      const VerificationMeta('sizeBytes');
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
      'size_bytes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _compressedMeta =
      const VerificationMeta('compressed');
  @override
  late final GeneratedColumn<bool> compressed = GeneratedColumn<bool>(
      'compressed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("compressed" IN (0, 1))'));
  @override
  late final GeneratedColumnWithTypeConverter<RecordStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecordStatus>($AttachmentsTable.$converterstatus);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        parentType,
        parentId,
        filePath,
        fileType,
        originalName,
        sizeBytes,
        compressed,
        status,
        createdAt,
        deletedAt,
        archivedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(Insertable<Attachment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('parent_id')) {
      context.handle(_parentIdMeta,
          parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta));
    } else if (isInserting) {
      context.missing(_parentIdMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(_filePathMeta,
          filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta));
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('original_name')) {
      context.handle(
          _originalNameMeta,
          originalName.isAcceptableOrUnknown(
              data['original_name']!, _originalNameMeta));
    } else if (isInserting) {
      context.missing(_originalNameMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(_sizeBytesMeta,
          sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta));
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('compressed')) {
      context.handle(
          _compressedMeta,
          compressed.isAcceptableOrUnknown(
              data['compressed']!, _compressedMeta));
    } else if (isInserting) {
      context.missing(_compressedMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Attachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Attachment(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      parentType: $AttachmentsTable.$converterparentType.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}parent_type'])!),
      parentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}parent_id'])!,
      filePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_path'])!,
      fileType: $AttachmentsTable.$converterfileType.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_type'])!),
      originalName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}original_name'])!,
      sizeBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}size_bytes'])!,
      compressed: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}compressed'])!,
      status: $AttachmentsTable.$converterstatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $AttachmentsTable createAlias(String alias) {
    return $AttachmentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AttachmentParentType, String, String>
      $converterparentType = const EnumNameConverter<AttachmentParentType>(
          AttachmentParentType.values);
  static JsonTypeConverter2<AttachmentFileType, String, String>
      $converterfileType =
      const EnumNameConverter<AttachmentFileType>(AttachmentFileType.values);
  static JsonTypeConverter2<RecordStatus, String, String> $converterstatus =
      const EnumNameConverter<RecordStatus>(RecordStatus.values);
}

class Attachment extends DataClass implements Insertable<Attachment> {
  final int id;
  final AttachmentParentType parentType;
  final int parentId;
  final String filePath;
  final AttachmentFileType fileType;
  final String originalName;
  final int sizeBytes;
  final bool compressed;
  final RecordStatus status;
  final DateTime createdAt;
  final DateTime? deletedAt;
  final DateTime? archivedAt;
  const Attachment(
      {required this.id,
      required this.parentType,
      required this.parentId,
      required this.filePath,
      required this.fileType,
      required this.originalName,
      required this.sizeBytes,
      required this.compressed,
      required this.status,
      required this.createdAt,
      this.deletedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['parent_type'] = Variable<String>(
          $AttachmentsTable.$converterparentType.toSql(parentType));
    }
    map['parent_id'] = Variable<int>(parentId);
    map['file_path'] = Variable<String>(filePath);
    {
      map['file_type'] = Variable<String>(
          $AttachmentsTable.$converterfileType.toSql(fileType));
    }
    map['original_name'] = Variable<String>(originalName);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['compressed'] = Variable<bool>(compressed);
    {
      map['status'] =
          Variable<String>($AttachmentsTable.$converterstatus.toSql(status));
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      id: Value(id),
      parentType: Value(parentType),
      parentId: Value(parentId),
      filePath: Value(filePath),
      fileType: Value(fileType),
      originalName: Value(originalName),
      sizeBytes: Value(sizeBytes),
      compressed: Value(compressed),
      status: Value(status),
      createdAt: Value(createdAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory Attachment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Attachment(
      id: serializer.fromJson<int>(json['id']),
      parentType: $AttachmentsTable.$converterparentType
          .fromJson(serializer.fromJson<String>(json['parentType'])),
      parentId: serializer.fromJson<int>(json['parentId']),
      filePath: serializer.fromJson<String>(json['filePath']),
      fileType: $AttachmentsTable.$converterfileType
          .fromJson(serializer.fromJson<String>(json['fileType'])),
      originalName: serializer.fromJson<String>(json['originalName']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      compressed: serializer.fromJson<bool>(json['compressed']),
      status: $AttachmentsTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'parentType': serializer.toJson<String>(
          $AttachmentsTable.$converterparentType.toJson(parentType)),
      'parentId': serializer.toJson<int>(parentId),
      'filePath': serializer.toJson<String>(filePath),
      'fileType': serializer.toJson<String>(
          $AttachmentsTable.$converterfileType.toJson(fileType)),
      'originalName': serializer.toJson<String>(originalName),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'compressed': serializer.toJson<bool>(compressed),
      'status': serializer
          .toJson<String>($AttachmentsTable.$converterstatus.toJson(status)),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  Attachment copyWith(
          {int? id,
          AttachmentParentType? parentType,
          int? parentId,
          String? filePath,
          AttachmentFileType? fileType,
          String? originalName,
          int? sizeBytes,
          bool? compressed,
          RecordStatus? status,
          DateTime? createdAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent()}) =>
      Attachment(
        id: id ?? this.id,
        parentType: parentType ?? this.parentType,
        parentId: parentId ?? this.parentId,
        filePath: filePath ?? this.filePath,
        fileType: fileType ?? this.fileType,
        originalName: originalName ?? this.originalName,
        sizeBytes: sizeBytes ?? this.sizeBytes,
        compressed: compressed ?? this.compressed,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  Attachment copyWithCompanion(AttachmentsCompanion data) {
    return Attachment(
      id: data.id.present ? data.id.value : this.id,
      parentType:
          data.parentType.present ? data.parentType.value : this.parentType,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      fileType: data.fileType.present ? data.fileType.value : this.fileType,
      originalName: data.originalName.present
          ? data.originalName.value
          : this.originalName,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      compressed:
          data.compressed.present ? data.compressed.value : this.compressed,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Attachment(')
          ..write('id: $id, ')
          ..write('parentType: $parentType, ')
          ..write('parentId: $parentId, ')
          ..write('filePath: $filePath, ')
          ..write('fileType: $fileType, ')
          ..write('originalName: $originalName, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('compressed: $compressed, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      parentType,
      parentId,
      filePath,
      fileType,
      originalName,
      sizeBytes,
      compressed,
      status,
      createdAt,
      deletedAt,
      archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Attachment &&
          other.id == this.id &&
          other.parentType == this.parentType &&
          other.parentId == this.parentId &&
          other.filePath == this.filePath &&
          other.fileType == this.fileType &&
          other.originalName == this.originalName &&
          other.sizeBytes == this.sizeBytes &&
          other.compressed == this.compressed &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.deletedAt == this.deletedAt &&
          other.archivedAt == this.archivedAt);
}

class AttachmentsCompanion extends UpdateCompanion<Attachment> {
  final Value<int> id;
  final Value<AttachmentParentType> parentType;
  final Value<int> parentId;
  final Value<String> filePath;
  final Value<AttachmentFileType> fileType;
  final Value<String> originalName;
  final Value<int> sizeBytes;
  final Value<bool> compressed;
  final Value<RecordStatus> status;
  final Value<DateTime> createdAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime?> archivedAt;
  const AttachmentsCompanion({
    this.id = const Value.absent(),
    this.parentType = const Value.absent(),
    this.parentId = const Value.absent(),
    this.filePath = const Value.absent(),
    this.fileType = const Value.absent(),
    this.originalName = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.compressed = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    this.id = const Value.absent(),
    required AttachmentParentType parentType,
    required int parentId,
    required String filePath,
    required AttachmentFileType fileType,
    required String originalName,
    required int sizeBytes,
    required bool compressed,
    required RecordStatus status,
    required DateTime createdAt,
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  })  : parentType = Value(parentType),
        parentId = Value(parentId),
        filePath = Value(filePath),
        fileType = Value(fileType),
        originalName = Value(originalName),
        sizeBytes = Value(sizeBytes),
        compressed = Value(compressed),
        status = Value(status),
        createdAt = Value(createdAt);
  static Insertable<Attachment> custom({
    Expression<int>? id,
    Expression<String>? parentType,
    Expression<int>? parentId,
    Expression<String>? filePath,
    Expression<String>? fileType,
    Expression<String>? originalName,
    Expression<int>? sizeBytes,
    Expression<bool>? compressed,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (parentType != null) 'parent_type': parentType,
      if (parentId != null) 'parent_id': parentId,
      if (filePath != null) 'file_path': filePath,
      if (fileType != null) 'file_type': fileType,
      if (originalName != null) 'original_name': originalName,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (compressed != null) 'compressed': compressed,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  AttachmentsCompanion copyWith(
      {Value<int>? id,
      Value<AttachmentParentType>? parentType,
      Value<int>? parentId,
      Value<String>? filePath,
      Value<AttachmentFileType>? fileType,
      Value<String>? originalName,
      Value<int>? sizeBytes,
      Value<bool>? compressed,
      Value<RecordStatus>? status,
      Value<DateTime>? createdAt,
      Value<DateTime?>? deletedAt,
      Value<DateTime?>? archivedAt}) {
    return AttachmentsCompanion(
      id: id ?? this.id,
      parentType: parentType ?? this.parentType,
      parentId: parentId ?? this.parentId,
      filePath: filePath ?? this.filePath,
      fileType: fileType ?? this.fileType,
      originalName: originalName ?? this.originalName,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      compressed: compressed ?? this.compressed,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      deletedAt: deletedAt ?? this.deletedAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (parentType.present) {
      map['parent_type'] = Variable<String>(
          $AttachmentsTable.$converterparentType.toSql(parentType.value));
    }
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (fileType.present) {
      map['file_type'] = Variable<String>(
          $AttachmentsTable.$converterfileType.toSql(fileType.value));
    }
    if (originalName.present) {
      map['original_name'] = Variable<String>(originalName.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (compressed.present) {
      map['compressed'] = Variable<bool>(compressed.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
          $AttachmentsTable.$converterstatus.toSql(status.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('parentType: $parentType, ')
          ..write('parentId: $parentId, ')
          ..write('filePath: $filePath, ')
          ..write('fileType: $fileType, ')
          ..write('originalName: $originalName, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('compressed: $compressed, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _tableNameValueMeta =
      const VerificationMeta('tableNameValue');
  @override
  late final GeneratedColumn<String> tableNameValue = GeneratedColumn<String>(
      'table_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordIdMeta =
      const VerificationMeta('recordId');
  @override
  late final GeneratedColumn<int> recordId = GeneratedColumn<int>(
      'record_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<AuditAction, String> action =
      GeneratedColumn<String>('action', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<AuditAction>($AuditLogsTable.$converteraction);
  static const VerificationMeta _oldValuesMeta =
      const VerificationMeta('oldValues');
  @override
  late final GeneratedColumn<String> oldValues = GeneratedColumn<String>(
      'old_values', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _newValuesMeta =
      const VerificationMeta('newValues');
  @override
  late final GeneratedColumn<String> newValues = GeneratedColumn<String>(
      'new_values', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<RecordStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecordStatus>($AuditLogsTable.$converterstatus);
  static const VerificationMeta _performedAtMeta =
      const VerificationMeta('performedAt');
  @override
  late final GeneratedColumn<DateTime> performedAt = GeneratedColumn<DateTime>(
      'performed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tableNameValue,
        recordId,
        action,
        oldValues,
        newValues,
        status,
        performedAt,
        deletedAt,
        archivedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(Insertable<AuditLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('table_name')) {
      context.handle(
          _tableNameValueMeta,
          tableNameValue.isAcceptableOrUnknown(
              data['table_name']!, _tableNameValueMeta));
    } else if (isInserting) {
      context.missing(_tableNameValueMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(_recordIdMeta,
          recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta));
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('old_values')) {
      context.handle(_oldValuesMeta,
          oldValues.isAcceptableOrUnknown(data['old_values']!, _oldValuesMeta));
    }
    if (data.containsKey('new_values')) {
      context.handle(_newValuesMeta,
          newValues.isAcceptableOrUnknown(data['new_values']!, _newValuesMeta));
    }
    if (data.containsKey('performed_at')) {
      context.handle(
          _performedAtMeta,
          performedAt.isAcceptableOrUnknown(
              data['performed_at']!, _performedAtMeta));
    } else if (isInserting) {
      context.missing(_performedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      tableNameValue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}table_name'])!,
      recordId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}record_id'])!,
      action: $AuditLogsTable.$converteraction.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action'])!),
      oldValues: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}old_values']),
      newValues: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}new_values']),
      status: $AuditLogsTable.$converterstatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      performedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}performed_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AuditAction, String, String> $converteraction =
      const EnumNameConverter<AuditAction>(AuditAction.values);
  static JsonTypeConverter2<RecordStatus, String, String> $converterstatus =
      const EnumNameConverter<RecordStatus>(RecordStatus.values);
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final int id;
  final String tableNameValue;
  final int recordId;
  final AuditAction action;
  final String? oldValues;
  final String? newValues;
  final RecordStatus status;
  final DateTime performedAt;
  final DateTime? deletedAt;
  final DateTime? archivedAt;
  const AuditLog(
      {required this.id,
      required this.tableNameValue,
      required this.recordId,
      required this.action,
      this.oldValues,
      this.newValues,
      required this.status,
      required this.performedAt,
      this.deletedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['table_name'] = Variable<String>(tableNameValue);
    map['record_id'] = Variable<int>(recordId);
    {
      map['action'] =
          Variable<String>($AuditLogsTable.$converteraction.toSql(action));
    }
    if (!nullToAbsent || oldValues != null) {
      map['old_values'] = Variable<String>(oldValues);
    }
    if (!nullToAbsent || newValues != null) {
      map['new_values'] = Variable<String>(newValues);
    }
    {
      map['status'] =
          Variable<String>($AuditLogsTable.$converterstatus.toSql(status));
    }
    map['performed_at'] = Variable<DateTime>(performedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      tableNameValue: Value(tableNameValue),
      recordId: Value(recordId),
      action: Value(action),
      oldValues: oldValues == null && nullToAbsent
          ? const Value.absent()
          : Value(oldValues),
      newValues: newValues == null && nullToAbsent
          ? const Value.absent()
          : Value(newValues),
      status: Value(status),
      performedAt: Value(performedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory AuditLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<int>(json['id']),
      tableNameValue: serializer.fromJson<String>(json['tableNameValue']),
      recordId: serializer.fromJson<int>(json['recordId']),
      action: $AuditLogsTable.$converteraction
          .fromJson(serializer.fromJson<String>(json['action'])),
      oldValues: serializer.fromJson<String?>(json['oldValues']),
      newValues: serializer.fromJson<String?>(json['newValues']),
      status: $AuditLogsTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      performedAt: serializer.fromJson<DateTime>(json['performedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tableNameValue': serializer.toJson<String>(tableNameValue),
      'recordId': serializer.toJson<int>(recordId),
      'action': serializer
          .toJson<String>($AuditLogsTable.$converteraction.toJson(action)),
      'oldValues': serializer.toJson<String?>(oldValues),
      'newValues': serializer.toJson<String?>(newValues),
      'status': serializer
          .toJson<String>($AuditLogsTable.$converterstatus.toJson(status)),
      'performedAt': serializer.toJson<DateTime>(performedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  AuditLog copyWith(
          {int? id,
          String? tableNameValue,
          int? recordId,
          AuditAction? action,
          Value<String?> oldValues = const Value.absent(),
          Value<String?> newValues = const Value.absent(),
          RecordStatus? status,
          DateTime? performedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent()}) =>
      AuditLog(
        id: id ?? this.id,
        tableNameValue: tableNameValue ?? this.tableNameValue,
        recordId: recordId ?? this.recordId,
        action: action ?? this.action,
        oldValues: oldValues.present ? oldValues.value : this.oldValues,
        newValues: newValues.present ? newValues.value : this.newValues,
        status: status ?? this.status,
        performedAt: performedAt ?? this.performedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      tableNameValue: data.tableNameValue.present
          ? data.tableNameValue.value
          : this.tableNameValue,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      action: data.action.present ? data.action.value : this.action,
      oldValues: data.oldValues.present ? data.oldValues.value : this.oldValues,
      newValues: data.newValues.present ? data.newValues.value : this.newValues,
      status: data.status.present ? data.status.value : this.status,
      performedAt:
          data.performedAt.present ? data.performedAt.value : this.performedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('tableNameValue: $tableNameValue, ')
          ..write('recordId: $recordId, ')
          ..write('action: $action, ')
          ..write('oldValues: $oldValues, ')
          ..write('newValues: $newValues, ')
          ..write('status: $status, ')
          ..write('performedAt: $performedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, tableNameValue, recordId, action,
      oldValues, newValues, status, performedAt, deletedAt, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.tableNameValue == this.tableNameValue &&
          other.recordId == this.recordId &&
          other.action == this.action &&
          other.oldValues == this.oldValues &&
          other.newValues == this.newValues &&
          other.status == this.status &&
          other.performedAt == this.performedAt &&
          other.deletedAt == this.deletedAt &&
          other.archivedAt == this.archivedAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<int> id;
  final Value<String> tableNameValue;
  final Value<int> recordId;
  final Value<AuditAction> action;
  final Value<String?> oldValues;
  final Value<String?> newValues;
  final Value<RecordStatus> status;
  final Value<DateTime> performedAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime?> archivedAt;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.tableNameValue = const Value.absent(),
    this.recordId = const Value.absent(),
    this.action = const Value.absent(),
    this.oldValues = const Value.absent(),
    this.newValues = const Value.absent(),
    this.status = const Value.absent(),
    this.performedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    this.id = const Value.absent(),
    required String tableNameValue,
    required int recordId,
    required AuditAction action,
    this.oldValues = const Value.absent(),
    this.newValues = const Value.absent(),
    required RecordStatus status,
    required DateTime performedAt,
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  })  : tableNameValue = Value(tableNameValue),
        recordId = Value(recordId),
        action = Value(action),
        status = Value(status),
        performedAt = Value(performedAt);
  static Insertable<AuditLog> custom({
    Expression<int>? id,
    Expression<String>? tableNameValue,
    Expression<int>? recordId,
    Expression<String>? action,
    Expression<String>? oldValues,
    Expression<String>? newValues,
    Expression<String>? status,
    Expression<DateTime>? performedAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tableNameValue != null) 'table_name': tableNameValue,
      if (recordId != null) 'record_id': recordId,
      if (action != null) 'action': action,
      if (oldValues != null) 'old_values': oldValues,
      if (newValues != null) 'new_values': newValues,
      if (status != null) 'status': status,
      if (performedAt != null) 'performed_at': performedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  AuditLogsCompanion copyWith(
      {Value<int>? id,
      Value<String>? tableNameValue,
      Value<int>? recordId,
      Value<AuditAction>? action,
      Value<String?>? oldValues,
      Value<String?>? newValues,
      Value<RecordStatus>? status,
      Value<DateTime>? performedAt,
      Value<DateTime?>? deletedAt,
      Value<DateTime?>? archivedAt}) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      tableNameValue: tableNameValue ?? this.tableNameValue,
      recordId: recordId ?? this.recordId,
      action: action ?? this.action,
      oldValues: oldValues ?? this.oldValues,
      newValues: newValues ?? this.newValues,
      status: status ?? this.status,
      performedAt: performedAt ?? this.performedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tableNameValue.present) {
      map['table_name'] = Variable<String>(tableNameValue.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<int>(recordId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(
          $AuditLogsTable.$converteraction.toSql(action.value));
    }
    if (oldValues.present) {
      map['old_values'] = Variable<String>(oldValues.value);
    }
    if (newValues.present) {
      map['new_values'] = Variable<String>(newValues.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
          $AuditLogsTable.$converterstatus.toSql(status.value));
    }
    if (performedAt.present) {
      map['performed_at'] = Variable<DateTime>(performedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('tableNameValue: $tableNameValue, ')
          ..write('recordId: $recordId, ')
          ..write('action: $action, ')
          ..write('oldValues: $oldValues, ')
          ..write('newValues: $newValues, ')
          ..write('status: $status, ')
          ..write('performedAt: $performedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $MonthlySummariesTable extends MonthlySummaries
    with TableInfo<$MonthlySummariesTable, MonthlySummary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlySummariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _yearMonthMeta =
      const VerificationMeta('yearMonth');
  @override
  late final GeneratedColumn<String> yearMonth = GeneratedColumn<String>(
      'year_month', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalEarningsMinorMeta =
      const VerificationMeta('totalEarningsMinor');
  @override
  late final GeneratedColumn<int> totalEarningsMinor = GeneratedColumn<int>(
      'total_earnings_minor', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalHoursMeta =
      const VerificationMeta('totalHours');
  @override
  late final GeneratedColumn<double> totalHours = GeneratedColumn<double>(
      'total_hours', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _overtimeHoursMeta =
      const VerificationMeta('overtimeHours');
  @override
  late final GeneratedColumn<double> overtimeHours = GeneratedColumn<double>(
      'overtime_hours', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _totalDeductionsMinorMeta =
      const VerificationMeta('totalDeductionsMinor');
  @override
  late final GeneratedColumn<int> totalDeductionsMinor = GeneratedColumn<int>(
      'total_deductions_minor', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _netBalanceMinorMeta =
      const VerificationMeta('netBalanceMinor');
  @override
  late final GeneratedColumn<int> netBalanceMinor = GeneratedColumn<int>(
      'net_balance_minor', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<RecordStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecordStatus>($MonthlySummariesTable.$converterstatus);
  static const VerificationMeta _lastUpdatedMeta =
      const VerificationMeta('lastUpdated');
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
      'last_updated', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        yearMonth,
        totalEarningsMinor,
        totalHours,
        overtimeHours,
        totalDeductionsMinor,
        netBalanceMinor,
        currency,
        status,
        lastUpdated,
        deletedAt,
        archivedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_summaries';
  @override
  VerificationContext validateIntegrity(Insertable<MonthlySummary> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('year_month')) {
      context.handle(_yearMonthMeta,
          yearMonth.isAcceptableOrUnknown(data['year_month']!, _yearMonthMeta));
    } else if (isInserting) {
      context.missing(_yearMonthMeta);
    }
    if (data.containsKey('total_earnings_minor')) {
      context.handle(
          _totalEarningsMinorMeta,
          totalEarningsMinor.isAcceptableOrUnknown(
              data['total_earnings_minor']!, _totalEarningsMinorMeta));
    } else if (isInserting) {
      context.missing(_totalEarningsMinorMeta);
    }
    if (data.containsKey('total_hours')) {
      context.handle(
          _totalHoursMeta,
          totalHours.isAcceptableOrUnknown(
              data['total_hours']!, _totalHoursMeta));
    } else if (isInserting) {
      context.missing(_totalHoursMeta);
    }
    if (data.containsKey('overtime_hours')) {
      context.handle(
          _overtimeHoursMeta,
          overtimeHours.isAcceptableOrUnknown(
              data['overtime_hours']!, _overtimeHoursMeta));
    } else if (isInserting) {
      context.missing(_overtimeHoursMeta);
    }
    if (data.containsKey('total_deductions_minor')) {
      context.handle(
          _totalDeductionsMinorMeta,
          totalDeductionsMinor.isAcceptableOrUnknown(
              data['total_deductions_minor']!, _totalDeductionsMinorMeta));
    } else if (isInserting) {
      context.missing(_totalDeductionsMinorMeta);
    }
    if (data.containsKey('net_balance_minor')) {
      context.handle(
          _netBalanceMinorMeta,
          netBalanceMinor.isAcceptableOrUnknown(
              data['net_balance_minor']!, _netBalanceMinorMeta));
    } else if (isInserting) {
      context.missing(_netBalanceMinorMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('last_updated')) {
      context.handle(
          _lastUpdatedMeta,
          lastUpdated.isAcceptableOrUnknown(
              data['last_updated']!, _lastUpdatedMeta));
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MonthlySummary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlySummary(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      yearMonth: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}year_month'])!,
      totalEarningsMinor: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_earnings_minor'])!,
      totalHours: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_hours'])!,
      overtimeHours: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}overtime_hours'])!,
      totalDeductionsMinor: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_deductions_minor'])!,
      netBalanceMinor: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}net_balance_minor'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      status: $MonthlySummariesTable.$converterstatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      lastUpdated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_updated'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $MonthlySummariesTable createAlias(String alias) {
    return $MonthlySummariesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RecordStatus, String, String> $converterstatus =
      const EnumNameConverter<RecordStatus>(RecordStatus.values);
}

class MonthlySummary extends DataClass implements Insertable<MonthlySummary> {
  final int id;
  final String yearMonth;
  final int totalEarningsMinor;
  final double totalHours;
  final double overtimeHours;
  final int totalDeductionsMinor;
  final int netBalanceMinor;
  final String currency;
  final RecordStatus status;
  final DateTime lastUpdated;
  final DateTime? deletedAt;
  final DateTime? archivedAt;
  const MonthlySummary(
      {required this.id,
      required this.yearMonth,
      required this.totalEarningsMinor,
      required this.totalHours,
      required this.overtimeHours,
      required this.totalDeductionsMinor,
      required this.netBalanceMinor,
      required this.currency,
      required this.status,
      required this.lastUpdated,
      this.deletedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['year_month'] = Variable<String>(yearMonth);
    map['total_earnings_minor'] = Variable<int>(totalEarningsMinor);
    map['total_hours'] = Variable<double>(totalHours);
    map['overtime_hours'] = Variable<double>(overtimeHours);
    map['total_deductions_minor'] = Variable<int>(totalDeductionsMinor);
    map['net_balance_minor'] = Variable<int>(netBalanceMinor);
    map['currency'] = Variable<String>(currency);
    {
      map['status'] = Variable<String>(
          $MonthlySummariesTable.$converterstatus.toSql(status));
    }
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  MonthlySummariesCompanion toCompanion(bool nullToAbsent) {
    return MonthlySummariesCompanion(
      id: Value(id),
      yearMonth: Value(yearMonth),
      totalEarningsMinor: Value(totalEarningsMinor),
      totalHours: Value(totalHours),
      overtimeHours: Value(overtimeHours),
      totalDeductionsMinor: Value(totalDeductionsMinor),
      netBalanceMinor: Value(netBalanceMinor),
      currency: Value(currency),
      status: Value(status),
      lastUpdated: Value(lastUpdated),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory MonthlySummary.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlySummary(
      id: serializer.fromJson<int>(json['id']),
      yearMonth: serializer.fromJson<String>(json['yearMonth']),
      totalEarningsMinor: serializer.fromJson<int>(json['totalEarningsMinor']),
      totalHours: serializer.fromJson<double>(json['totalHours']),
      overtimeHours: serializer.fromJson<double>(json['overtimeHours']),
      totalDeductionsMinor:
          serializer.fromJson<int>(json['totalDeductionsMinor']),
      netBalanceMinor: serializer.fromJson<int>(json['netBalanceMinor']),
      currency: serializer.fromJson<String>(json['currency']),
      status: $MonthlySummariesTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'yearMonth': serializer.toJson<String>(yearMonth),
      'totalEarningsMinor': serializer.toJson<int>(totalEarningsMinor),
      'totalHours': serializer.toJson<double>(totalHours),
      'overtimeHours': serializer.toJson<double>(overtimeHours),
      'totalDeductionsMinor': serializer.toJson<int>(totalDeductionsMinor),
      'netBalanceMinor': serializer.toJson<int>(netBalanceMinor),
      'currency': serializer.toJson<String>(currency),
      'status': serializer.toJson<String>(
          $MonthlySummariesTable.$converterstatus.toJson(status)),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  MonthlySummary copyWith(
          {int? id,
          String? yearMonth,
          int? totalEarningsMinor,
          double? totalHours,
          double? overtimeHours,
          int? totalDeductionsMinor,
          int? netBalanceMinor,
          String? currency,
          RecordStatus? status,
          DateTime? lastUpdated,
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent()}) =>
      MonthlySummary(
        id: id ?? this.id,
        yearMonth: yearMonth ?? this.yearMonth,
        totalEarningsMinor: totalEarningsMinor ?? this.totalEarningsMinor,
        totalHours: totalHours ?? this.totalHours,
        overtimeHours: overtimeHours ?? this.overtimeHours,
        totalDeductionsMinor: totalDeductionsMinor ?? this.totalDeductionsMinor,
        netBalanceMinor: netBalanceMinor ?? this.netBalanceMinor,
        currency: currency ?? this.currency,
        status: status ?? this.status,
        lastUpdated: lastUpdated ?? this.lastUpdated,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  MonthlySummary copyWithCompanion(MonthlySummariesCompanion data) {
    return MonthlySummary(
      id: data.id.present ? data.id.value : this.id,
      yearMonth: data.yearMonth.present ? data.yearMonth.value : this.yearMonth,
      totalEarningsMinor: data.totalEarningsMinor.present
          ? data.totalEarningsMinor.value
          : this.totalEarningsMinor,
      totalHours:
          data.totalHours.present ? data.totalHours.value : this.totalHours,
      overtimeHours: data.overtimeHours.present
          ? data.overtimeHours.value
          : this.overtimeHours,
      totalDeductionsMinor: data.totalDeductionsMinor.present
          ? data.totalDeductionsMinor.value
          : this.totalDeductionsMinor,
      netBalanceMinor: data.netBalanceMinor.present
          ? data.netBalanceMinor.value
          : this.netBalanceMinor,
      currency: data.currency.present ? data.currency.value : this.currency,
      status: data.status.present ? data.status.value : this.status,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlySummary(')
          ..write('id: $id, ')
          ..write('yearMonth: $yearMonth, ')
          ..write('totalEarningsMinor: $totalEarningsMinor, ')
          ..write('totalHours: $totalHours, ')
          ..write('overtimeHours: $overtimeHours, ')
          ..write('totalDeductionsMinor: $totalDeductionsMinor, ')
          ..write('netBalanceMinor: $netBalanceMinor, ')
          ..write('currency: $currency, ')
          ..write('status: $status, ')
          ..write('lastUpdated: $lastUpdated, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      yearMonth,
      totalEarningsMinor,
      totalHours,
      overtimeHours,
      totalDeductionsMinor,
      netBalanceMinor,
      currency,
      status,
      lastUpdated,
      deletedAt,
      archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlySummary &&
          other.id == this.id &&
          other.yearMonth == this.yearMonth &&
          other.totalEarningsMinor == this.totalEarningsMinor &&
          other.totalHours == this.totalHours &&
          other.overtimeHours == this.overtimeHours &&
          other.totalDeductionsMinor == this.totalDeductionsMinor &&
          other.netBalanceMinor == this.netBalanceMinor &&
          other.currency == this.currency &&
          other.status == this.status &&
          other.lastUpdated == this.lastUpdated &&
          other.deletedAt == this.deletedAt &&
          other.archivedAt == this.archivedAt);
}

class MonthlySummariesCompanion extends UpdateCompanion<MonthlySummary> {
  final Value<int> id;
  final Value<String> yearMonth;
  final Value<int> totalEarningsMinor;
  final Value<double> totalHours;
  final Value<double> overtimeHours;
  final Value<int> totalDeductionsMinor;
  final Value<int> netBalanceMinor;
  final Value<String> currency;
  final Value<RecordStatus> status;
  final Value<DateTime> lastUpdated;
  final Value<DateTime?> deletedAt;
  final Value<DateTime?> archivedAt;
  const MonthlySummariesCompanion({
    this.id = const Value.absent(),
    this.yearMonth = const Value.absent(),
    this.totalEarningsMinor = const Value.absent(),
    this.totalHours = const Value.absent(),
    this.overtimeHours = const Value.absent(),
    this.totalDeductionsMinor = const Value.absent(),
    this.netBalanceMinor = const Value.absent(),
    this.currency = const Value.absent(),
    this.status = const Value.absent(),
    this.lastUpdated = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  MonthlySummariesCompanion.insert({
    this.id = const Value.absent(),
    required String yearMonth,
    required int totalEarningsMinor,
    required double totalHours,
    required double overtimeHours,
    required int totalDeductionsMinor,
    required int netBalanceMinor,
    required String currency,
    required RecordStatus status,
    required DateTime lastUpdated,
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  })  : yearMonth = Value(yearMonth),
        totalEarningsMinor = Value(totalEarningsMinor),
        totalHours = Value(totalHours),
        overtimeHours = Value(overtimeHours),
        totalDeductionsMinor = Value(totalDeductionsMinor),
        netBalanceMinor = Value(netBalanceMinor),
        currency = Value(currency),
        status = Value(status),
        lastUpdated = Value(lastUpdated);
  static Insertable<MonthlySummary> custom({
    Expression<int>? id,
    Expression<String>? yearMonth,
    Expression<int>? totalEarningsMinor,
    Expression<double>? totalHours,
    Expression<double>? overtimeHours,
    Expression<int>? totalDeductionsMinor,
    Expression<int>? netBalanceMinor,
    Expression<String>? currency,
    Expression<String>? status,
    Expression<DateTime>? lastUpdated,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (yearMonth != null) 'year_month': yearMonth,
      if (totalEarningsMinor != null)
        'total_earnings_minor': totalEarningsMinor,
      if (totalHours != null) 'total_hours': totalHours,
      if (overtimeHours != null) 'overtime_hours': overtimeHours,
      if (totalDeductionsMinor != null)
        'total_deductions_minor': totalDeductionsMinor,
      if (netBalanceMinor != null) 'net_balance_minor': netBalanceMinor,
      if (currency != null) 'currency': currency,
      if (status != null) 'status': status,
      if (lastUpdated != null) 'last_updated': lastUpdated,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  MonthlySummariesCompanion copyWith(
      {Value<int>? id,
      Value<String>? yearMonth,
      Value<int>? totalEarningsMinor,
      Value<double>? totalHours,
      Value<double>? overtimeHours,
      Value<int>? totalDeductionsMinor,
      Value<int>? netBalanceMinor,
      Value<String>? currency,
      Value<RecordStatus>? status,
      Value<DateTime>? lastUpdated,
      Value<DateTime?>? deletedAt,
      Value<DateTime?>? archivedAt}) {
    return MonthlySummariesCompanion(
      id: id ?? this.id,
      yearMonth: yearMonth ?? this.yearMonth,
      totalEarningsMinor: totalEarningsMinor ?? this.totalEarningsMinor,
      totalHours: totalHours ?? this.totalHours,
      overtimeHours: overtimeHours ?? this.overtimeHours,
      totalDeductionsMinor: totalDeductionsMinor ?? this.totalDeductionsMinor,
      netBalanceMinor: netBalanceMinor ?? this.netBalanceMinor,
      currency: currency ?? this.currency,
      status: status ?? this.status,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      deletedAt: deletedAt ?? this.deletedAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (yearMonth.present) {
      map['year_month'] = Variable<String>(yearMonth.value);
    }
    if (totalEarningsMinor.present) {
      map['total_earnings_minor'] = Variable<int>(totalEarningsMinor.value);
    }
    if (totalHours.present) {
      map['total_hours'] = Variable<double>(totalHours.value);
    }
    if (overtimeHours.present) {
      map['overtime_hours'] = Variable<double>(overtimeHours.value);
    }
    if (totalDeductionsMinor.present) {
      map['total_deductions_minor'] = Variable<int>(totalDeductionsMinor.value);
    }
    if (netBalanceMinor.present) {
      map['net_balance_minor'] = Variable<int>(netBalanceMinor.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
          $MonthlySummariesTable.$converterstatus.toSql(status.value));
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlySummariesCompanion(')
          ..write('id: $id, ')
          ..write('yearMonth: $yearMonth, ')
          ..write('totalEarningsMinor: $totalEarningsMinor, ')
          ..write('totalHours: $totalHours, ')
          ..write('overtimeHours: $overtimeHours, ')
          ..write('totalDeductionsMinor: $totalDeductionsMinor, ')
          ..write('netBalanceMinor: $netBalanceMinor, ')
          ..write('currency: $currency, ')
          ..write('status: $status, ')
          ..write('lastUpdated: $lastUpdated, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _settingKeyMeta =
      const VerificationMeta('settingKey');
  @override
  late final GeneratedColumn<String> settingKey = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<RecordStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecordStatus>($AppSettingsTable.$converterstatus);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [settingKey, value, status, updatedAt, deletedAt, archivedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(_settingKeyMeta,
          settingKey.isAcceptableOrUnknown(data['key']!, _settingKeyMeta));
    } else if (isInserting) {
      context.missing(_settingKeyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {settingKey};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      settingKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
      status: $AppSettingsTable.$converterstatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RecordStatus, String, String> $converterstatus =
      const EnumNameConverter<RecordStatus>(RecordStatus.values);
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String settingKey;
  final String value;
  final RecordStatus status;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final DateTime? archivedAt;
  const AppSetting(
      {required this.settingKey,
      required this.value,
      required this.status,
      required this.updatedAt,
      this.deletedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(settingKey);
    map['value'] = Variable<String>(value);
    {
      map['status'] =
          Variable<String>($AppSettingsTable.$converterstatus.toSql(status));
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      settingKey: Value(settingKey),
      value: Value(value),
      status: Value(status),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory AppSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      settingKey: serializer.fromJson<String>(json['settingKey']),
      value: serializer.fromJson<String>(json['value']),
      status: $AppSettingsTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'settingKey': serializer.toJson<String>(settingKey),
      'value': serializer.toJson<String>(value),
      'status': serializer
          .toJson<String>($AppSettingsTable.$converterstatus.toJson(status)),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  AppSetting copyWith(
          {String? settingKey,
          String? value,
          RecordStatus? status,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent()}) =>
      AppSetting(
        settingKey: settingKey ?? this.settingKey,
        value: value ?? this.value,
        status: status ?? this.status,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      settingKey:
          data.settingKey.present ? data.settingKey.value : this.settingKey,
      value: data.value.present ? data.value.value : this.value,
      status: data.status.present ? data.status.value : this.status,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('settingKey: $settingKey, ')
          ..write('value: $value, ')
          ..write('status: $status, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(settingKey, value, status, updatedAt, deletedAt, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.settingKey == this.settingKey &&
          other.value == this.value &&
          other.status == this.status &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.archivedAt == this.archivedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> settingKey;
  final Value<String> value;
  final Value<RecordStatus> status;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime?> archivedAt;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.settingKey = const Value.absent(),
    this.value = const Value.absent(),
    this.status = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String settingKey,
    required String value,
    required RecordStatus status,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : settingKey = Value(settingKey),
        value = Value(value),
        status = Value(status),
        updatedAt = Value(updatedAt);
  static Insertable<AppSetting> custom({
    Expression<String>? settingKey,
    Expression<String>? value,
    Expression<String>? status,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? archivedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (settingKey != null) 'key': settingKey,
      if (value != null) 'value': value,
      if (status != null) 'status': status,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith(
      {Value<String>? settingKey,
      Value<String>? value,
      Value<RecordStatus>? status,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<DateTime?>? archivedAt,
      Value<int>? rowid}) {
    return AppSettingsCompanion(
      settingKey: settingKey ?? this.settingKey,
      value: value ?? this.value,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      archivedAt: archivedAt ?? this.archivedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (settingKey.present) {
      map['key'] = Variable<String>(settingKey.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
          $AppSettingsTable.$converterstatus.toSql(status.value));
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('settingKey: $settingKey, ')
          ..write('value: $value, ')
          ..write('status: $status, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$ProfileDatabase extends GeneratedDatabase {
  _$ProfileDatabase(QueryExecutor e) : super(e);
  $ProfileDatabaseManager get managers => $ProfileDatabaseManager(this);
  late final $WageHistoryTable wageHistory = $WageHistoryTable(this);
  late final $WorkDaysTable workDays = $WorkDaysTable(this);
  late final $ShiftsTable shifts = $ShiftsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $AttachmentsTable attachments = $AttachmentsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $MonthlySummariesTable monthlySummaries =
      $MonthlySummariesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final Index idxWageHistoryEffectiveDate = Index(
      'idx_wage_history_effective_date',
      'CREATE INDEX idx_wage_history_effective_date ON wage_history (effective_date)');
  late final Index idxWorkDaysDate = Index('idx_work_days_date',
      'CREATE INDEX idx_work_days_date ON work_days (date)');
  late final Index idxWorkDaysStatus = Index('idx_work_days_status',
      'CREATE INDEX idx_work_days_status ON work_days (status)');
  late final Index idxWorkDaysAttendanceType = Index(
      'idx_work_days_attendance_type',
      'CREATE INDEX idx_work_days_attendance_type ON work_days (attendance_type)');
  late final Index idxShiftsWorkDayId = Index('idx_shifts_work_day_id',
      'CREATE INDEX idx_shifts_work_day_id ON shifts (work_day_id)');
  late final Index idxTransactionsDateType = Index('idx_transactions_date_type',
      'CREATE INDEX idx_transactions_date_type ON transactions (date, type)');
  late final Index idxTransactionsStatus = Index('idx_transactions_status',
      'CREATE INDEX idx_transactions_status ON transactions (status)');
  late final Index idxTransactionsCurrency = Index('idx_transactions_currency',
      'CREATE INDEX idx_transactions_currency ON transactions (currency)');
  late final Index idxAttachmentsParent = Index('idx_attachments_parent',
      'CREATE INDEX idx_attachments_parent ON attachments (parent_type, parent_id)');
  late final Index idxAuditLogsPerformedAt = Index(
      'idx_audit_logs_performed_at',
      'CREATE INDEX idx_audit_logs_performed_at ON audit_logs (performed_at)');
  late final Index idxMonthlySummariesYearMonth = Index(
      'idx_monthly_summaries_year_month',
      'CREATE INDEX idx_monthly_summaries_year_month ON monthly_summaries (year_month)');
  late final WageHistoryDao wageHistoryDao =
      WageHistoryDao(this as ProfileDatabase);
  late final WorkDaysDao workDaysDao = WorkDaysDao(this as ProfileDatabase);
  late final ShiftsDao shiftsDao = ShiftsDao(this as ProfileDatabase);
  late final TransactionsDao transactionsDao =
      TransactionsDao(this as ProfileDatabase);
  late final AttachmentsDao attachmentsDao =
      AttachmentsDao(this as ProfileDatabase);
  late final AuditLogsDao auditLogsDao = AuditLogsDao(this as ProfileDatabase);
  late final MonthlySummariesDao monthlySummariesDao =
      MonthlySummariesDao(this as ProfileDatabase);
  late final AppSettingsDao appSettingsDao =
      AppSettingsDao(this as ProfileDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        wageHistory,
        workDays,
        shifts,
        transactions,
        attachments,
        auditLogs,
        monthlySummaries,
        appSettings,
        idxWageHistoryEffectiveDate,
        idxWorkDaysDate,
        idxWorkDaysStatus,
        idxWorkDaysAttendanceType,
        idxShiftsWorkDayId,
        idxTransactionsDateType,
        idxTransactionsStatus,
        idxTransactionsCurrency,
        idxAttachmentsParent,
        idxAuditLogsPerformedAt,
        idxMonthlySummariesYearMonth
      ];
}

typedef $$WageHistoryTableCreateCompanionBuilder = WageHistoryCompanion
    Function({
  Value<int> id,
  required WageType wageType,
  required int wageAmountMinor,
  required String currency,
  required DateTime effectiveDate,
  Value<DateTime?> endDate,
  required RecordStatus status,
  required DateTime createdAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});
typedef $$WageHistoryTableUpdateCompanionBuilder = WageHistoryCompanion
    Function({
  Value<int> id,
  Value<WageType> wageType,
  Value<int> wageAmountMinor,
  Value<String> currency,
  Value<DateTime> effectiveDate,
  Value<DateTime?> endDate,
  Value<RecordStatus> status,
  Value<DateTime> createdAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});

class $$WageHistoryTableFilterComposer
    extends Composer<_$ProfileDatabase, $WageHistoryTable> {
  $$WageHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<WageType, WageType, String> get wageType =>
      $composableBuilder(
          column: $table.wageType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get wageAmountMinor => $composableBuilder(
      column: $table.wageAmountMinor,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get effectiveDate => $composableBuilder(
      column: $table.effectiveDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecordStatus, RecordStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));
}

class $$WageHistoryTableOrderingComposer
    extends Composer<_$ProfileDatabase, $WageHistoryTable> {
  $$WageHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get wageType => $composableBuilder(
      column: $table.wageType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get wageAmountMinor => $composableBuilder(
      column: $table.wageAmountMinor,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get effectiveDate => $composableBuilder(
      column: $table.effectiveDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));
}

class $$WageHistoryTableAnnotationComposer
    extends Composer<_$ProfileDatabase, $WageHistoryTable> {
  $$WageHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<WageType, String> get wageType =>
      $composableBuilder(column: $table.wageType, builder: (column) => column);

  GeneratedColumn<int> get wageAmountMinor => $composableBuilder(
      column: $table.wageAmountMinor, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<DateTime> get effectiveDate => $composableBuilder(
      column: $table.effectiveDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecordStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);
}

class $$WageHistoryTableTableManager extends RootTableManager<
    _$ProfileDatabase,
    $WageHistoryTable,
    WageHistoryData,
    $$WageHistoryTableFilterComposer,
    $$WageHistoryTableOrderingComposer,
    $$WageHistoryTableAnnotationComposer,
    $$WageHistoryTableCreateCompanionBuilder,
    $$WageHistoryTableUpdateCompanionBuilder,
    (
      WageHistoryData,
      BaseReferences<_$ProfileDatabase, $WageHistoryTable, WageHistoryData>
    ),
    WageHistoryData,
    PrefetchHooks Function()> {
  $$WageHistoryTableTableManager(_$ProfileDatabase db, $WageHistoryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WageHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WageHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WageHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<WageType> wageType = const Value.absent(),
            Value<int> wageAmountMinor = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<DateTime> effectiveDate = const Value.absent(),
            Value<DateTime?> endDate = const Value.absent(),
            Value<RecordStatus> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              WageHistoryCompanion(
            id: id,
            wageType: wageType,
            wageAmountMinor: wageAmountMinor,
            currency: currency,
            effectiveDate: effectiveDate,
            endDate: endDate,
            status: status,
            createdAt: createdAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required WageType wageType,
            required int wageAmountMinor,
            required String currency,
            required DateTime effectiveDate,
            Value<DateTime?> endDate = const Value.absent(),
            required RecordStatus status,
            required DateTime createdAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              WageHistoryCompanion.insert(
            id: id,
            wageType: wageType,
            wageAmountMinor: wageAmountMinor,
            currency: currency,
            effectiveDate: effectiveDate,
            endDate: endDate,
            status: status,
            createdAt: createdAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WageHistoryTableProcessedTableManager = ProcessedTableManager<
    _$ProfileDatabase,
    $WageHistoryTable,
    WageHistoryData,
    $$WageHistoryTableFilterComposer,
    $$WageHistoryTableOrderingComposer,
    $$WageHistoryTableAnnotationComposer,
    $$WageHistoryTableCreateCompanionBuilder,
    $$WageHistoryTableUpdateCompanionBuilder,
    (
      WageHistoryData,
      BaseReferences<_$ProfileDatabase, $WageHistoryTable, WageHistoryData>
    ),
    WageHistoryData,
    PrefetchHooks Function()>;
typedef $$WorkDaysTableCreateCompanionBuilder = WorkDaysCompanion Function({
  Value<int> id,
  required DateTime date,
  required AttendanceType attendanceType,
  Value<String?> notes,
  required RecordStatus status,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});
typedef $$WorkDaysTableUpdateCompanionBuilder = WorkDaysCompanion Function({
  Value<int> id,
  Value<DateTime> date,
  Value<AttendanceType> attendanceType,
  Value<String?> notes,
  Value<RecordStatus> status,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});

final class $$WorkDaysTableReferences
    extends BaseReferences<_$ProfileDatabase, $WorkDaysTable, WorkDay> {
  $$WorkDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ShiftsTable, List<Shift>> _shiftsRefsTable(
          _$ProfileDatabase db) =>
      MultiTypedResultKey.fromTable(db.shifts,
          aliasName: $_aliasNameGenerator(db.workDays.id, db.shifts.workDayId));

  $$ShiftsTableProcessedTableManager get shiftsRefs {
    final manager = $$ShiftsTableTableManager($_db, $_db.shifts)
        .filter((f) => f.workDayId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_shiftsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
      _transactionsRefsTable(_$ProfileDatabase db) =>
          MultiTypedResultKey.fromTable(db.transactions,
              aliasName: $_aliasNameGenerator(
                  db.workDays.id, db.transactions.workDayId));

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager($_db, $_db.transactions)
        .filter((f) => f.workDayId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkDaysTableFilterComposer
    extends Composer<_$ProfileDatabase, $WorkDaysTable> {
  $$WorkDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<AttendanceType, AttendanceType, String>
      get attendanceType => $composableBuilder(
          column: $table.attendanceType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecordStatus, RecordStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> shiftsRefs(
      Expression<bool> Function($$ShiftsTableFilterComposer f) f) {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.shifts,
        getReferencedColumn: (t) => t.workDayId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ShiftsTableFilterComposer(
              $db: $db,
              $table: $db.shifts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> transactionsRefs(
      Expression<bool> Function($$TransactionsTableFilterComposer f) f) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.transactions,
        getReferencedColumn: (t) => t.workDayId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TransactionsTableFilterComposer(
              $db: $db,
              $table: $db.transactions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkDaysTableOrderingComposer
    extends Composer<_$ProfileDatabase, $WorkDaysTable> {
  $$WorkDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get attendanceType => $composableBuilder(
      column: $table.attendanceType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));
}

class $$WorkDaysTableAnnotationComposer
    extends Composer<_$ProfileDatabase, $WorkDaysTable> {
  $$WorkDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AttendanceType, String> get attendanceType =>
      $composableBuilder(
          column: $table.attendanceType, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecordStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);

  Expression<T> shiftsRefs<T extends Object>(
      Expression<T> Function($$ShiftsTableAnnotationComposer a) f) {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.shifts,
        getReferencedColumn: (t) => t.workDayId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ShiftsTableAnnotationComposer(
              $db: $db,
              $table: $db.shifts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
      Expression<T> Function($$TransactionsTableAnnotationComposer a) f) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.transactions,
        getReferencedColumn: (t) => t.workDayId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TransactionsTableAnnotationComposer(
              $db: $db,
              $table: $db.transactions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkDaysTableTableManager extends RootTableManager<
    _$ProfileDatabase,
    $WorkDaysTable,
    WorkDay,
    $$WorkDaysTableFilterComposer,
    $$WorkDaysTableOrderingComposer,
    $$WorkDaysTableAnnotationComposer,
    $$WorkDaysTableCreateCompanionBuilder,
    $$WorkDaysTableUpdateCompanionBuilder,
    (WorkDay, $$WorkDaysTableReferences),
    WorkDay,
    PrefetchHooks Function({bool shiftsRefs, bool transactionsRefs})> {
  $$WorkDaysTableTableManager(_$ProfileDatabase db, $WorkDaysTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<AttendanceType> attendanceType = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<RecordStatus> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              WorkDaysCompanion(
            id: id,
            date: date,
            attendanceType: attendanceType,
            notes: notes,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime date,
            required AttendanceType attendanceType,
            Value<String?> notes = const Value.absent(),
            required RecordStatus status,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              WorkDaysCompanion.insert(
            id: id,
            date: date,
            attendanceType: attendanceType,
            notes: notes,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$WorkDaysTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {shiftsRefs = false, transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (shiftsRefs) db.shifts,
                if (transactionsRefs) db.transactions
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (shiftsRefs)
                    await $_getPrefetchedData<WorkDay, $WorkDaysTable, Shift>(
                        currentTable: table,
                        referencedTable:
                            $$WorkDaysTableReferences._shiftsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkDaysTableReferences(db, table, p0).shiftsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.workDayId == item.id),
                        typedResults: items),
                  if (transactionsRefs)
                    await $_getPrefetchedData<WorkDay, $WorkDaysTable,
                            Transaction>(
                        currentTable: table,
                        referencedTable: $$WorkDaysTableReferences
                            ._transactionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkDaysTableReferences(db, table, p0)
                                .transactionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.workDayId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkDaysTableProcessedTableManager = ProcessedTableManager<
    _$ProfileDatabase,
    $WorkDaysTable,
    WorkDay,
    $$WorkDaysTableFilterComposer,
    $$WorkDaysTableOrderingComposer,
    $$WorkDaysTableAnnotationComposer,
    $$WorkDaysTableCreateCompanionBuilder,
    $$WorkDaysTableUpdateCompanionBuilder,
    (WorkDay, $$WorkDaysTableReferences),
    WorkDay,
    PrefetchHooks Function({bool shiftsRefs, bool transactionsRefs})>;
typedef $$ShiftsTableCreateCompanionBuilder = ShiftsCompanion Function({
  Value<int> id,
  required int workDayId,
  required DateTime startTime,
  required DateTime endTime,
  Value<int> breakMinutes,
  required RecordStatus status,
  required DateTime createdAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});
typedef $$ShiftsTableUpdateCompanionBuilder = ShiftsCompanion Function({
  Value<int> id,
  Value<int> workDayId,
  Value<DateTime> startTime,
  Value<DateTime> endTime,
  Value<int> breakMinutes,
  Value<RecordStatus> status,
  Value<DateTime> createdAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});

final class $$ShiftsTableReferences
    extends BaseReferences<_$ProfileDatabase, $ShiftsTable, Shift> {
  $$ShiftsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkDaysTable _workDayIdTable(_$ProfileDatabase db) => db.workDays
      .createAlias($_aliasNameGenerator(db.shifts.workDayId, db.workDays.id));

  $$WorkDaysTableProcessedTableManager get workDayId {
    final $_column = $_itemColumn<int>('work_day_id')!;

    final manager = $$WorkDaysTableTableManager($_db, $_db.workDays)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workDayIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ShiftsTableFilterComposer
    extends Composer<_$ProfileDatabase, $ShiftsTable> {
  $$ShiftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get breakMinutes => $composableBuilder(
      column: $table.breakMinutes, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecordStatus, RecordStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));

  $$WorkDaysTableFilterComposer get workDayId {
    final $$WorkDaysTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workDayId,
        referencedTable: $db.workDays,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkDaysTableFilterComposer(
              $db: $db,
              $table: $db.workDays,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ShiftsTableOrderingComposer
    extends Composer<_$ProfileDatabase, $ShiftsTable> {
  $$ShiftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get breakMinutes => $composableBuilder(
      column: $table.breakMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));

  $$WorkDaysTableOrderingComposer get workDayId {
    final $$WorkDaysTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workDayId,
        referencedTable: $db.workDays,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkDaysTableOrderingComposer(
              $db: $db,
              $table: $db.workDays,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ShiftsTableAnnotationComposer
    extends Composer<_$ProfileDatabase, $ShiftsTable> {
  $$ShiftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<int> get breakMinutes => $composableBuilder(
      column: $table.breakMinutes, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecordStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);

  $$WorkDaysTableAnnotationComposer get workDayId {
    final $$WorkDaysTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workDayId,
        referencedTable: $db.workDays,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkDaysTableAnnotationComposer(
              $db: $db,
              $table: $db.workDays,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ShiftsTableTableManager extends RootTableManager<
    _$ProfileDatabase,
    $ShiftsTable,
    Shift,
    $$ShiftsTableFilterComposer,
    $$ShiftsTableOrderingComposer,
    $$ShiftsTableAnnotationComposer,
    $$ShiftsTableCreateCompanionBuilder,
    $$ShiftsTableUpdateCompanionBuilder,
    (Shift, $$ShiftsTableReferences),
    Shift,
    PrefetchHooks Function({bool workDayId})> {
  $$ShiftsTableTableManager(_$ProfileDatabase db, $ShiftsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShiftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShiftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> workDayId = const Value.absent(),
            Value<DateTime> startTime = const Value.absent(),
            Value<DateTime> endTime = const Value.absent(),
            Value<int> breakMinutes = const Value.absent(),
            Value<RecordStatus> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              ShiftsCompanion(
            id: id,
            workDayId: workDayId,
            startTime: startTime,
            endTime: endTime,
            breakMinutes: breakMinutes,
            status: status,
            createdAt: createdAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int workDayId,
            required DateTime startTime,
            required DateTime endTime,
            Value<int> breakMinutes = const Value.absent(),
            required RecordStatus status,
            required DateTime createdAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              ShiftsCompanion.insert(
            id: id,
            workDayId: workDayId,
            startTime: startTime,
            endTime: endTime,
            breakMinutes: breakMinutes,
            status: status,
            createdAt: createdAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$ShiftsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({workDayId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workDayId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workDayId,
                    referencedTable:
                        $$ShiftsTableReferences._workDayIdTable(db),
                    referencedColumn:
                        $$ShiftsTableReferences._workDayIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ShiftsTableProcessedTableManager = ProcessedTableManager<
    _$ProfileDatabase,
    $ShiftsTable,
    Shift,
    $$ShiftsTableFilterComposer,
    $$ShiftsTableOrderingComposer,
    $$ShiftsTableAnnotationComposer,
    $$ShiftsTableCreateCompanionBuilder,
    $$ShiftsTableUpdateCompanionBuilder,
    (Shift, $$ShiftsTableReferences),
    Shift,
    PrefetchHooks Function({bool workDayId})>;
typedef $$TransactionsTableCreateCompanionBuilder = TransactionsCompanion
    Function({
  Value<int> id,
  Value<int?> workDayId,
  required TransactionType type,
  required int amountMinor,
  required String currency,
  required DateTime date,
  Value<String?> notes,
  required RecordStatus status,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});
typedef $$TransactionsTableUpdateCompanionBuilder = TransactionsCompanion
    Function({
  Value<int> id,
  Value<int?> workDayId,
  Value<TransactionType> type,
  Value<int> amountMinor,
  Value<String> currency,
  Value<DateTime> date,
  Value<String?> notes,
  Value<RecordStatus> status,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});

final class $$TransactionsTableReferences
    extends BaseReferences<_$ProfileDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkDaysTable _workDayIdTable(_$ProfileDatabase db) =>
      db.workDays.createAlias(
          $_aliasNameGenerator(db.transactions.workDayId, db.workDays.id));

  $$WorkDaysTableProcessedTableManager? get workDayId {
    final $_column = $_itemColumn<int>('work_day_id');
    if ($_column == null) return null;
    final manager = $$WorkDaysTableTableManager($_db, $_db.workDays)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workDayIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$ProfileDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TransactionType, TransactionType, String>
      get type => $composableBuilder(
          column: $table.type,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get amountMinor => $composableBuilder(
      column: $table.amountMinor, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecordStatus, RecordStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));

  $$WorkDaysTableFilterComposer get workDayId {
    final $$WorkDaysTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workDayId,
        referencedTable: $db.workDays,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkDaysTableFilterComposer(
              $db: $db,
              $table: $db.workDays,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$ProfileDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountMinor => $composableBuilder(
      column: $table.amountMinor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));

  $$WorkDaysTableOrderingComposer get workDayId {
    final $$WorkDaysTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workDayId,
        referencedTable: $db.workDays,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkDaysTableOrderingComposer(
              $db: $db,
              $table: $db.workDays,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$ProfileDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TransactionType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
      column: $table.amountMinor, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecordStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);

  $$WorkDaysTableAnnotationComposer get workDayId {
    final $$WorkDaysTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workDayId,
        referencedTable: $db.workDays,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkDaysTableAnnotationComposer(
              $db: $db,
              $table: $db.workDays,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TransactionsTableTableManager extends RootTableManager<
    _$ProfileDatabase,
    $TransactionsTable,
    Transaction,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (Transaction, $$TransactionsTableReferences),
    Transaction,
    PrefetchHooks Function({bool workDayId})> {
  $$TransactionsTableTableManager(
      _$ProfileDatabase db, $TransactionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> workDayId = const Value.absent(),
            Value<TransactionType> type = const Value.absent(),
            Value<int> amountMinor = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<RecordStatus> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              TransactionsCompanion(
            id: id,
            workDayId: workDayId,
            type: type,
            amountMinor: amountMinor,
            currency: currency,
            date: date,
            notes: notes,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> workDayId = const Value.absent(),
            required TransactionType type,
            required int amountMinor,
            required String currency,
            required DateTime date,
            Value<String?> notes = const Value.absent(),
            required RecordStatus status,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              TransactionsCompanion.insert(
            id: id,
            workDayId: workDayId,
            type: type,
            amountMinor: amountMinor,
            currency: currency,
            date: date,
            notes: notes,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TransactionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({workDayId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workDayId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workDayId,
                    referencedTable:
                        $$TransactionsTableReferences._workDayIdTable(db),
                    referencedColumn:
                        $$TransactionsTableReferences._workDayIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TransactionsTableProcessedTableManager = ProcessedTableManager<
    _$ProfileDatabase,
    $TransactionsTable,
    Transaction,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (Transaction, $$TransactionsTableReferences),
    Transaction,
    PrefetchHooks Function({bool workDayId})>;
typedef $$AttachmentsTableCreateCompanionBuilder = AttachmentsCompanion
    Function({
  Value<int> id,
  required AttachmentParentType parentType,
  required int parentId,
  required String filePath,
  required AttachmentFileType fileType,
  required String originalName,
  required int sizeBytes,
  required bool compressed,
  required RecordStatus status,
  required DateTime createdAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});
typedef $$AttachmentsTableUpdateCompanionBuilder = AttachmentsCompanion
    Function({
  Value<int> id,
  Value<AttachmentParentType> parentType,
  Value<int> parentId,
  Value<String> filePath,
  Value<AttachmentFileType> fileType,
  Value<String> originalName,
  Value<int> sizeBytes,
  Value<bool> compressed,
  Value<RecordStatus> status,
  Value<DateTime> createdAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});

class $$AttachmentsTableFilterComposer
    extends Composer<_$ProfileDatabase, $AttachmentsTable> {
  $$AttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<AttachmentParentType, AttachmentParentType,
          String>
      get parentType => $composableBuilder(
          column: $table.parentType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<AttachmentFileType, AttachmentFileType, String>
      get fileType => $composableBuilder(
          column: $table.fileType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get originalName => $composableBuilder(
      column: $table.originalName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get compressed => $composableBuilder(
      column: $table.compressed, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecordStatus, RecordStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));
}

class $$AttachmentsTableOrderingComposer
    extends Composer<_$ProfileDatabase, $AttachmentsTable> {
  $$AttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parentType => $composableBuilder(
      column: $table.parentType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fileType => $composableBuilder(
      column: $table.fileType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get originalName => $composableBuilder(
      column: $table.originalName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get compressed => $composableBuilder(
      column: $table.compressed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));
}

class $$AttachmentsTableAnnotationComposer
    extends Composer<_$ProfileDatabase, $AttachmentsTable> {
  $$AttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AttachmentParentType, String>
      get parentType => $composableBuilder(
          column: $table.parentType, builder: (column) => column);

  GeneratedColumn<int> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AttachmentFileType, String> get fileType =>
      $composableBuilder(column: $table.fileType, builder: (column) => column);

  GeneratedColumn<String> get originalName => $composableBuilder(
      column: $table.originalName, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<bool> get compressed => $composableBuilder(
      column: $table.compressed, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecordStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);
}

class $$AttachmentsTableTableManager extends RootTableManager<
    _$ProfileDatabase,
    $AttachmentsTable,
    Attachment,
    $$AttachmentsTableFilterComposer,
    $$AttachmentsTableOrderingComposer,
    $$AttachmentsTableAnnotationComposer,
    $$AttachmentsTableCreateCompanionBuilder,
    $$AttachmentsTableUpdateCompanionBuilder,
    (
      Attachment,
      BaseReferences<_$ProfileDatabase, $AttachmentsTable, Attachment>
    ),
    Attachment,
    PrefetchHooks Function()> {
  $$AttachmentsTableTableManager(_$ProfileDatabase db, $AttachmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<AttachmentParentType> parentType = const Value.absent(),
            Value<int> parentId = const Value.absent(),
            Value<String> filePath = const Value.absent(),
            Value<AttachmentFileType> fileType = const Value.absent(),
            Value<String> originalName = const Value.absent(),
            Value<int> sizeBytes = const Value.absent(),
            Value<bool> compressed = const Value.absent(),
            Value<RecordStatus> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              AttachmentsCompanion(
            id: id,
            parentType: parentType,
            parentId: parentId,
            filePath: filePath,
            fileType: fileType,
            originalName: originalName,
            sizeBytes: sizeBytes,
            compressed: compressed,
            status: status,
            createdAt: createdAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required AttachmentParentType parentType,
            required int parentId,
            required String filePath,
            required AttachmentFileType fileType,
            required String originalName,
            required int sizeBytes,
            required bool compressed,
            required RecordStatus status,
            required DateTime createdAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              AttachmentsCompanion.insert(
            id: id,
            parentType: parentType,
            parentId: parentId,
            filePath: filePath,
            fileType: fileType,
            originalName: originalName,
            sizeBytes: sizeBytes,
            compressed: compressed,
            status: status,
            createdAt: createdAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AttachmentsTableProcessedTableManager = ProcessedTableManager<
    _$ProfileDatabase,
    $AttachmentsTable,
    Attachment,
    $$AttachmentsTableFilterComposer,
    $$AttachmentsTableOrderingComposer,
    $$AttachmentsTableAnnotationComposer,
    $$AttachmentsTableCreateCompanionBuilder,
    $$AttachmentsTableUpdateCompanionBuilder,
    (
      Attachment,
      BaseReferences<_$ProfileDatabase, $AttachmentsTable, Attachment>
    ),
    Attachment,
    PrefetchHooks Function()>;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  Value<int> id,
  required String tableNameValue,
  required int recordId,
  required AuditAction action,
  Value<String?> oldValues,
  Value<String?> newValues,
  required RecordStatus status,
  required DateTime performedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<int> id,
  Value<String> tableNameValue,
  Value<int> recordId,
  Value<AuditAction> action,
  Value<String?> oldValues,
  Value<String?> newValues,
  Value<RecordStatus> status,
  Value<DateTime> performedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});

class $$AuditLogsTableFilterComposer
    extends Composer<_$ProfileDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tableNameValue => $composableBuilder(
      column: $table.tableNameValue,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get recordId => $composableBuilder(
      column: $table.recordId, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<AuditAction, AuditAction, String> get action =>
      $composableBuilder(
          column: $table.action,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get oldValues => $composableBuilder(
      column: $table.oldValues, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get newValues => $composableBuilder(
      column: $table.newValues, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecordStatus, RecordStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get performedAt => $composableBuilder(
      column: $table.performedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$ProfileDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tableNameValue => $composableBuilder(
      column: $table.tableNameValue,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get recordId => $composableBuilder(
      column: $table.recordId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get oldValues => $composableBuilder(
      column: $table.oldValues, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get newValues => $composableBuilder(
      column: $table.newValues, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get performedAt => $composableBuilder(
      column: $table.performedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$ProfileDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tableNameValue => $composableBuilder(
      column: $table.tableNameValue, builder: (column) => column);

  GeneratedColumn<int> get recordId =>
      $composableBuilder(column: $table.recordId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AuditAction, String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get oldValues =>
      $composableBuilder(column: $table.oldValues, builder: (column) => column);

  GeneratedColumn<String> get newValues =>
      $composableBuilder(column: $table.newValues, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecordStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get performedAt => $composableBuilder(
      column: $table.performedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);
}

class $$AuditLogsTableTableManager extends RootTableManager<
    _$ProfileDatabase,
    $AuditLogsTable,
    AuditLog,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (AuditLog, BaseReferences<_$ProfileDatabase, $AuditLogsTable, AuditLog>),
    AuditLog,
    PrefetchHooks Function()> {
  $$AuditLogsTableTableManager(_$ProfileDatabase db, $AuditLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> tableNameValue = const Value.absent(),
            Value<int> recordId = const Value.absent(),
            Value<AuditAction> action = const Value.absent(),
            Value<String?> oldValues = const Value.absent(),
            Value<String?> newValues = const Value.absent(),
            Value<RecordStatus> status = const Value.absent(),
            Value<DateTime> performedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              AuditLogsCompanion(
            id: id,
            tableNameValue: tableNameValue,
            recordId: recordId,
            action: action,
            oldValues: oldValues,
            newValues: newValues,
            status: status,
            performedAt: performedAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String tableNameValue,
            required int recordId,
            required AuditAction action,
            Value<String?> oldValues = const Value.absent(),
            Value<String?> newValues = const Value.absent(),
            required RecordStatus status,
            required DateTime performedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              AuditLogsCompanion.insert(
            id: id,
            tableNameValue: tableNameValue,
            recordId: recordId,
            action: action,
            oldValues: oldValues,
            newValues: newValues,
            status: status,
            performedAt: performedAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AuditLogsTableProcessedTableManager = ProcessedTableManager<
    _$ProfileDatabase,
    $AuditLogsTable,
    AuditLog,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (AuditLog, BaseReferences<_$ProfileDatabase, $AuditLogsTable, AuditLog>),
    AuditLog,
    PrefetchHooks Function()>;
typedef $$MonthlySummariesTableCreateCompanionBuilder
    = MonthlySummariesCompanion Function({
  Value<int> id,
  required String yearMonth,
  required int totalEarningsMinor,
  required double totalHours,
  required double overtimeHours,
  required int totalDeductionsMinor,
  required int netBalanceMinor,
  required String currency,
  required RecordStatus status,
  required DateTime lastUpdated,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});
typedef $$MonthlySummariesTableUpdateCompanionBuilder
    = MonthlySummariesCompanion Function({
  Value<int> id,
  Value<String> yearMonth,
  Value<int> totalEarningsMinor,
  Value<double> totalHours,
  Value<double> overtimeHours,
  Value<int> totalDeductionsMinor,
  Value<int> netBalanceMinor,
  Value<String> currency,
  Value<RecordStatus> status,
  Value<DateTime> lastUpdated,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
});

class $$MonthlySummariesTableFilterComposer
    extends Composer<_$ProfileDatabase, $MonthlySummariesTable> {
  $$MonthlySummariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get yearMonth => $composableBuilder(
      column: $table.yearMonth, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalEarningsMinor => $composableBuilder(
      column: $table.totalEarningsMinor,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalHours => $composableBuilder(
      column: $table.totalHours, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get overtimeHours => $composableBuilder(
      column: $table.overtimeHours, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalDeductionsMinor => $composableBuilder(
      column: $table.totalDeductionsMinor,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get netBalanceMinor => $composableBuilder(
      column: $table.netBalanceMinor,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecordStatus, RecordStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));
}

class $$MonthlySummariesTableOrderingComposer
    extends Composer<_$ProfileDatabase, $MonthlySummariesTable> {
  $$MonthlySummariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get yearMonth => $composableBuilder(
      column: $table.yearMonth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalEarningsMinor => $composableBuilder(
      column: $table.totalEarningsMinor,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalHours => $composableBuilder(
      column: $table.totalHours, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get overtimeHours => $composableBuilder(
      column: $table.overtimeHours,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalDeductionsMinor => $composableBuilder(
      column: $table.totalDeductionsMinor,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get netBalanceMinor => $composableBuilder(
      column: $table.netBalanceMinor,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));
}

class $$MonthlySummariesTableAnnotationComposer
    extends Composer<_$ProfileDatabase, $MonthlySummariesTable> {
  $$MonthlySummariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get yearMonth =>
      $composableBuilder(column: $table.yearMonth, builder: (column) => column);

  GeneratedColumn<int> get totalEarningsMinor => $composableBuilder(
      column: $table.totalEarningsMinor, builder: (column) => column);

  GeneratedColumn<double> get totalHours => $composableBuilder(
      column: $table.totalHours, builder: (column) => column);

  GeneratedColumn<double> get overtimeHours => $composableBuilder(
      column: $table.overtimeHours, builder: (column) => column);

  GeneratedColumn<int> get totalDeductionsMinor => $composableBuilder(
      column: $table.totalDeductionsMinor, builder: (column) => column);

  GeneratedColumn<int> get netBalanceMinor => $composableBuilder(
      column: $table.netBalanceMinor, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecordStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);
}

class $$MonthlySummariesTableTableManager extends RootTableManager<
    _$ProfileDatabase,
    $MonthlySummariesTable,
    MonthlySummary,
    $$MonthlySummariesTableFilterComposer,
    $$MonthlySummariesTableOrderingComposer,
    $$MonthlySummariesTableAnnotationComposer,
    $$MonthlySummariesTableCreateCompanionBuilder,
    $$MonthlySummariesTableUpdateCompanionBuilder,
    (
      MonthlySummary,
      BaseReferences<_$ProfileDatabase, $MonthlySummariesTable, MonthlySummary>
    ),
    MonthlySummary,
    PrefetchHooks Function()> {
  $$MonthlySummariesTableTableManager(
      _$ProfileDatabase db, $MonthlySummariesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlySummariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlySummariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonthlySummariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> yearMonth = const Value.absent(),
            Value<int> totalEarningsMinor = const Value.absent(),
            Value<double> totalHours = const Value.absent(),
            Value<double> overtimeHours = const Value.absent(),
            Value<int> totalDeductionsMinor = const Value.absent(),
            Value<int> netBalanceMinor = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<RecordStatus> status = const Value.absent(),
            Value<DateTime> lastUpdated = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              MonthlySummariesCompanion(
            id: id,
            yearMonth: yearMonth,
            totalEarningsMinor: totalEarningsMinor,
            totalHours: totalHours,
            overtimeHours: overtimeHours,
            totalDeductionsMinor: totalDeductionsMinor,
            netBalanceMinor: netBalanceMinor,
            currency: currency,
            status: status,
            lastUpdated: lastUpdated,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String yearMonth,
            required int totalEarningsMinor,
            required double totalHours,
            required double overtimeHours,
            required int totalDeductionsMinor,
            required int netBalanceMinor,
            required String currency,
            required RecordStatus status,
            required DateTime lastUpdated,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
          }) =>
              MonthlySummariesCompanion.insert(
            id: id,
            yearMonth: yearMonth,
            totalEarningsMinor: totalEarningsMinor,
            totalHours: totalHours,
            overtimeHours: overtimeHours,
            totalDeductionsMinor: totalDeductionsMinor,
            netBalanceMinor: netBalanceMinor,
            currency: currency,
            status: status,
            lastUpdated: lastUpdated,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MonthlySummariesTableProcessedTableManager = ProcessedTableManager<
    _$ProfileDatabase,
    $MonthlySummariesTable,
    MonthlySummary,
    $$MonthlySummariesTableFilterComposer,
    $$MonthlySummariesTableOrderingComposer,
    $$MonthlySummariesTableAnnotationComposer,
    $$MonthlySummariesTableCreateCompanionBuilder,
    $$MonthlySummariesTableUpdateCompanionBuilder,
    (
      MonthlySummary,
      BaseReferences<_$ProfileDatabase, $MonthlySummariesTable, MonthlySummary>
    ),
    MonthlySummary,
    PrefetchHooks Function()>;
typedef $$AppSettingsTableCreateCompanionBuilder = AppSettingsCompanion
    Function({
  required String settingKey,
  required String value,
  required RecordStatus status,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
  Value<int> rowid,
});
typedef $$AppSettingsTableUpdateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<String> settingKey,
  Value<String> value,
  Value<RecordStatus> status,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime?> archivedAt,
  Value<int> rowid,
});

class $$AppSettingsTableFilterComposer
    extends Composer<_$ProfileDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get settingKey => $composableBuilder(
      column: $table.settingKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecordStatus, RecordStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$ProfileDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get settingKey => $composableBuilder(
      column: $table.settingKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$ProfileDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get settingKey => $composableBuilder(
      column: $table.settingKey, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecordStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager extends RootTableManager<
    _$ProfileDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (
      AppSetting,
      BaseReferences<_$ProfileDatabase, $AppSettingsTable, AppSetting>
    ),
    AppSetting,
    PrefetchHooks Function()> {
  $$AppSettingsTableTableManager(_$ProfileDatabase db, $AppSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> settingKey = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<RecordStatus> status = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppSettingsCompanion(
            settingKey: settingKey,
            value: value,
            status: status,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String settingKey,
            required String value,
            required RecordStatus status,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppSettingsCompanion.insert(
            settingKey: settingKey,
            value: value,
            status: status,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            archivedAt: archivedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppSettingsTableProcessedTableManager = ProcessedTableManager<
    _$ProfileDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (
      AppSetting,
      BaseReferences<_$ProfileDatabase, $AppSettingsTable, AppSetting>
    ),
    AppSetting,
    PrefetchHooks Function()>;

class $ProfileDatabaseManager {
  final _$ProfileDatabase _db;
  $ProfileDatabaseManager(this._db);
  $$WageHistoryTableTableManager get wageHistory =>
      $$WageHistoryTableTableManager(_db, _db.wageHistory);
  $$WorkDaysTableTableManager get workDays =>
      $$WorkDaysTableTableManager(_db, _db.workDays);
  $$ShiftsTableTableManager get shifts =>
      $$ShiftsTableTableManager(_db, _db.shifts);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$AttachmentsTableTableManager get attachments =>
      $$AttachmentsTableTableManager(_db, _db.attachments);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$MonthlySummariesTableTableManager get monthlySummaries =>
      $$MonthlySummariesTableTableManager(_db, _db.monthlySummaries);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}

mixin _$WageHistoryDaoMixin on DatabaseAccessor<ProfileDatabase> {
  $WageHistoryTable get wageHistory => attachedDatabase.wageHistory;
}
mixin _$WorkDaysDaoMixin on DatabaseAccessor<ProfileDatabase> {
  $WorkDaysTable get workDays => attachedDatabase.workDays;
}
mixin _$ShiftsDaoMixin on DatabaseAccessor<ProfileDatabase> {
  $WorkDaysTable get workDays => attachedDatabase.workDays;
  $ShiftsTable get shifts => attachedDatabase.shifts;
}
mixin _$TransactionsDaoMixin on DatabaseAccessor<ProfileDatabase> {
  $WorkDaysTable get workDays => attachedDatabase.workDays;
  $TransactionsTable get transactions => attachedDatabase.transactions;
}
mixin _$AttachmentsDaoMixin on DatabaseAccessor<ProfileDatabase> {
  $AttachmentsTable get attachments => attachedDatabase.attachments;
}
mixin _$AuditLogsDaoMixin on DatabaseAccessor<ProfileDatabase> {
  $AuditLogsTable get auditLogs => attachedDatabase.auditLogs;
}
mixin _$MonthlySummariesDaoMixin on DatabaseAccessor<ProfileDatabase> {
  $MonthlySummariesTable get monthlySummaries =>
      attachedDatabase.monthlySummaries;
}
mixin _$AppSettingsDaoMixin on DatabaseAccessor<ProfileDatabase> {
  $AppSettingsTable get appSettings => attachedDatabase.appSettings;
}
