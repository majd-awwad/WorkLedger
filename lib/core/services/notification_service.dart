import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/core/constants/notification_constants.dart';
import 'package:workledger/gen/app_localizations.dart';

class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  Future<void> initializeForUi({
    required void Function(NotificationResponse) onNotificationResponse,
  }) async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: onNotificationResponse,
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );

    await _requestPermissions();
    final l10n = await loadLocalizations();
    await _ensureChannels(l10n);
  }

  Future<void> initializeForBackground() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );

    await _plugin.initialize(settings);
    final l10n = await loadLocalizations();
    await _ensureChannels(l10n);
  }

  Future<String?> resolveLaunchRoute() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details?.didNotificationLaunchApp != true) {
      return null;
    }

    final response = details?.notificationResponse;
    if (response == null) {
      return null;
    }

    return routeFromResponse(response);
  }

  String? routeFromResponse(NotificationResponse response) {
    if (response.actionId == NotificationConstants.actionAddAttendance) {
      return AppRoutes.attendanceQuickAdd;
    }

    if (response.payload == AppRoutes.attendanceQuickAdd) {
      return AppRoutes.attendanceQuickAdd;
    }

    return null;
  }

  Future<void> showAttendanceReminder(AppLocalizations l10n) {
    return _plugin.show(
      NotificationConstants.attendanceReminderId,
      l10n.notificationAttendanceTitle,
      l10n.notificationAttendanceBody,
      _notificationDetails(l10n, includeQuickAddAction: true),
      payload: AppRoutes.attendanceQuickAdd,
    );
  }

  Future<void> showSalaryReminder(AppLocalizations l10n) {
    return _plugin.show(
      NotificationConstants.salaryReminderId,
      l10n.notificationSalaryTitle,
      l10n.notificationSalaryBody,
      _notificationDetails(l10n),
    );
  }

  Future<void> showDebtAlert(AppLocalizations l10n) {
    return _plugin.show(
      NotificationConstants.debtAlertId,
      l10n.notificationDebtTitle,
      l10n.notificationDebtBody,
      _notificationDetails(l10n),
    );
  }

  Future<void> showMissingEntriesAlert(AppLocalizations l10n) {
    return _plugin.show(
      NotificationConstants.missingEntriesId,
      l10n.notificationMissingEntriesTitle,
      l10n.notificationMissingEntriesBody,
      _notificationDetails(l10n),
    );
  }

  Future<AppLocalizations> loadLocalizations() {
    final locale = WidgetsBinding.instance.platformDispatcher.locale;
    return AppLocalizations.delegate.load(locale);
  }

  NotificationDetails _notificationDetails(
    AppLocalizations l10n, {
    bool includeQuickAddAction = false,
  }) {
    final actions = includeQuickAddAction
        ? [
            AndroidNotificationAction(
              NotificationConstants.actionAddAttendance,
              l10n.notificationActionAddAttendance,
              showsUserInterface: true,
            ),
          ]
        : null;

    final androidDetails = AndroidNotificationDetails(
      NotificationConstants.remindersChannelId,
      l10n.notificationChannelRemindersName,
      channelDescription: l10n.notificationChannelRemindersDescription,
      importance: Importance.high,
      priority: Priority.high,
      actions: actions,
    );

    return NotificationDetails(android: androidDetails);
  }

  Future<void> _ensureChannels(AppLocalizations l10n) async {
    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin == null) {
      return;
    }

    await androidPlugin.createNotificationChannel(
      AndroidNotificationChannel(
        NotificationConstants.remindersChannelId,
        l10n.notificationChannelRemindersName,
        description: l10n.notificationChannelRemindersDescription,
        importance: Importance.high,
      ),
    );
  }

  Future<void> _requestPermissions() async {
    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.requestNotificationsPermission();
  }
}

@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse response) {}
