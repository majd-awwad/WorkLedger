// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'WorkLedger';

  @override
  String get appTitle => 'WorkLedger';

  @override
  String get ledgerTitle => 'Ledger';

  @override
  String get ledgerEmpty => 'No transactions yet';

  @override
  String get ledgerNoProfile => 'No active profile';

  @override
  String get ledgerLoadError => 'Unable to load ledger';

  @override
  String get ledgerSummaryTitle => 'Totals';

  @override
  String get ledgerEarnings => 'Earnings';

  @override
  String get ledgerDeductions => 'Deductions';

  @override
  String get ledgerNetBalance => 'Net balance';

  @override
  String get ledgerRunningBalance => 'Running balance';

  @override
  String get ledgerDebtAlertTitle => 'Debt alert';

  @override
  String get ledgerDebtAlertMessage => 'Net balance is negative in:';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardMonthLabel => 'This month';

  @override
  String get dashboardTotalHours => 'Total hours';

  @override
  String get dashboardOvertimeHours => 'Overtime hours';

  @override
  String get dashboardEarningsTrendTitle => 'Earnings trend';

  @override
  String get dashboardAttendanceBreakdownTitle => 'Attendance breakdown';

  @override
  String get dashboardExpenseBreakdownTitle => 'Expense categories';

  @override
  String get dashboardRecentTransactionsTitle => 'Recent transactions';

  @override
  String get dashboardNoRecentTransactions =>
      'No transactions in the last 7 days';

  @override
  String get dashboardNoData => 'No data yet';

  @override
  String get dashboardLoadError => 'Unable to load dashboard';

  @override
  String get dashboardNoProfile => 'No active profile';

  @override
  String get dashboardMissingEntriesTitle => 'Missing entries';

  @override
  String get dashboardMissingEntriesMessage =>
      'No attendance logged for the last 2 days';

  @override
  String get attendanceTypeFullTime => 'Full time';

  @override
  String get attendanceTypeHalfDay => 'Half day';

  @override
  String get attendanceTypeFreelance => 'Freelance';

  @override
  String get attendanceTypeField => 'Field';

  @override
  String get attendanceTypeVacation => 'Vacation';

  @override
  String get attendanceTypeSick => 'Sick';

  @override
  String get attendanceTypeAbsent => 'Absent';

  @override
  String get transactionTypeSalary => 'Salary';

  @override
  String get transactionTypeAdvance => 'Advance';

  @override
  String get transactionTypeBonus => 'Bonus';

  @override
  String get transactionTypeTransport => 'Transport';

  @override
  String get transactionTypeDeduction => 'Deduction';

  @override
  String get transactionTypeCustom => 'Custom';

  @override
  String get notificationChannelRemindersName => 'Reminders';

  @override
  String get notificationChannelRemindersDescription =>
      'Attendance and finance reminders';

  @override
  String get notificationAttendanceTitle => 'Attendance reminder';

  @override
  String get notificationAttendanceBody => 'Add today\'s attendance.';

  @override
  String get notificationSalaryTitle => 'Salary reminder';

  @override
  String get notificationSalaryBody => 'Record this month\'s salary payment.';

  @override
  String get notificationDebtTitle => 'Debt alert';

  @override
  String get notificationDebtBody => 'Net balance is negative this month.';

  @override
  String get notificationMissingEntriesTitle => 'Missing attendance';

  @override
  String get notificationMissingEntriesBody =>
      'No attendance logged for the last 2 days.';

  @override
  String get notificationActionAddAttendance => 'Add Today\'s Attendance';

  @override
  String get quickAddAttendanceTitle => 'Today\'s attendance';

  @override
  String get quickAddAttendanceSubtitle => 'Select the attendance type.';

  @override
  String get quickAddAttendanceNoProfile => 'No active profile';

  @override
  String get quickAddAttendanceSaved => 'Attendance added for today';

  @override
  String get quickAddAttendanceAlreadyExists =>
      'Attendance already logged for today';

  @override
  String get quickAddAttendanceLoadError => 'Unable to load attendance';

  @override
  String get quickAddAttendanceActionFailed => 'Unable to add attendance';

  @override
  String get masterPinSetupTitle => 'Set master PIN';

  @override
  String get masterPinSetupSubtitle =>
      'Create a master PIN to unlock profiles.';

  @override
  String get masterPinUnlockTitle => 'Unlock';

  @override
  String get masterPinUnlockSubtitle => 'Enter the master PIN to continue.';

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinConfirmLabel => 'Confirm PIN';

  @override
  String get pinInvalid => 'PIN must be 4-6 digits';

  @override
  String get pinMismatch => 'PINs do not match';

  @override
  String get pinLocked => 'PIN locked. Try again later.';

  @override
  String pinLockedWithTime(int seconds) {
    return 'PIN locked. Try again in ${seconds}s.';
  }

  @override
  String get pinVerifyFailed => 'Unable to verify PIN';

  @override
  String get pinSaveFailed => 'Unable to save PIN';

  @override
  String get masterPinSaved => 'Master PIN saved';

  @override
  String get continueLabel => 'Continue';

  @override
  String get unlockLabel => 'Unlock';

  @override
  String get profileListTitle => 'Profiles';

  @override
  String get profileListEmpty => 'No profiles yet';

  @override
  String get profileListLoadError => 'Unable to load profiles';

  @override
  String get profileActiveLabel => 'Active';

  @override
  String get profileCreateTitle => 'Create profile';

  @override
  String get profileCreateAction => 'Create profile';

  @override
  String get profileNameLabel => 'Full name';

  @override
  String get profileNameInvalid => 'Name is required';

  @override
  String get profilePinLabel => 'Profile PIN';

  @override
  String get profilePinConfirmLabel => 'Confirm profile PIN';

  @override
  String get profileBiometricLabel => 'Enable biometric';

  @override
  String get profileCreateSuccess => 'Profile created';

  @override
  String get profileCreateFailed => 'Unable to create profile';

  @override
  String get biometricNotSupported =>
      'Biometric authentication is not supported';

  @override
  String get biometricNotEnrolled => 'No biometrics enrolled';

  @override
  String get biometricAuthFailed => 'Biometric authentication failed';

  @override
  String get biometricPromptReason => 'Confirm to enable biometric unlock.';

  @override
  String get attendanceCalendarTitle => 'Attendance';

  @override
  String get attendanceNoProfile => 'No active profile';

  @override
  String get attendanceLoadError => 'Unable to load attendance';

  @override
  String get previousMonthLabel => 'Previous month';

  @override
  String get nextMonthLabel => 'Next month';

  @override
  String get attendanceDayTitle => 'Day details';

  @override
  String get attendanceTypeLabel => 'Attendance type';

  @override
  String get attendanceNotesLabel => 'Notes';

  @override
  String get attendanceNotesSave => 'Save notes';

  @override
  String get attendanceNotesSaved => 'Notes saved';

  @override
  String get attendanceNotesSaveFailed => 'Unable to save notes';

  @override
  String get attendanceSelectTypeFirst => 'Select attendance type first';

  @override
  String get attendanceShiftsTitle => 'Shifts';

  @override
  String get attendanceAddShift => 'Add shift';

  @override
  String get attendanceNoShifts => 'No shifts yet';

  @override
  String get attendanceShiftLoadError => 'Unable to load shifts';

  @override
  String get attendanceSaveFailed => 'Unable to save attendance';

  @override
  String get attendanceShiftLimitReached => 'Maximum shifts reached';

  @override
  String get attendanceShiftStart => 'Shift start';

  @override
  String get attendanceShiftEnd => 'Shift end';

  @override
  String get attendanceShiftBreak => 'Break';

  @override
  String get attendanceShiftBreakMinutesLabel => 'Unpaid break minutes';

  @override
  String get attendanceBreakPaidLabel => 'Paid lunch break';

  @override
  String get attendanceBreakPaidHint => 'Paid breaks count toward hours';

  @override
  String get attendanceShiftAdded => 'Shift added';

  @override
  String get attendanceShiftAddFailed => 'Unable to add shift';

  @override
  String get attendanceShiftDelete => 'Delete shift';

  @override
  String get attendanceShiftDeleteFailed => 'Unable to delete shift';

  @override
  String attendanceShiftBreakValue(int minutes) {
    return 'Unpaid break: $minutes min';
  }

  @override
  String get cancelLabel => 'Cancel';

  @override
  String get saveLabel => 'Save';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageArabic => 'Arabic';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsSecurity => 'Security';

  @override
  String get settingsChangePin => 'Change PIN';

  @override
  String get settingsBiometric => 'Biometric unlock';

  @override
  String get settingsAutoLock => 'Auto-lock timer (minutes)';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsAttendanceReminder => 'Attendance reminder';

  @override
  String get settingsSalaryReminder => 'Salary reminder';

  @override
  String get settingsDebtAlert => 'Debt alert';

  @override
  String get settingsMissingEntriesAlert => 'Missing entries alert';

  @override
  String get settingsDefaults => 'Defaults';

  @override
  String get settingsDefaultCurrency => 'Default currency';

  @override
  String get settingsStandardHours => 'Standard hours per day';

  @override
  String get settingsWorkingDays => 'Working days per month';

  @override
  String get settingsArchive => 'Archived records';

  @override
  String get settingsArchiveDescription => 'View and manage archived records';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get settingsExportBackup => 'Export backup';

  @override
  String get settingsImportBackup => 'Import backup';

  @override
  String get settingsBackupPassword => 'Backup password';

  @override
  String get settingsBackupConfirmPassword => 'Confirm backup password';

  @override
  String get profileWageTitle => 'Wage settings';

  @override
  String get profileWageType => 'Wage type';

  @override
  String get profileWageAmount => 'Wage amount';

  @override
  String get profileCurrency => 'Currency';

  @override
  String get profileJoinDate => 'Join date';

  @override
  String get profileFridayPaid => 'Count Friday as work day';

  @override
  String get profileOvertimeEnabled => 'Enable overtime';

  @override
  String get profileOvertimeRate => 'Overtime rate (%)';

  @override
  String get profilePaidVacation => 'Paid vacation';

  @override
  String get profilePaidSick => 'Paid sick leave';

  @override
  String get profileWageHistory => 'Wage history';

  @override
  String get profileEditTitle => 'Edit profile';

  @override
  String get profileEditSuccess => 'Profile updated';

  @override
  String get profileEditFailed => 'Unable to update profile';

  @override
  String get transactionAddTitle => 'Add transaction';

  @override
  String get transactionEditTitle => 'Edit transaction';

  @override
  String get transactionType => 'Type';

  @override
  String get transactionAmount => 'Amount';

  @override
  String get transactionDate => 'Date';

  @override
  String get transactionNotes => 'Notes';

  @override
  String get transactionLinkWorkDay => 'Linked to work day';

  @override
  String get transactionAddSuccess => 'Transaction added';

  @override
  String get transactionUpdateSuccess => 'Transaction updated';

  @override
  String get transactionAddFailed => 'Unable to add transaction';

  @override
  String get transactionDeleteConfirm => 'Delete this transaction?';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsType => 'Report type';

  @override
  String get reportsPeriod => 'Period';

  @override
  String get reportsGenerate => 'Generate report';

  @override
  String get reportsExportPdf => 'Export PDF';

  @override
  String get reportsExportExcel => 'Export Excel';

  @override
  String get reportsNoData => 'No data for selected period';

  @override
  String get archiveTitle => 'Archived records';

  @override
  String get archiveRestore => 'Restore';

  @override
  String get archivePermanentDelete => 'Delete permanently';

  @override
  String get archiveRestoreSuccess => 'Record restored';

  @override
  String get archiveDeleteSuccess => 'Record permanently deleted';

  @override
  String get archiveConfirmPermanentDelete =>
      'Permanently delete this record? This cannot be undone.';

  @override
  String get backupExportSuccess => 'Backup exported';

  @override
  String get backupExportFailed => 'Unable to export backup';

  @override
  String get backupImportSuccess => 'Backup restored';

  @override
  String get backupImportFailed => 'Unable to restore backup';

  @override
  String get backupPasswordMismatch => 'Passwords do not match';

  @override
  String get backupCorruptAttachment =>
      'Some attachments could not be verified';

  @override
  String get confirmLabel => 'Confirm';

  @override
  String get deleteLabel => 'Delete';

  @override
  String get moreTabTitle => 'More';

  @override
  String get moreSettingsSubtitle => 'Language, theme, security & defaults';

  @override
  String get moreReportsSubtitle => 'Generate and export reports';

  @override
  String get moreArchiveSubtitle => 'View and restore archived records';

  @override
  String get moreSwitchProfile => 'Switch profile';

  @override
  String get moreCreateProfileSubtitle => 'Add a new worker profile';
}
