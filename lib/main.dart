import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:workmanager/workmanager.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/core/constants/app_theme.dart';
import 'package:workledger/core/constants/theme_provider.dart';
import 'package:workledger/core/database/master_database.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/services/notification_scheduler.dart';
import 'package:workledger/core/services/notification_service.dart';
import 'package:workledger/core/services/notification_settings.dart';
import 'package:workledger/core/services/notification_task_handler.dart';
import 'package:workledger/features/auth/presentation/auth_gate_screen.dart';
import 'package:workledger/features/auth/presentation/master_pin_setup_screen.dart';
import 'package:workledger/features/auth/presentation/master_pin_unlock_screen.dart';
import 'package:workledger/features/auth/presentation/session_guard.dart';
import 'package:workledger/features/backup/presentation/backup_screen.dart';
import 'package:workledger/features/attendance/presentation/attendance_calendar_screen.dart';
import 'package:workledger/features/attendance/presentation/attendance_day_screen.dart';
import 'package:workledger/features/attendance/presentation/quick_attendance_screen.dart';
import 'package:workledger/features/dashboard/presentation/dashboard_screen.dart';
import 'package:workledger/features/finance/presentation/ledger_screen.dart';
import 'package:workledger/features/finance/presentation/transaction_screen.dart';
import 'package:workledger/features/more/presentation/more_screen.dart';
import 'package:workledger/features/profile/presentation/profile_create_screen.dart';
import 'package:workledger/features/profile/presentation/profile_edit_screen.dart';
import 'package:workledger/features/profile/presentation/profile_list_screen.dart';
import 'package:workledger/features/settings/data/app_settings_repository.dart';
import 'package:workledger/features/settings/presentation/settings_providers.dart';
import 'package:workledger/features/settings/presentation/settings_screen.dart';
import 'package:workledger/features/reports/presentation/reports_screen.dart';
import 'package:workledger/features/archive/presentation/archive_screen.dart';
import 'package:workledger/features/audit/presentation/audit_log_screen.dart';
import 'package:workledger/features/summaries/presentation/monthly_summaries_screen.dart';
import 'package:workledger/gen/app_localizations.dart';
import 'package:workledger/shared/widgets/main_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final notificationService = NotificationService();
  final initialRoute =
      await notificationService.resolveLaunchRoute() ?? AppRoutes.root;

  final router = _buildRouter(initialRoute);

  runApp(ProviderScope(child: WorkLedgerApp(router: router)));

  await notificationService.initializeForUi(
    onNotificationResponse: (response) {
      final route = notificationService.routeFromResponse(response);
      if (route != null) {
        router.go(route);
      }
    },
  );

  await Workmanager().initialize(callbackDispatcher);
  Future.microtask(_scheduleNotificationChecks);
}

class WorkLedgerApp extends ConsumerWidget {
  const WorkLedgerApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      routerConfig: router,
      locale: locale,
      themeMode: themeMode,
      supportedLocales: AppLocalizations.supportedLocales,
      localeResolutionCallback: _resolveLocale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.light(const Locale('ar')),
      darkTheme: AppTheme.dark(const Locale('ar')),
      builder: (context, child) {
        final locale = Localizations.localeOf(context);
        final mode = Theme.of(context).brightness;
        return Theme(
          data: mode == Brightness.dark
              ? AppTheme.dark(locale)
              : AppTheme.light(locale),
          child: SessionGuard(child: child ?? const SizedBox.shrink()),
        );
      },
    );
  }
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();

Page<void> _slideUpPage(Widget child) {
  return CustomTransitionPage<void>(
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(0, 0.06);
      const end = Offset.zero;
      const curve = Curves.easeInOutCubic;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      var fadeTween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(tween),
        child: FadeTransition(
          opacity: animation.drive(fadeTween),
          child: child,
        ),
      );
    },
  );
}

GoRouter _buildRouter(String initialLocation) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.root,
        builder: (context, state) => const AuthGateScreen(),
      ),
      GoRoute(
        path: AppRoutes.masterPinSetup,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MasterPinSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.masterPinUnlock,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MasterPinUnlockScreen(),
      ),
      GoRoute(
        path: AppRoutes.profileList,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const ProfileListScreen()),
      ),
      GoRoute(
        path: AppRoutes.profileCreate,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const ProfileCreateScreen()),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.attendanceCalendar,
                builder: (context, state) => const AttendanceCalendarScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.ledger,
                builder: (context, state) => const LedgerScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.more,
                builder: (context, state) => const MoreScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '${AppRoutes.attendanceDay}/:date',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(
          AttendanceDayScreen(
            date: AttendanceDayScreen.parseDate(state.pathParameters['date']),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.attendanceQuickAdd,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const QuickAttendanceScreen()),
      ),
      GoRoute(
        path: AppRoutes.profileEdit,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(
          ProfileEditScreen(
            profileId: int.parse(state.pathParameters['id'] ?? '0'),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.settings,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const SettingsScreen()),
      ),
      GoRoute(
        path: AppRoutes.reports,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const ReportsScreen()),
      ),
      GoRoute(
        path: AppRoutes.backup,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(
          BackupScreen(
            mode: state.extra == 'import' ? BackupMode.import : BackupMode.export,
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.archive,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const ArchiveScreen()),
      ),
      GoRoute(
        path: AppRoutes.transactionAdd,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const TransactionScreen()),
      ),
      GoRoute(
        path: AppRoutes.transactionEdit,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(
          TransactionScreen(
            transactionId: int.tryParse(state.pathParameters['id'] ?? ''),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.auditLog,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const AuditLogScreen()),
      ),
      GoRoute(
        path: AppRoutes.monthlySummaries,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(const MonthlySummariesScreen()),
      ),
    ],
  );
}

Future<void> _scheduleNotificationChecks() async {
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
  final settings = await settingsStore.fetch();

  await NotificationScheduler().scheduleDailyCheck(settings);

  await profileDb.close();
  await masterDb.close();
}

Locale _resolveLocale(Locale? locale, Iterable<Locale> supportedLocales) {
  if (locale == null) {
    return const Locale('ar');
  }

  for (final supported in supportedLocales) {
    if (supported.languageCode == locale.languageCode) {
      return supported;
    }
  }

  return const Locale('ar');
}
