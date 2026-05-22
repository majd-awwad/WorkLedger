import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';
import 'package:workledger/core/constants/notification_constants.dart';
import 'package:workledger/core/database/master_database.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/services/notification_service.dart';
import 'package:workledger/core/services/notification_settings.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';
import 'package:workledger/features/settings/data/app_settings_repository.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();

    if (task == NotificationConstants.dailyCheckTaskName) {
      await _runDailyCheck();
    }

    return true;
  });
}

Future<void> _runDailyCheck() async {
  final notificationService = NotificationService();
  await notificationService.initializeForBackground();
  final l10n = await notificationService.loadLocalizations();

  final masterDb = MasterDatabase();
  final activeProfile = await masterDb.profilesRegistryDao.fetchActiveProfile();
  if (activeProfile == null) {
    await masterDb.close();
    return;
  }

  final profileDb = ProfileDatabase(profileId: activeProfile.id);
  final settingsStore = NotificationSettingsStore(
    DriftAppSettingsRepository(profileDb.appSettingsDao),
  );

  var settings = await settingsStore.fetch();
  if (!settings.hasAnyEnabled) {
    await profileDb.close();
    await masterDb.close();
    return;
  }

  final now = DateTime.now();
  final todayUtc = TimeHelpers.utcDateOnly(now);

  if (settings.attendanceReminderEnabled &&
      !_sameUtcDate(settings.lastAttendanceReminderDateUtc, todayUtc)) {
    await notificationService.showAttendanceReminder(l10n);
    settings = settings.copyWith(lastAttendanceReminderDateUtc: todayUtc);
  }

  if (settings.salaryReminderEnabled &&
      now.day == settings.salaryReminderDay &&
      !_sameUtcDate(settings.lastSalaryReminderDateUtc, todayUtc)) {
    await notificationService.showSalaryReminder(l10n);
    settings = settings.copyWith(lastSalaryReminderDateUtc: todayUtc);
  }

  if (settings.missingEntriesAlertEnabled &&
      !_sameUtcDate(settings.lastMissingEntriesDateUtc, todayUtc)) {
    final missingEntries = await _isMissingEntries(profileDb, todayUtc);
    if (missingEntries) {
      await notificationService.showMissingEntriesAlert(l10n);
      settings = settings.copyWith(lastMissingEntriesDateUtc: todayUtc);
    }
  }

  if (settings.debtAlertEnabled &&
      !_sameUtcDate(settings.lastDebtAlertDateUtc, todayUtc)) {
    final hasDebt = await _hasDebt(profileDb, now);
    if (hasDebt) {
      await notificationService.showDebtAlert(l10n);
      settings = settings.copyWith(lastDebtAlertDateUtc: todayUtc);
    }
  }

  await settingsStore.save(settings);
  await profileDb.close();
  await masterDb.close();
}

bool _sameUtcDate(DateTime? left, DateTime right) {
  if (left == null) {
    return false;
  }

  final leftDate = TimeHelpers.utcDateOnly(left);
  return leftDate.isAtSameMomentAs(TimeHelpers.utcDateOnly(right));
}

Future<bool> _isMissingEntries(ProfileDatabase db, DateTime todayUtc) async {
  final yesterday = todayUtc.subtract(const Duration(days: 1));
  final todayEntry = await db.workDaysDao.fetchByDate(todayUtc);
  final yesterdayEntry = await db.workDaysDao.fetchByDate(yesterday);
  return todayEntry == null && yesterdayEntry == null;
}

Future<bool> _hasDebt(ProfileDatabase db, DateTime now) async {
  final start = DateTime.utc(now.year, now.month, 1);
  final endExclusive = now.month == 12
      ? DateTime.utc(now.year + 1, 1, 1)
      : DateTime.utc(now.year, now.month + 1, 1);
  final end = endExclusive.subtract(const Duration(microseconds: 1));

  final transactions = await db.transactionsDao.fetchByDateRange(start, end);
  if (transactions.isEmpty) {
    return false;
  }

  final summaries = BalanceCalculator().calculateByCurrency(
    transactions
        .map(
          (transaction) => BalanceLineItem(
            type: transaction.type,
            amountMinor: transaction.amountMinor,
            currency: transaction.currency,
          ),
        )
        .toList(),
  );

  return summaries.values.any((summary) => summary.netBalanceMinor < 0);
}
