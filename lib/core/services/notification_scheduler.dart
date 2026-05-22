import 'package:workmanager/workmanager.dart';
import 'package:workledger/core/constants/notification_constants.dart';
import 'package:workledger/core/services/notification_settings.dart';

class NotificationScheduler {
  Future<void> scheduleDailyCheck(NotificationSettings settings) async {
    if (!settings.hasAnyEnabled) {
      await cancelDailyCheck();
      return;
    }

    final delay = _calculateInitialDelay(settings);

    await Workmanager().registerPeriodicTask(
      NotificationConstants.dailyCheckTaskUniqueName,
      NotificationConstants.dailyCheckTaskName,
      frequency: const Duration(days: 1),
      initialDelay: delay,
      existingWorkPolicy: ExistingWorkPolicy.replace,
    );
  }

  Future<void> cancelDailyCheck() {
    return Workmanager().cancelByUniqueName(
      NotificationConstants.dailyCheckTaskUniqueName,
    );
  }

  Duration _calculateInitialDelay(NotificationSettings settings) {
    final now = DateTime.now();
    var scheduled = DateTime(
      now.year,
      now.month,
      now.day,
      settings.attendanceReminderHour,
      settings.attendanceReminderMinute,
    );

    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    return scheduled.difference(now);
  }
}
