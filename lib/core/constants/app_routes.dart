class AppRoutes {
  const AppRoutes._();

  static const String root = '/';
  static const String dashboard = '/dashboard';
  static const String ledger = '/ledger';
  static const String attendanceCalendar = '/attendance';
  static const String attendanceDay = '/attendance/day';
  static const String attendanceQuickAdd = '/attendance/quick-add';
  static const String masterPinSetup = '/auth/master-pin/setup';
  static const String masterPinUnlock = '/auth/master-pin/unlock';
  static const String profileList = '/profiles';
  static const String profileCreate = '/profiles/create';
  static const String profileEdit = '/profiles/edit/:id';
  static const String settings = '/settings';
  static const String reports = '/reports';
  static const String archive = '/archive';
  static const String transactionAdd = '/transactions/add';
  static const String transactionEdit = '/transactions/edit/:id';
  static const String backup = '/backup';
  static const String auditLog = '/audit-log';
  static const String monthlySummaries = '/monthly-summaries';
  static const String more = '/more';
}
