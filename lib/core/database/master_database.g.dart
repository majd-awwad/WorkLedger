// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_database.dart';

// ignore_for_file: type=lint
class $ProfilesRegistryTable extends ProfilesRegistry
    with TableInfo<$ProfilesRegistryTable, ProfilesRegistryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesRegistryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _fullNameMeta =
      const VerificationMeta('fullName');
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
      'full_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _photoPathMeta =
      const VerificationMeta('photoPath');
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
      'photo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _pinHashMeta =
      const VerificationMeta('pinHash');
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
      'pin_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _biometricEnabledMeta =
      const VerificationMeta('biometricEnabled');
  @override
  late final GeneratedColumn<bool> biometricEnabled = GeneratedColumn<bool>(
      'biometric_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("biometric_enabled" IN (0, 1))'));
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
      'active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("active" IN (0, 1))'));
  static const VerificationMeta _workingDaysPerMonthMeta =
      const VerificationMeta('workingDaysPerMonth');
  @override
  late final GeneratedColumn<int> workingDaysPerMonth = GeneratedColumn<int>(
      'working_days_per_month', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(30));
  static const VerificationMeta _standardHoursMeta =
      const VerificationMeta('standardHours');
  @override
  late final GeneratedColumn<int> standardHours = GeneratedColumn<int>(
      'standard_hours', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(8));
  static const VerificationMeta _fridayPaidMeta =
      const VerificationMeta('fridayPaid');
  @override
  late final GeneratedColumn<bool> fridayPaid = GeneratedColumn<bool>(
      'friday_paid', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("friday_paid" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _overtimeEnabledMeta =
      const VerificationMeta('overtimeEnabled');
  @override
  late final GeneratedColumn<bool> overtimeEnabled = GeneratedColumn<bool>(
      'overtime_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("overtime_enabled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _overtimeRatePercentMeta =
      const VerificationMeta('overtimeRatePercent');
  @override
  late final GeneratedColumn<int> overtimeRatePercent = GeneratedColumn<int>(
      'overtime_rate_percent', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(150));
  static const VerificationMeta _defaultCurrencyMeta =
      const VerificationMeta('defaultCurrency');
  @override
  late final GeneratedColumn<String> defaultCurrency = GeneratedColumn<String>(
      'default_currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ILS'));
  static const VerificationMeta _joinDateMeta =
      const VerificationMeta('joinDate');
  @override
  late final GeneratedColumn<DateTime> joinDate = GeneratedColumn<DateTime>(
      'join_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _paidVacationMeta =
      const VerificationMeta('paidVacation');
  @override
  late final GeneratedColumn<bool> paidVacation = GeneratedColumn<bool>(
      'paid_vacation', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("paid_vacation" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _paidSickMeta =
      const VerificationMeta('paidSick');
  @override
  late final GeneratedColumn<bool> paidSick = GeneratedColumn<bool>(
      'paid_sick', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("paid_sick" IN (0, 1))'),
      defaultValue: const Constant(true));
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
  @override
  List<GeneratedColumn> get $columns => [
        id,
        fullName,
        photoPath,
        pinHash,
        biometricEnabled,
        active,
        workingDaysPerMonth,
        standardHours,
        fridayPaid,
        overtimeEnabled,
        overtimeRatePercent,
        defaultCurrency,
        joinDate,
        paidVacation,
        paidSick,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles_registry';
  @override
  VerificationContext validateIntegrity(
      Insertable<ProfilesRegistryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('full_name')) {
      context.handle(_fullNameMeta,
          fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta));
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(_photoPathMeta,
          photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta));
    }
    if (data.containsKey('pin_hash')) {
      context.handle(_pinHashMeta,
          pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta));
    } else if (isInserting) {
      context.missing(_pinHashMeta);
    }
    if (data.containsKey('biometric_enabled')) {
      context.handle(
          _biometricEnabledMeta,
          biometricEnabled.isAcceptableOrUnknown(
              data['biometric_enabled']!, _biometricEnabledMeta));
    } else if (isInserting) {
      context.missing(_biometricEnabledMeta);
    }
    if (data.containsKey('active')) {
      context.handle(_activeMeta,
          active.isAcceptableOrUnknown(data['active']!, _activeMeta));
    } else if (isInserting) {
      context.missing(_activeMeta);
    }
    if (data.containsKey('working_days_per_month')) {
      context.handle(
          _workingDaysPerMonthMeta,
          workingDaysPerMonth.isAcceptableOrUnknown(
              data['working_days_per_month']!, _workingDaysPerMonthMeta));
    }
    if (data.containsKey('standard_hours')) {
      context.handle(
          _standardHoursMeta,
          standardHours.isAcceptableOrUnknown(
              data['standard_hours']!, _standardHoursMeta));
    }
    if (data.containsKey('friday_paid')) {
      context.handle(
          _fridayPaidMeta,
          fridayPaid.isAcceptableOrUnknown(
              data['friday_paid']!, _fridayPaidMeta));
    }
    if (data.containsKey('overtime_enabled')) {
      context.handle(
          _overtimeEnabledMeta,
          overtimeEnabled.isAcceptableOrUnknown(
              data['overtime_enabled']!, _overtimeEnabledMeta));
    }
    if (data.containsKey('overtime_rate_percent')) {
      context.handle(
          _overtimeRatePercentMeta,
          overtimeRatePercent.isAcceptableOrUnknown(
              data['overtime_rate_percent']!, _overtimeRatePercentMeta));
    }
    if (data.containsKey('default_currency')) {
      context.handle(
          _defaultCurrencyMeta,
          defaultCurrency.isAcceptableOrUnknown(
              data['default_currency']!, _defaultCurrencyMeta));
    }
    if (data.containsKey('join_date')) {
      context.handle(_joinDateMeta,
          joinDate.isAcceptableOrUnknown(data['join_date']!, _joinDateMeta));
    }
    if (data.containsKey('paid_vacation')) {
      context.handle(
          _paidVacationMeta,
          paidVacation.isAcceptableOrUnknown(
              data['paid_vacation']!, _paidVacationMeta));
    }
    if (data.containsKey('paid_sick')) {
      context.handle(_paidSickMeta,
          paidSick.isAcceptableOrUnknown(data['paid_sick']!, _paidSickMeta));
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfilesRegistryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfilesRegistryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      fullName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}full_name'])!,
      photoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_path']),
      pinHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_hash'])!,
      biometricEnabled: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}biometric_enabled'])!,
      active: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}active'])!,
      workingDaysPerMonth: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}working_days_per_month'])!,
      standardHours: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}standard_hours'])!,
      fridayPaid: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}friday_paid'])!,
      overtimeEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}overtime_enabled'])!,
      overtimeRatePercent: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}overtime_rate_percent'])!,
      defaultCurrency: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}default_currency'])!,
      joinDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}join_date']),
      paidVacation: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}paid_vacation'])!,
      paidSick: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}paid_sick'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ProfilesRegistryTable createAlias(String alias) {
    return $ProfilesRegistryTable(attachedDatabase, alias);
  }
}

class ProfilesRegistryData extends DataClass
    implements Insertable<ProfilesRegistryData> {
  final int id;
  final String fullName;
  final String? photoPath;
  final String pinHash;
  final bool biometricEnabled;
  final bool active;
  final int workingDaysPerMonth;
  final int standardHours;
  final bool fridayPaid;
  final bool overtimeEnabled;
  final int overtimeRatePercent;
  final String defaultCurrency;
  final DateTime? joinDate;
  final bool paidVacation;
  final bool paidSick;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ProfilesRegistryData(
      {required this.id,
      required this.fullName,
      this.photoPath,
      required this.pinHash,
      required this.biometricEnabled,
      required this.active,
      required this.workingDaysPerMonth,
      required this.standardHours,
      required this.fridayPaid,
      required this.overtimeEnabled,
      required this.overtimeRatePercent,
      required this.defaultCurrency,
      this.joinDate,
      required this.paidVacation,
      required this.paidSick,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['pin_hash'] = Variable<String>(pinHash);
    map['biometric_enabled'] = Variable<bool>(biometricEnabled);
    map['active'] = Variable<bool>(active);
    map['working_days_per_month'] = Variable<int>(workingDaysPerMonth);
    map['standard_hours'] = Variable<int>(standardHours);
    map['friday_paid'] = Variable<bool>(fridayPaid);
    map['overtime_enabled'] = Variable<bool>(overtimeEnabled);
    map['overtime_rate_percent'] = Variable<int>(overtimeRatePercent);
    map['default_currency'] = Variable<String>(defaultCurrency);
    if (!nullToAbsent || joinDate != null) {
      map['join_date'] = Variable<DateTime>(joinDate);
    }
    map['paid_vacation'] = Variable<bool>(paidVacation);
    map['paid_sick'] = Variable<bool>(paidSick);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProfilesRegistryCompanion toCompanion(bool nullToAbsent) {
    return ProfilesRegistryCompanion(
      id: Value(id),
      fullName: Value(fullName),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      pinHash: Value(pinHash),
      biometricEnabled: Value(biometricEnabled),
      active: Value(active),
      workingDaysPerMonth: Value(workingDaysPerMonth),
      standardHours: Value(standardHours),
      fridayPaid: Value(fridayPaid),
      overtimeEnabled: Value(overtimeEnabled),
      overtimeRatePercent: Value(overtimeRatePercent),
      defaultCurrency: Value(defaultCurrency),
      joinDate: joinDate == null && nullToAbsent
          ? const Value.absent()
          : Value(joinDate),
      paidVacation: Value(paidVacation),
      paidSick: Value(paidSick),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProfilesRegistryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfilesRegistryData(
      id: serializer.fromJson<int>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      pinHash: serializer.fromJson<String>(json['pinHash']),
      biometricEnabled: serializer.fromJson<bool>(json['biometricEnabled']),
      active: serializer.fromJson<bool>(json['active']),
      workingDaysPerMonth:
          serializer.fromJson<int>(json['workingDaysPerMonth']),
      standardHours: serializer.fromJson<int>(json['standardHours']),
      fridayPaid: serializer.fromJson<bool>(json['fridayPaid']),
      overtimeEnabled: serializer.fromJson<bool>(json['overtimeEnabled']),
      overtimeRatePercent:
          serializer.fromJson<int>(json['overtimeRatePercent']),
      defaultCurrency: serializer.fromJson<String>(json['defaultCurrency']),
      joinDate: serializer.fromJson<DateTime?>(json['joinDate']),
      paidVacation: serializer.fromJson<bool>(json['paidVacation']),
      paidSick: serializer.fromJson<bool>(json['paidSick']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fullName': serializer.toJson<String>(fullName),
      'photoPath': serializer.toJson<String?>(photoPath),
      'pinHash': serializer.toJson<String>(pinHash),
      'biometricEnabled': serializer.toJson<bool>(biometricEnabled),
      'active': serializer.toJson<bool>(active),
      'workingDaysPerMonth': serializer.toJson<int>(workingDaysPerMonth),
      'standardHours': serializer.toJson<int>(standardHours),
      'fridayPaid': serializer.toJson<bool>(fridayPaid),
      'overtimeEnabled': serializer.toJson<bool>(overtimeEnabled),
      'overtimeRatePercent': serializer.toJson<int>(overtimeRatePercent),
      'defaultCurrency': serializer.toJson<String>(defaultCurrency),
      'joinDate': serializer.toJson<DateTime?>(joinDate),
      'paidVacation': serializer.toJson<bool>(paidVacation),
      'paidSick': serializer.toJson<bool>(paidSick),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProfilesRegistryData copyWith(
          {int? id,
          String? fullName,
          Value<String?> photoPath = const Value.absent(),
          String? pinHash,
          bool? biometricEnabled,
          bool? active,
          int? workingDaysPerMonth,
          int? standardHours,
          bool? fridayPaid,
          bool? overtimeEnabled,
          int? overtimeRatePercent,
          String? defaultCurrency,
          Value<DateTime?> joinDate = const Value.absent(),
          bool? paidVacation,
          bool? paidSick,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      ProfilesRegistryData(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        photoPath: photoPath.present ? photoPath.value : this.photoPath,
        pinHash: pinHash ?? this.pinHash,
        biometricEnabled: biometricEnabled ?? this.biometricEnabled,
        active: active ?? this.active,
        workingDaysPerMonth: workingDaysPerMonth ?? this.workingDaysPerMonth,
        standardHours: standardHours ?? this.standardHours,
        fridayPaid: fridayPaid ?? this.fridayPaid,
        overtimeEnabled: overtimeEnabled ?? this.overtimeEnabled,
        overtimeRatePercent: overtimeRatePercent ?? this.overtimeRatePercent,
        defaultCurrency: defaultCurrency ?? this.defaultCurrency,
        joinDate: joinDate.present ? joinDate.value : this.joinDate,
        paidVacation: paidVacation ?? this.paidVacation,
        paidSick: paidSick ?? this.paidSick,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  ProfilesRegistryData copyWithCompanion(ProfilesRegistryCompanion data) {
    return ProfilesRegistryData(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      biometricEnabled: data.biometricEnabled.present
          ? data.biometricEnabled.value
          : this.biometricEnabled,
      active: data.active.present ? data.active.value : this.active,
      workingDaysPerMonth: data.workingDaysPerMonth.present
          ? data.workingDaysPerMonth.value
          : this.workingDaysPerMonth,
      standardHours: data.standardHours.present
          ? data.standardHours.value
          : this.standardHours,
      fridayPaid:
          data.fridayPaid.present ? data.fridayPaid.value : this.fridayPaid,
      overtimeEnabled: data.overtimeEnabled.present
          ? data.overtimeEnabled.value
          : this.overtimeEnabled,
      overtimeRatePercent: data.overtimeRatePercent.present
          ? data.overtimeRatePercent.value
          : this.overtimeRatePercent,
      defaultCurrency: data.defaultCurrency.present
          ? data.defaultCurrency.value
          : this.defaultCurrency,
      joinDate: data.joinDate.present ? data.joinDate.value : this.joinDate,
      paidVacation: data.paidVacation.present
          ? data.paidVacation.value
          : this.paidVacation,
      paidSick: data.paidSick.present ? data.paidSick.value : this.paidSick,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesRegistryData(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('photoPath: $photoPath, ')
          ..write('pinHash: $pinHash, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('active: $active, ')
          ..write('workingDaysPerMonth: $workingDaysPerMonth, ')
          ..write('standardHours: $standardHours, ')
          ..write('fridayPaid: $fridayPaid, ')
          ..write('overtimeEnabled: $overtimeEnabled, ')
          ..write('overtimeRatePercent: $overtimeRatePercent, ')
          ..write('defaultCurrency: $defaultCurrency, ')
          ..write('joinDate: $joinDate, ')
          ..write('paidVacation: $paidVacation, ')
          ..write('paidSick: $paidSick, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      fullName,
      photoPath,
      pinHash,
      biometricEnabled,
      active,
      workingDaysPerMonth,
      standardHours,
      fridayPaid,
      overtimeEnabled,
      overtimeRatePercent,
      defaultCurrency,
      joinDate,
      paidVacation,
      paidSick,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfilesRegistryData &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.photoPath == this.photoPath &&
          other.pinHash == this.pinHash &&
          other.biometricEnabled == this.biometricEnabled &&
          other.active == this.active &&
          other.workingDaysPerMonth == this.workingDaysPerMonth &&
          other.standardHours == this.standardHours &&
          other.fridayPaid == this.fridayPaid &&
          other.overtimeEnabled == this.overtimeEnabled &&
          other.overtimeRatePercent == this.overtimeRatePercent &&
          other.defaultCurrency == this.defaultCurrency &&
          other.joinDate == this.joinDate &&
          other.paidVacation == this.paidVacation &&
          other.paidSick == this.paidSick &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProfilesRegistryCompanion extends UpdateCompanion<ProfilesRegistryData> {
  final Value<int> id;
  final Value<String> fullName;
  final Value<String?> photoPath;
  final Value<String> pinHash;
  final Value<bool> biometricEnabled;
  final Value<bool> active;
  final Value<int> workingDaysPerMonth;
  final Value<int> standardHours;
  final Value<bool> fridayPaid;
  final Value<bool> overtimeEnabled;
  final Value<int> overtimeRatePercent;
  final Value<String> defaultCurrency;
  final Value<DateTime?> joinDate;
  final Value<bool> paidVacation;
  final Value<bool> paidSick;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ProfilesRegistryCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.active = const Value.absent(),
    this.workingDaysPerMonth = const Value.absent(),
    this.standardHours = const Value.absent(),
    this.fridayPaid = const Value.absent(),
    this.overtimeEnabled = const Value.absent(),
    this.overtimeRatePercent = const Value.absent(),
    this.defaultCurrency = const Value.absent(),
    this.joinDate = const Value.absent(),
    this.paidVacation = const Value.absent(),
    this.paidSick = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProfilesRegistryCompanion.insert({
    this.id = const Value.absent(),
    required String fullName,
    this.photoPath = const Value.absent(),
    required String pinHash,
    required bool biometricEnabled,
    required bool active,
    this.workingDaysPerMonth = const Value.absent(),
    this.standardHours = const Value.absent(),
    this.fridayPaid = const Value.absent(),
    this.overtimeEnabled = const Value.absent(),
    this.overtimeRatePercent = const Value.absent(),
    this.defaultCurrency = const Value.absent(),
    this.joinDate = const Value.absent(),
    this.paidVacation = const Value.absent(),
    this.paidSick = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : fullName = Value(fullName),
        pinHash = Value(pinHash),
        biometricEnabled = Value(biometricEnabled),
        active = Value(active),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<ProfilesRegistryData> custom({
    Expression<int>? id,
    Expression<String>? fullName,
    Expression<String>? photoPath,
    Expression<String>? pinHash,
    Expression<bool>? biometricEnabled,
    Expression<bool>? active,
    Expression<int>? workingDaysPerMonth,
    Expression<int>? standardHours,
    Expression<bool>? fridayPaid,
    Expression<bool>? overtimeEnabled,
    Expression<int>? overtimeRatePercent,
    Expression<String>? defaultCurrency,
    Expression<DateTime>? joinDate,
    Expression<bool>? paidVacation,
    Expression<bool>? paidSick,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (photoPath != null) 'photo_path': photoPath,
      if (pinHash != null) 'pin_hash': pinHash,
      if (biometricEnabled != null) 'biometric_enabled': biometricEnabled,
      if (active != null) 'active': active,
      if (workingDaysPerMonth != null)
        'working_days_per_month': workingDaysPerMonth,
      if (standardHours != null) 'standard_hours': standardHours,
      if (fridayPaid != null) 'friday_paid': fridayPaid,
      if (overtimeEnabled != null) 'overtime_enabled': overtimeEnabled,
      if (overtimeRatePercent != null)
        'overtime_rate_percent': overtimeRatePercent,
      if (defaultCurrency != null) 'default_currency': defaultCurrency,
      if (joinDate != null) 'join_date': joinDate,
      if (paidVacation != null) 'paid_vacation': paidVacation,
      if (paidSick != null) 'paid_sick': paidSick,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProfilesRegistryCompanion copyWith(
      {Value<int>? id,
      Value<String>? fullName,
      Value<String?>? photoPath,
      Value<String>? pinHash,
      Value<bool>? biometricEnabled,
      Value<bool>? active,
      Value<int>? workingDaysPerMonth,
      Value<int>? standardHours,
      Value<bool>? fridayPaid,
      Value<bool>? overtimeEnabled,
      Value<int>? overtimeRatePercent,
      Value<String>? defaultCurrency,
      Value<DateTime?>? joinDate,
      Value<bool>? paidVacation,
      Value<bool>? paidSick,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return ProfilesRegistryCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      photoPath: photoPath ?? this.photoPath,
      pinHash: pinHash ?? this.pinHash,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      active: active ?? this.active,
      workingDaysPerMonth: workingDaysPerMonth ?? this.workingDaysPerMonth,
      standardHours: standardHours ?? this.standardHours,
      fridayPaid: fridayPaid ?? this.fridayPaid,
      overtimeEnabled: overtimeEnabled ?? this.overtimeEnabled,
      overtimeRatePercent: overtimeRatePercent ?? this.overtimeRatePercent,
      defaultCurrency: defaultCurrency ?? this.defaultCurrency,
      joinDate: joinDate ?? this.joinDate,
      paidVacation: paidVacation ?? this.paidVacation,
      paidSick: paidSick ?? this.paidSick,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (biometricEnabled.present) {
      map['biometric_enabled'] = Variable<bool>(biometricEnabled.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (workingDaysPerMonth.present) {
      map['working_days_per_month'] = Variable<int>(workingDaysPerMonth.value);
    }
    if (standardHours.present) {
      map['standard_hours'] = Variable<int>(standardHours.value);
    }
    if (fridayPaid.present) {
      map['friday_paid'] = Variable<bool>(fridayPaid.value);
    }
    if (overtimeEnabled.present) {
      map['overtime_enabled'] = Variable<bool>(overtimeEnabled.value);
    }
    if (overtimeRatePercent.present) {
      map['overtime_rate_percent'] = Variable<int>(overtimeRatePercent.value);
    }
    if (defaultCurrency.present) {
      map['default_currency'] = Variable<String>(defaultCurrency.value);
    }
    if (joinDate.present) {
      map['join_date'] = Variable<DateTime>(joinDate.value);
    }
    if (paidVacation.present) {
      map['paid_vacation'] = Variable<bool>(paidVacation.value);
    }
    if (paidSick.present) {
      map['paid_sick'] = Variable<bool>(paidSick.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesRegistryCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('photoPath: $photoPath, ')
          ..write('pinHash: $pinHash, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('active: $active, ')
          ..write('workingDaysPerMonth: $workingDaysPerMonth, ')
          ..write('standardHours: $standardHours, ')
          ..write('fridayPaid: $fridayPaid, ')
          ..write('overtimeEnabled: $overtimeEnabled, ')
          ..write('overtimeRatePercent: $overtimeRatePercent, ')
          ..write('defaultCurrency: $defaultCurrency, ')
          ..write('joinDate: $joinDate, ')
          ..write('paidVacation: $paidVacation, ')
          ..write('paidSick: $paidSick, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$MasterDatabase extends GeneratedDatabase {
  _$MasterDatabase(QueryExecutor e) : super(e);
  $MasterDatabaseManager get managers => $MasterDatabaseManager(this);
  late final $ProfilesRegistryTable profilesRegistry =
      $ProfilesRegistryTable(this);
  late final Index idxProfilesRegistryActive = Index(
      'idx_profiles_registry_active',
      'CREATE INDEX idx_profiles_registry_active ON profiles_registry (active)');
  late final ProfilesRegistryDao profilesRegistryDao =
      ProfilesRegistryDao(this as MasterDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [profilesRegistry, idxProfilesRegistryActive];
}

typedef $$ProfilesRegistryTableCreateCompanionBuilder
    = ProfilesRegistryCompanion Function({
  Value<int> id,
  required String fullName,
  Value<String?> photoPath,
  required String pinHash,
  required bool biometricEnabled,
  required bool active,
  Value<int> workingDaysPerMonth,
  Value<int> standardHours,
  Value<bool> fridayPaid,
  Value<bool> overtimeEnabled,
  Value<int> overtimeRatePercent,
  Value<String> defaultCurrency,
  Value<DateTime?> joinDate,
  Value<bool> paidVacation,
  Value<bool> paidSick,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$ProfilesRegistryTableUpdateCompanionBuilder
    = ProfilesRegistryCompanion Function({
  Value<int> id,
  Value<String> fullName,
  Value<String?> photoPath,
  Value<String> pinHash,
  Value<bool> biometricEnabled,
  Value<bool> active,
  Value<int> workingDaysPerMonth,
  Value<int> standardHours,
  Value<bool> fridayPaid,
  Value<bool> overtimeEnabled,
  Value<int> overtimeRatePercent,
  Value<String> defaultCurrency,
  Value<DateTime?> joinDate,
  Value<bool> paidVacation,
  Value<bool> paidSick,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$ProfilesRegistryTableFilterComposer
    extends Composer<_$MasterDatabase, $ProfilesRegistryTable> {
  $$ProfilesRegistryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get biometricEnabled => $composableBuilder(
      column: $table.biometricEnabled,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get active => $composableBuilder(
      column: $table.active, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get workingDaysPerMonth => $composableBuilder(
      column: $table.workingDaysPerMonth,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get standardHours => $composableBuilder(
      column: $table.standardHours, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get fridayPaid => $composableBuilder(
      column: $table.fridayPaid, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get overtimeEnabled => $composableBuilder(
      column: $table.overtimeEnabled,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get overtimeRatePercent => $composableBuilder(
      column: $table.overtimeRatePercent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get defaultCurrency => $composableBuilder(
      column: $table.defaultCurrency,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get joinDate => $composableBuilder(
      column: $table.joinDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get paidVacation => $composableBuilder(
      column: $table.paidVacation, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get paidSick => $composableBuilder(
      column: $table.paidSick, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$ProfilesRegistryTableOrderingComposer
    extends Composer<_$MasterDatabase, $ProfilesRegistryTable> {
  $$ProfilesRegistryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get biometricEnabled => $composableBuilder(
      column: $table.biometricEnabled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get active => $composableBuilder(
      column: $table.active, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get workingDaysPerMonth => $composableBuilder(
      column: $table.workingDaysPerMonth,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get standardHours => $composableBuilder(
      column: $table.standardHours,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get fridayPaid => $composableBuilder(
      column: $table.fridayPaid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get overtimeEnabled => $composableBuilder(
      column: $table.overtimeEnabled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get overtimeRatePercent => $composableBuilder(
      column: $table.overtimeRatePercent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get defaultCurrency => $composableBuilder(
      column: $table.defaultCurrency,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get joinDate => $composableBuilder(
      column: $table.joinDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get paidVacation => $composableBuilder(
      column: $table.paidVacation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get paidSick => $composableBuilder(
      column: $table.paidSick, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$ProfilesRegistryTableAnnotationComposer
    extends Composer<_$MasterDatabase, $ProfilesRegistryTable> {
  $$ProfilesRegistryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<bool> get biometricEnabled => $composableBuilder(
      column: $table.biometricEnabled, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get workingDaysPerMonth => $composableBuilder(
      column: $table.workingDaysPerMonth, builder: (column) => column);

  GeneratedColumn<int> get standardHours => $composableBuilder(
      column: $table.standardHours, builder: (column) => column);

  GeneratedColumn<bool> get fridayPaid => $composableBuilder(
      column: $table.fridayPaid, builder: (column) => column);

  GeneratedColumn<bool> get overtimeEnabled => $composableBuilder(
      column: $table.overtimeEnabled, builder: (column) => column);

  GeneratedColumn<int> get overtimeRatePercent => $composableBuilder(
      column: $table.overtimeRatePercent, builder: (column) => column);

  GeneratedColumn<String> get defaultCurrency => $composableBuilder(
      column: $table.defaultCurrency, builder: (column) => column);

  GeneratedColumn<DateTime> get joinDate =>
      $composableBuilder(column: $table.joinDate, builder: (column) => column);

  GeneratedColumn<bool> get paidVacation => $composableBuilder(
      column: $table.paidVacation, builder: (column) => column);

  GeneratedColumn<bool> get paidSick =>
      $composableBuilder(column: $table.paidSick, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProfilesRegistryTableTableManager extends RootTableManager<
    _$MasterDatabase,
    $ProfilesRegistryTable,
    ProfilesRegistryData,
    $$ProfilesRegistryTableFilterComposer,
    $$ProfilesRegistryTableOrderingComposer,
    $$ProfilesRegistryTableAnnotationComposer,
    $$ProfilesRegistryTableCreateCompanionBuilder,
    $$ProfilesRegistryTableUpdateCompanionBuilder,
    (
      ProfilesRegistryData,
      BaseReferences<_$MasterDatabase, $ProfilesRegistryTable,
          ProfilesRegistryData>
    ),
    ProfilesRegistryData,
    PrefetchHooks Function()> {
  $$ProfilesRegistryTableTableManager(
      _$MasterDatabase db, $ProfilesRegistryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesRegistryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesRegistryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesRegistryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> fullName = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<String> pinHash = const Value.absent(),
            Value<bool> biometricEnabled = const Value.absent(),
            Value<bool> active = const Value.absent(),
            Value<int> workingDaysPerMonth = const Value.absent(),
            Value<int> standardHours = const Value.absent(),
            Value<bool> fridayPaid = const Value.absent(),
            Value<bool> overtimeEnabled = const Value.absent(),
            Value<int> overtimeRatePercent = const Value.absent(),
            Value<String> defaultCurrency = const Value.absent(),
            Value<DateTime?> joinDate = const Value.absent(),
            Value<bool> paidVacation = const Value.absent(),
            Value<bool> paidSick = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              ProfilesRegistryCompanion(
            id: id,
            fullName: fullName,
            photoPath: photoPath,
            pinHash: pinHash,
            biometricEnabled: biometricEnabled,
            active: active,
            workingDaysPerMonth: workingDaysPerMonth,
            standardHours: standardHours,
            fridayPaid: fridayPaid,
            overtimeEnabled: overtimeEnabled,
            overtimeRatePercent: overtimeRatePercent,
            defaultCurrency: defaultCurrency,
            joinDate: joinDate,
            paidVacation: paidVacation,
            paidSick: paidSick,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String fullName,
            Value<String?> photoPath = const Value.absent(),
            required String pinHash,
            required bool biometricEnabled,
            required bool active,
            Value<int> workingDaysPerMonth = const Value.absent(),
            Value<int> standardHours = const Value.absent(),
            Value<bool> fridayPaid = const Value.absent(),
            Value<bool> overtimeEnabled = const Value.absent(),
            Value<int> overtimeRatePercent = const Value.absent(),
            Value<String> defaultCurrency = const Value.absent(),
            Value<DateTime?> joinDate = const Value.absent(),
            Value<bool> paidVacation = const Value.absent(),
            Value<bool> paidSick = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
          }) =>
              ProfilesRegistryCompanion.insert(
            id: id,
            fullName: fullName,
            photoPath: photoPath,
            pinHash: pinHash,
            biometricEnabled: biometricEnabled,
            active: active,
            workingDaysPerMonth: workingDaysPerMonth,
            standardHours: standardHours,
            fridayPaid: fridayPaid,
            overtimeEnabled: overtimeEnabled,
            overtimeRatePercent: overtimeRatePercent,
            defaultCurrency: defaultCurrency,
            joinDate: joinDate,
            paidVacation: paidVacation,
            paidSick: paidSick,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ProfilesRegistryTableProcessedTableManager = ProcessedTableManager<
    _$MasterDatabase,
    $ProfilesRegistryTable,
    ProfilesRegistryData,
    $$ProfilesRegistryTableFilterComposer,
    $$ProfilesRegistryTableOrderingComposer,
    $$ProfilesRegistryTableAnnotationComposer,
    $$ProfilesRegistryTableCreateCompanionBuilder,
    $$ProfilesRegistryTableUpdateCompanionBuilder,
    (
      ProfilesRegistryData,
      BaseReferences<_$MasterDatabase, $ProfilesRegistryTable,
          ProfilesRegistryData>
    ),
    ProfilesRegistryData,
    PrefetchHooks Function()>;

class $MasterDatabaseManager {
  final _$MasterDatabase _db;
  $MasterDatabaseManager(this._db);
  $$ProfilesRegistryTableTableManager get profilesRegistry =>
      $$ProfilesRegistryTableTableManager(_db, _db.profilesRegistry);
}

mixin _$ProfilesRegistryDaoMixin on DatabaseAccessor<MasterDatabase> {
  $ProfilesRegistryTable get profilesRegistry =>
      attachedDatabase.profilesRegistry;
}
