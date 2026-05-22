import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:workledger/core/constants/app_constants.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/constants/app_settings_keys.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/settings/data/app_settings_repository.dart';

class NotificationSettings {
  const NotificationSettings({
    required this.attendanceReminderEnabled,
    required this.attendanceReminderHour,
    required this.attendanceReminderMinute,
    required this.salaryReminderEnabled,
    required this.salaryReminderDay,
    required this.debtAlertEnabled,
    required this.missingEntriesAlertEnabled,
    this.lastAttendanceReminderDateUtc,
    this.lastSalaryReminderDateUtc,
    this.lastDebtAlertDateUtc,
    this.lastMissingEntriesDateUtc,
  });

  final bool attendanceReminderEnabled;
  final int attendanceReminderHour;
  final int attendanceReminderMinute;
  final bool salaryReminderEnabled;
  final int salaryReminderDay;
  final bool debtAlertEnabled;
  final bool missingEntriesAlertEnabled;
  final DateTime? lastAttendanceReminderDateUtc;
  final DateTime? lastSalaryReminderDateUtc;
  final DateTime? lastDebtAlertDateUtc;
  final DateTime? lastMissingEntriesDateUtc;

  bool get hasAnyEnabled {
    return attendanceReminderEnabled ||
        salaryReminderEnabled ||
        debtAlertEnabled ||
        missingEntriesAlertEnabled;
  }

  NotificationSettings copyWith({
    bool? attendanceReminderEnabled,
    int? attendanceReminderHour,
    int? attendanceReminderMinute,
    bool? salaryReminderEnabled,
    int? salaryReminderDay,
    bool? debtAlertEnabled,
    bool? missingEntriesAlertEnabled,
    DateTime? lastAttendanceReminderDateUtc,
    DateTime? lastSalaryReminderDateUtc,
    DateTime? lastDebtAlertDateUtc,
    DateTime? lastMissingEntriesDateUtc,
  }) {
    return NotificationSettings(
      attendanceReminderEnabled:
          attendanceReminderEnabled ?? this.attendanceReminderEnabled,
      attendanceReminderHour:
          attendanceReminderHour ?? this.attendanceReminderHour,
      attendanceReminderMinute:
          attendanceReminderMinute ?? this.attendanceReminderMinute,
      salaryReminderEnabled:
          salaryReminderEnabled ?? this.salaryReminderEnabled,
      salaryReminderDay: salaryReminderDay ?? this.salaryReminderDay,
      debtAlertEnabled: debtAlertEnabled ?? this.debtAlertEnabled,
      missingEntriesAlertEnabled:
          missingEntriesAlertEnabled ?? this.missingEntriesAlertEnabled,
      lastAttendanceReminderDateUtc:
          lastAttendanceReminderDateUtc ?? this.lastAttendanceReminderDateUtc,
      lastSalaryReminderDateUtc:
          lastSalaryReminderDateUtc ?? this.lastSalaryReminderDateUtc,
      lastDebtAlertDateUtc:
          lastDebtAlertDateUtc ?? this.lastDebtAlertDateUtc,
      lastMissingEntriesDateUtc:
          lastMissingEntriesDateUtc ?? this.lastMissingEntriesDateUtc,
    );
  }

  Map<String, Object?> toJson() {
    return {
      'attendanceReminderEnabled': attendanceReminderEnabled,
      'attendanceReminderHour': attendanceReminderHour,
      'attendanceReminderMinute': attendanceReminderMinute,
      'salaryReminderEnabled': salaryReminderEnabled,
      'salaryReminderDay': salaryReminderDay,
      'debtAlertEnabled': debtAlertEnabled,
      'missingEntriesAlertEnabled': missingEntriesAlertEnabled,
      'lastAttendanceReminderDateUtc': lastAttendanceReminderDateUtc?.toIso8601String(),
      'lastSalaryReminderDateUtc': lastSalaryReminderDateUtc?.toIso8601String(),
      'lastDebtAlertDateUtc': lastDebtAlertDateUtc?.toIso8601String(),
      'lastMissingEntriesDateUtc': lastMissingEntriesDateUtc?.toIso8601String(),
    };
  }

  factory NotificationSettings.fromJson(Map<String, dynamic> json) {
    return NotificationSettings(
      attendanceReminderEnabled:
          json['attendanceReminderEnabled'] as bool? ?? true,
      attendanceReminderHour: json['attendanceReminderHour'] as int? ??
          AppConstants.defaultAttendanceReminderHour,
      attendanceReminderMinute: json['attendanceReminderMinute'] as int? ??
          AppConstants.defaultAttendanceReminderMinute,
      salaryReminderEnabled: json['salaryReminderEnabled'] as bool? ?? true,
      salaryReminderDay: json['salaryReminderDay'] as int? ?? 1,
      debtAlertEnabled: json['debtAlertEnabled'] as bool? ?? true,
      missingEntriesAlertEnabled:
          json['missingEntriesAlertEnabled'] as bool? ?? true,
      lastAttendanceReminderDateUtc:
          _parseDate(json['lastAttendanceReminderDateUtc'] as String?),
      lastSalaryReminderDateUtc:
          _parseDate(json['lastSalaryReminderDateUtc'] as String?),
      lastDebtAlertDateUtc:
          _parseDate(json['lastDebtAlertDateUtc'] as String?),
      lastMissingEntriesDateUtc:
          _parseDate(json['lastMissingEntriesDateUtc'] as String?),
    );
  }

  factory NotificationSettings.defaults() {
    return const NotificationSettings(
      attendanceReminderEnabled: true,
      attendanceReminderHour: AppConstants.defaultAttendanceReminderHour,
      attendanceReminderMinute: AppConstants.defaultAttendanceReminderMinute,
      salaryReminderEnabled: true,
      salaryReminderDay: 1,
      debtAlertEnabled: true,
      missingEntriesAlertEnabled: true,
      lastAttendanceReminderDateUtc: null,
      lastSalaryReminderDateUtc: null,
      lastDebtAlertDateUtc: null,
      lastMissingEntriesDateUtc: null,
    );
  }
}

class NotificationSettingsStore {
  NotificationSettingsStore(
    this._repository, {
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final AppSettingsRepository _repository;
  final DateTime Function() _now;

  Future<NotificationSettings> fetch() async {
    final entry = await _repository.fetchByKey(
      AppSettingsKeys.notificationSettings,
    );
    if (entry == null) {
      final defaults = NotificationSettings.defaults();
      await save(defaults);
      return defaults;
    }

    final decoded = jsonDecode(entry.value);
    if (decoded is! Map<String, dynamic>) {
      final defaults = NotificationSettings.defaults();
      await save(defaults);
      return defaults;
    }

    return NotificationSettings.fromJson(decoded);
  }

  Future<void> save(NotificationSettings settings) async {
    final nowUtc = TimeHelpers.toUtc(_now());
    final entry = AppSettingsCompanion.insert(
      settingKey: AppSettingsKeys.notificationSettings,
      value: jsonEncode(settings.toJson()),
      status: RecordStatus.active,
      updatedAt: nowUtc,
      deletedAt: const Value.absent(),
      archivedAt: const Value.absent(),
    );
    await _repository.upsertSetting(entry);
  }
}

DateTime? _parseDate(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return DateTime.tryParse(value);
}
