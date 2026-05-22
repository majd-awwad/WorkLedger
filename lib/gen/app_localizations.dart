import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'WorkLedger'**
  String get appName;

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'WorkLedger'**
  String get appTitle;

  /// Ledger screen title
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get ledgerTitle;

  /// Empty ledger message
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get ledgerEmpty;

  /// No active profile message
  ///
  /// In en, this message translates to:
  /// **'No active profile'**
  String get ledgerNoProfile;

  /// Ledger load error message
  ///
  /// In en, this message translates to:
  /// **'Unable to load ledger'**
  String get ledgerLoadError;

  /// Ledger summary section title
  ///
  /// In en, this message translates to:
  /// **'Totals'**
  String get ledgerSummaryTitle;

  /// Ledger earnings label
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get ledgerEarnings;

  /// Ledger deductions label
  ///
  /// In en, this message translates to:
  /// **'Deductions'**
  String get ledgerDeductions;

  /// Ledger net balance label
  ///
  /// In en, this message translates to:
  /// **'Net balance'**
  String get ledgerNetBalance;

  /// Ledger running balance label
  ///
  /// In en, this message translates to:
  /// **'Running balance'**
  String get ledgerRunningBalance;

  /// Ledger debt alert title
  ///
  /// In en, this message translates to:
  /// **'Debt alert'**
  String get ledgerDebtAlertTitle;

  /// Ledger debt alert message
  ///
  /// In en, this message translates to:
  /// **'Net balance is negative in:'**
  String get ledgerDebtAlertMessage;

  /// Dashboard screen title
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// Dashboard current month label
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get dashboardMonthLabel;

  /// Dashboard total hours label
  ///
  /// In en, this message translates to:
  /// **'Total hours'**
  String get dashboardTotalHours;

  /// Dashboard overtime hours label
  ///
  /// In en, this message translates to:
  /// **'Overtime hours'**
  String get dashboardOvertimeHours;

  /// Dashboard earnings trend section title
  ///
  /// In en, this message translates to:
  /// **'Earnings trend'**
  String get dashboardEarningsTrendTitle;

  /// Dashboard attendance breakdown section title
  ///
  /// In en, this message translates to:
  /// **'Attendance breakdown'**
  String get dashboardAttendanceBreakdownTitle;

  /// Dashboard expense breakdown section title
  ///
  /// In en, this message translates to:
  /// **'Expense categories'**
  String get dashboardExpenseBreakdownTitle;

  /// Dashboard recent transactions section title
  ///
  /// In en, this message translates to:
  /// **'Recent transactions'**
  String get dashboardRecentTransactionsTitle;

  /// Dashboard recent transactions empty message
  ///
  /// In en, this message translates to:
  /// **'No transactions in the last 7 days'**
  String get dashboardNoRecentTransactions;

  /// Dashboard empty chart message
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get dashboardNoData;

  /// Dashboard load error message
  ///
  /// In en, this message translates to:
  /// **'Unable to load dashboard'**
  String get dashboardLoadError;

  /// Dashboard no profile message
  ///
  /// In en, this message translates to:
  /// **'No active profile'**
  String get dashboardNoProfile;

  /// Dashboard missing entries title
  ///
  /// In en, this message translates to:
  /// **'Missing entries'**
  String get dashboardMissingEntriesTitle;

  /// Dashboard missing entries message
  ///
  /// In en, this message translates to:
  /// **'No attendance logged for the last 2 days'**
  String get dashboardMissingEntriesMessage;

  /// Attendance type label for full time
  ///
  /// In en, this message translates to:
  /// **'Full time'**
  String get attendanceTypeFullTime;

  /// Attendance type label for half day
  ///
  /// In en, this message translates to:
  /// **'Half day'**
  String get attendanceTypeHalfDay;

  /// Attendance type label for freelance
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get attendanceTypeFreelance;

  /// Attendance type label for field
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get attendanceTypeField;

  /// Attendance type label for vacation
  ///
  /// In en, this message translates to:
  /// **'Vacation'**
  String get attendanceTypeVacation;

  /// Attendance type label for sick
  ///
  /// In en, this message translates to:
  /// **'Sick'**
  String get attendanceTypeSick;

  /// Attendance type label for absent
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get attendanceTypeAbsent;

  /// Transaction type label for salary
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get transactionTypeSalary;

  /// Transaction type label for advance
  ///
  /// In en, this message translates to:
  /// **'Advance'**
  String get transactionTypeAdvance;

  /// Transaction type label for bonus
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get transactionTypeBonus;

  /// Transaction type label for transport
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get transactionTypeTransport;

  /// Transaction type label for deduction
  ///
  /// In en, this message translates to:
  /// **'Deduction'**
  String get transactionTypeDeduction;

  /// Transaction type label for custom
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get transactionTypeCustom;

  /// Notification channel name for reminders
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get notificationChannelRemindersName;

  /// Notification channel description for reminders
  ///
  /// In en, this message translates to:
  /// **'Attendance and finance reminders'**
  String get notificationChannelRemindersDescription;

  /// Notification title for attendance reminder
  ///
  /// In en, this message translates to:
  /// **'Attendance reminder'**
  String get notificationAttendanceTitle;

  /// Notification body for attendance reminder
  ///
  /// In en, this message translates to:
  /// **'Add today\'s attendance.'**
  String get notificationAttendanceBody;

  /// Notification title for salary reminder
  ///
  /// In en, this message translates to:
  /// **'Salary reminder'**
  String get notificationSalaryTitle;

  /// Notification body for salary reminder
  ///
  /// In en, this message translates to:
  /// **'Record this month\'s salary payment.'**
  String get notificationSalaryBody;

  /// Notification title for debt alert
  ///
  /// In en, this message translates to:
  /// **'Debt alert'**
  String get notificationDebtTitle;

  /// Notification body for debt alert
  ///
  /// In en, this message translates to:
  /// **'Net balance is negative this month.'**
  String get notificationDebtBody;

  /// Notification title for missing attendance
  ///
  /// In en, this message translates to:
  /// **'Missing attendance'**
  String get notificationMissingEntriesTitle;

  /// Notification body for missing attendance
  ///
  /// In en, this message translates to:
  /// **'No attendance logged for the last 2 days.'**
  String get notificationMissingEntriesBody;

  /// Notification action label for quick attendance
  ///
  /// In en, this message translates to:
  /// **'Add Today\'s Attendance'**
  String get notificationActionAddAttendance;

  /// Title for the quick attendance screen
  ///
  /// In en, this message translates to:
  /// **'Today\'s attendance'**
  String get quickAddAttendanceTitle;

  /// Subtitle for the quick attendance screen
  ///
  /// In en, this message translates to:
  /// **'Select the attendance type.'**
  String get quickAddAttendanceSubtitle;

  /// Message when there is no active profile
  ///
  /// In en, this message translates to:
  /// **'No active profile'**
  String get quickAddAttendanceNoProfile;

  /// Message when quick attendance is saved
  ///
  /// In en, this message translates to:
  /// **'Attendance added for today'**
  String get quickAddAttendanceSaved;

  /// Message when attendance already exists
  ///
  /// In en, this message translates to:
  /// **'Attendance already logged for today'**
  String get quickAddAttendanceAlreadyExists;

  /// Message when quick attendance screen fails to load
  ///
  /// In en, this message translates to:
  /// **'Unable to load attendance'**
  String get quickAddAttendanceLoadError;

  /// Message when quick attendance action fails
  ///
  /// In en, this message translates to:
  /// **'Unable to add attendance'**
  String get quickAddAttendanceActionFailed;

  /// Title for master PIN setup
  ///
  /// In en, this message translates to:
  /// **'Set master PIN'**
  String get masterPinSetupTitle;

  /// Subtitle for master PIN setup
  ///
  /// In en, this message translates to:
  /// **'Create a master PIN to unlock profiles.'**
  String get masterPinSetupSubtitle;

  /// Title for master PIN unlock
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get masterPinUnlockTitle;

  /// Subtitle for master PIN unlock
  ///
  /// In en, this message translates to:
  /// **'Enter the master PIN to continue.'**
  String get masterPinUnlockSubtitle;

  /// Label for PIN input
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get pinLabel;

  /// Label for PIN confirmation
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get pinConfirmLabel;

  /// Validation error for invalid PIN
  ///
  /// In en, this message translates to:
  /// **'PIN must be 4-6 digits'**
  String get pinInvalid;

  /// Validation error when PINs do not match
  ///
  /// In en, this message translates to:
  /// **'PINs do not match'**
  String get pinMismatch;

  /// Message shown when PIN is locked
  ///
  /// In en, this message translates to:
  /// **'PIN locked. Try again later.'**
  String get pinLocked;

  /// Message shown when PIN is locked with remaining time
  ///
  /// In en, this message translates to:
  /// **'PIN locked. Try again in {seconds}s.'**
  String pinLockedWithTime(int seconds);

  /// Message shown when PIN verification fails
  ///
  /// In en, this message translates to:
  /// **'Unable to verify PIN'**
  String get pinVerifyFailed;

  /// Message shown when saving PIN fails
  ///
  /// In en, this message translates to:
  /// **'Unable to save PIN'**
  String get pinSaveFailed;

  /// Message shown after saving master PIN
  ///
  /// In en, this message translates to:
  /// **'Master PIN saved'**
  String get masterPinSaved;

  /// Label for continue button
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// Label for unlock button
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlockLabel;

  /// Title for profile list screen
  ///
  /// In en, this message translates to:
  /// **'Profiles'**
  String get profileListTitle;

  /// Empty state for profile list
  ///
  /// In en, this message translates to:
  /// **'No profiles yet'**
  String get profileListEmpty;

  /// Error message for profile list
  ///
  /// In en, this message translates to:
  /// **'Unable to load profiles'**
  String get profileListLoadError;

  /// Label for active profile
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get profileActiveLabel;

  /// Title for profile create screen
  ///
  /// In en, this message translates to:
  /// **'Create profile'**
  String get profileCreateTitle;

  /// Label for profile create action
  ///
  /// In en, this message translates to:
  /// **'Create profile'**
  String get profileCreateAction;

  /// Label for profile name
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get profileNameLabel;

  /// Validation error for profile name
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get profileNameInvalid;

  /// Label for profile PIN
  ///
  /// In en, this message translates to:
  /// **'Profile PIN'**
  String get profilePinLabel;

  /// Label for profile PIN confirmation
  ///
  /// In en, this message translates to:
  /// **'Confirm profile PIN'**
  String get profilePinConfirmLabel;

  /// Label for biometric toggle
  ///
  /// In en, this message translates to:
  /// **'Enable biometric'**
  String get profileBiometricLabel;

  /// Message shown after creating profile
  ///
  /// In en, this message translates to:
  /// **'Profile created'**
  String get profileCreateSuccess;

  /// Message shown when creating profile fails
  ///
  /// In en, this message translates to:
  /// **'Unable to create profile'**
  String get profileCreateFailed;

  /// Message when device lacks biometric support
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication is not supported'**
  String get biometricNotSupported;

  /// Message when no biometrics are enrolled
  ///
  /// In en, this message translates to:
  /// **'No biometrics enrolled'**
  String get biometricNotEnrolled;

  /// Message when biometric auth fails
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication failed'**
  String get biometricAuthFailed;

  /// Reason shown in biometric prompt
  ///
  /// In en, this message translates to:
  /// **'Confirm to enable biometric unlock.'**
  String get biometricPromptReason;

  /// Title for attendance calendar
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendanceCalendarTitle;

  /// Message when no active profile exists
  ///
  /// In en, this message translates to:
  /// **'No active profile'**
  String get attendanceNoProfile;

  /// Error message when attendance fails to load
  ///
  /// In en, this message translates to:
  /// **'Unable to load attendance'**
  String get attendanceLoadError;

  /// Tooltip for previous month button
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonthLabel;

  /// Tooltip for next month button
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonthLabel;

  /// Title for attendance day screen
  ///
  /// In en, this message translates to:
  /// **'Day details'**
  String get attendanceDayTitle;

  /// Label for attendance type section
  ///
  /// In en, this message translates to:
  /// **'Attendance type'**
  String get attendanceTypeLabel;

  /// Label for attendance notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get attendanceNotesLabel;

  /// Button label to save notes
  ///
  /// In en, this message translates to:
  /// **'Save notes'**
  String get attendanceNotesSave;

  /// Message shown when notes are saved
  ///
  /// In en, this message translates to:
  /// **'Notes saved'**
  String get attendanceNotesSaved;

  /// Message shown when notes save fails
  ///
  /// In en, this message translates to:
  /// **'Unable to save notes'**
  String get attendanceNotesSaveFailed;

  /// Message when attendance type must be selected
  ///
  /// In en, this message translates to:
  /// **'Select attendance type first'**
  String get attendanceSelectTypeFirst;

  /// Title for shifts section
  ///
  /// In en, this message translates to:
  /// **'Shifts'**
  String get attendanceShiftsTitle;

  /// Button label to add shift
  ///
  /// In en, this message translates to:
  /// **'Add shift'**
  String get attendanceAddShift;

  /// Message when there are no shifts
  ///
  /// In en, this message translates to:
  /// **'No shifts yet'**
  String get attendanceNoShifts;

  /// Message when shifts fail to load
  ///
  /// In en, this message translates to:
  /// **'Unable to load shifts'**
  String get attendanceShiftLoadError;

  /// Message when attendance save fails
  ///
  /// In en, this message translates to:
  /// **'Unable to save attendance'**
  String get attendanceSaveFailed;

  /// Message when shift limit is reached
  ///
  /// In en, this message translates to:
  /// **'Maximum shifts reached'**
  String get attendanceShiftLimitReached;

  /// Label for shift start time picker
  ///
  /// In en, this message translates to:
  /// **'Shift start'**
  String get attendanceShiftStart;

  /// Label for shift end time picker
  ///
  /// In en, this message translates to:
  /// **'Shift end'**
  String get attendanceShiftEnd;

  /// Label for break minutes dialog
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get attendanceShiftBreak;

  /// Label for unpaid break minutes input
  ///
  /// In en, this message translates to:
  /// **'Unpaid break minutes'**
  String get attendanceShiftBreakMinutesLabel;

  /// Label for paid lunch break toggle
  ///
  /// In en, this message translates to:
  /// **'Paid lunch break'**
  String get attendanceBreakPaidLabel;

  /// Hint explaining paid breaks
  ///
  /// In en, this message translates to:
  /// **'Paid breaks count toward hours'**
  String get attendanceBreakPaidHint;

  /// Message when shift is added
  ///
  /// In en, this message translates to:
  /// **'Shift added'**
  String get attendanceShiftAdded;

  /// Message when shift add fails
  ///
  /// In en, this message translates to:
  /// **'Unable to add shift'**
  String get attendanceShiftAddFailed;

  /// Tooltip for deleting a shift
  ///
  /// In en, this message translates to:
  /// **'Delete shift'**
  String get attendanceShiftDelete;

  /// Message when shift delete fails
  ///
  /// In en, this message translates to:
  /// **'Unable to delete shift'**
  String get attendanceShiftDeleteFailed;

  /// Unpaid break minutes label
  ///
  /// In en, this message translates to:
  /// **'Unpaid break: {minutes} min'**
  String attendanceShiftBreakValue(int minutes);

  /// Label for cancel buttons
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelLabel;

  /// Label for save buttons
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveLabel;

  /// Title for settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings language section
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Arabic language option
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get settingsLanguageArabic;

  /// English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// Settings theme section
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// Light theme option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// Dark theme option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// System default theme option
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// Settings security section
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsSecurity;

  /// Button to change PIN
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get settingsChangePin;

  /// Toggle for biometric unlock
  ///
  /// In en, this message translates to:
  /// **'Biometric unlock'**
  String get settingsBiometric;

  /// Auto-lock timer setting
  ///
  /// In en, this message translates to:
  /// **'Auto-lock timer (minutes)'**
  String get settingsAutoLock;

  /// Settings notifications section
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// Toggle for attendance reminder
  ///
  /// In en, this message translates to:
  /// **'Attendance reminder'**
  String get settingsAttendanceReminder;

  /// Toggle for salary reminder
  ///
  /// In en, this message translates to:
  /// **'Salary reminder'**
  String get settingsSalaryReminder;

  /// Toggle for debt alert
  ///
  /// In en, this message translates to:
  /// **'Debt alert'**
  String get settingsDebtAlert;

  /// Toggle for missing entries alert
  ///
  /// In en, this message translates to:
  /// **'Missing entries alert'**
  String get settingsMissingEntriesAlert;

  /// Settings default values section
  ///
  /// In en, this message translates to:
  /// **'Defaults'**
  String get settingsDefaults;

  /// Default currency setting
  ///
  /// In en, this message translates to:
  /// **'Default currency'**
  String get settingsDefaultCurrency;

  /// Standard hours per day setting
  ///
  /// In en, this message translates to:
  /// **'Standard hours per day'**
  String get settingsStandardHours;

  /// Working days per month setting
  ///
  /// In en, this message translates to:
  /// **'Working days per month'**
  String get settingsWorkingDays;

  /// Settings archive management section
  ///
  /// In en, this message translates to:
  /// **'Archived records'**
  String get settingsArchive;

  /// Description for archive management
  ///
  /// In en, this message translates to:
  /// **'View and manage archived records'**
  String get settingsArchiveDescription;

  /// Settings backup section
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackup;

  /// Button to export backup
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get settingsExportBackup;

  /// Button to import backup
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get settingsImportBackup;

  /// Label for backup password
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get settingsBackupPassword;

  /// Label for backup password confirmation
  ///
  /// In en, this message translates to:
  /// **'Confirm backup password'**
  String get settingsBackupConfirmPassword;

  /// Title for wage settings section
  ///
  /// In en, this message translates to:
  /// **'Wage settings'**
  String get profileWageTitle;

  /// Label for wage type selection
  ///
  /// In en, this message translates to:
  /// **'Wage type'**
  String get profileWageType;

  /// Label for wage amount
  ///
  /// In en, this message translates to:
  /// **'Wage amount'**
  String get profileWageAmount;

  /// Label for currency selection
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get profileCurrency;

  /// Label for join date
  ///
  /// In en, this message translates to:
  /// **'Join date'**
  String get profileJoinDate;

  /// Toggle for Friday paid
  ///
  /// In en, this message translates to:
  /// **'Count Friday as work day'**
  String get profileFridayPaid;

  /// Toggle for overtime
  ///
  /// In en, this message translates to:
  /// **'Enable overtime'**
  String get profileOvertimeEnabled;

  /// Label for overtime rate
  ///
  /// In en, this message translates to:
  /// **'Overtime rate (%)'**
  String get profileOvertimeRate;

  /// Toggle for paid vacation
  ///
  /// In en, this message translates to:
  /// **'Paid vacation'**
  String get profilePaidVacation;

  /// Toggle for paid sick leave
  ///
  /// In en, this message translates to:
  /// **'Paid sick leave'**
  String get profilePaidSick;

  /// Title for wage history section
  ///
  /// In en, this message translates to:
  /// **'Wage history'**
  String get profileWageHistory;

  /// Title for profile edit screen
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEditTitle;

  /// Message after updating profile
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileEditSuccess;

  /// Message when profile update fails
  ///
  /// In en, this message translates to:
  /// **'Unable to update profile'**
  String get profileEditFailed;

  /// Title for add transaction screen
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get transactionAddTitle;

  /// Title for edit transaction screen
  ///
  /// In en, this message translates to:
  /// **'Edit transaction'**
  String get transactionEditTitle;

  /// Label for transaction type
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get transactionType;

  /// Label for transaction amount
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get transactionAmount;

  /// Label for transaction date
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get transactionDate;

  /// Label for transaction notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get transactionNotes;

  /// Label for linked work day
  ///
  /// In en, this message translates to:
  /// **'Linked to work day'**
  String get transactionLinkWorkDay;

  /// Message after adding transaction
  ///
  /// In en, this message translates to:
  /// **'Transaction added'**
  String get transactionAddSuccess;

  /// Message after updating transaction
  ///
  /// In en, this message translates to:
  /// **'Transaction updated'**
  String get transactionUpdateSuccess;

  /// Message when transaction add fails
  ///
  /// In en, this message translates to:
  /// **'Unable to add transaction'**
  String get transactionAddFailed;

  /// Confirmation message for transaction delete
  ///
  /// In en, this message translates to:
  /// **'Delete this transaction?'**
  String get transactionDeleteConfirm;

  /// Title for reports screen
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// Label for report type selection
  ///
  /// In en, this message translates to:
  /// **'Report type'**
  String get reportsType;

  /// Label for period selection
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get reportsPeriod;

  /// Button to generate report
  ///
  /// In en, this message translates to:
  /// **'Generate report'**
  String get reportsGenerate;

  /// Button to export PDF
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get reportsExportPdf;

  /// Button to export Excel
  ///
  /// In en, this message translates to:
  /// **'Export Excel'**
  String get reportsExportExcel;

  /// Message when report has no data
  ///
  /// In en, this message translates to:
  /// **'No data for selected period'**
  String get reportsNoData;

  /// Title for archive screen
  ///
  /// In en, this message translates to:
  /// **'Archived records'**
  String get archiveTitle;

  /// Button to restore archived record
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get archiveRestore;

  /// Button to permanently delete
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get archivePermanentDelete;

  /// Message after restoring record
  ///
  /// In en, this message translates to:
  /// **'Record restored'**
  String get archiveRestoreSuccess;

  /// Message after permanent delete
  ///
  /// In en, this message translates to:
  /// **'Record permanently deleted'**
  String get archiveDeleteSuccess;

  /// Confirmation for permanent delete
  ///
  /// In en, this message translates to:
  /// **'Permanently delete this record? This cannot be undone.'**
  String get archiveConfirmPermanentDelete;

  /// Message after successful export
  ///
  /// In en, this message translates to:
  /// **'Backup exported'**
  String get backupExportSuccess;

  /// Message when backup export fails
  ///
  /// In en, this message translates to:
  /// **'Unable to export backup'**
  String get backupExportFailed;

  /// Message after successful restore
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupImportSuccess;

  /// Message when backup restore fails
  ///
  /// In en, this message translates to:
  /// **'Unable to restore backup'**
  String get backupImportFailed;

  /// Error when passwords don't match
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get backupPasswordMismatch;

  /// Warning about corrupt attachments
  ///
  /// In en, this message translates to:
  /// **'Some attachments could not be verified'**
  String get backupCorruptAttachment;

  /// Label for confirm buttons
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmLabel;

  /// Label for delete buttons
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteLabel;

  /// More tab title
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTabTitle;

  /// Settings option subtitle
  ///
  /// In en, this message translates to:
  /// **'Language, theme, security & defaults'**
  String get moreSettingsSubtitle;

  /// Reports option subtitle
  ///
  /// In en, this message translates to:
  /// **'Generate and export reports'**
  String get moreReportsSubtitle;

  /// Archive option subtitle
  ///
  /// In en, this message translates to:
  /// **'View and restore archived records'**
  String get moreArchiveSubtitle;

  /// Switch profile option label
  ///
  /// In en, this message translates to:
  /// **'Switch profile'**
  String get moreSwitchProfile;

  /// Create profile option subtitle
  ///
  /// In en, this message translates to:
  /// **'Add a new worker profile'**
  String get moreCreateProfileSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
