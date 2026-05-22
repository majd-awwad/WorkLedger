// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'دفتر العمل';

  @override
  String get appTitle => 'دفتر العمل';

  @override
  String get ledgerTitle => 'دفتر الأستاذ';

  @override
  String get ledgerEmpty => 'لا توجد معاملات بعد';

  @override
  String get ledgerNoProfile => 'لا يوجد ملف نشط';

  @override
  String get ledgerLoadError => 'تعذر تحميل دفتر الأستاذ';

  @override
  String get ledgerSummaryTitle => 'الإجماليات';

  @override
  String get ledgerEarnings => 'الإيرادات';

  @override
  String get ledgerDeductions => 'الخصومات';

  @override
  String get ledgerNetBalance => 'الصافي';

  @override
  String get ledgerRunningBalance => 'الرصيد التراكمي';

  @override
  String get ledgerDebtAlertTitle => 'تنبيه دين';

  @override
  String get ledgerDebtAlertMessage => 'الرصيد الصافي بالسالب في:';

  @override
  String get dashboardTitle => 'اللوحة';

  @override
  String get dashboardMonthLabel => 'هذا الشهر';

  @override
  String get dashboardTotalHours => 'إجمالي الساعات';

  @override
  String get dashboardOvertimeHours => 'ساعات إضافية';

  @override
  String get dashboardEarningsTrendTitle => 'اتجاه الإيرادات';

  @override
  String get dashboardAttendanceBreakdownTitle => 'تفصيل الحضور';

  @override
  String get dashboardExpenseBreakdownTitle => 'فئات المصروفات';

  @override
  String get dashboardRecentTransactionsTitle => 'أحدث المعاملات';

  @override
  String get dashboardNoRecentTransactions => 'لا توجد معاملات خلال آخر 7 أيام';

  @override
  String get dashboardNoData => 'لا توجد بيانات بعد';

  @override
  String get dashboardLoadError => 'تعذر تحميل اللوحة';

  @override
  String get dashboardNoProfile => 'لا يوجد ملف نشط';

  @override
  String get dashboardMissingEntriesTitle => 'إدخالات مفقودة';

  @override
  String get dashboardMissingEntriesMessage =>
      'لا يوجد تسجيل حضور خلال آخر يومين';

  @override
  String get attendanceTypeFullTime => 'دوام كامل';

  @override
  String get attendanceTypeHalfDay => 'نصف يوم';

  @override
  String get attendanceTypeFreelance => 'عمل حر';

  @override
  String get attendanceTypeField => 'ميداني';

  @override
  String get attendanceTypeVacation => 'إجازة';

  @override
  String get attendanceTypeSick => 'مرضي';

  @override
  String get attendanceTypeAbsent => 'غياب';

  @override
  String get transactionTypeSalary => 'راتب';

  @override
  String get transactionTypeAdvance => 'سلفة';

  @override
  String get transactionTypeBonus => 'مكافأة';

  @override
  String get transactionTypeTransport => 'مواصلات';

  @override
  String get transactionTypeDeduction => 'خصم';

  @override
  String get transactionTypeCustom => 'مخصص';

  @override
  String get notificationChannelRemindersName => 'تذكيرات';

  @override
  String get notificationChannelRemindersDescription =>
      'تذكيرات الحضور والمالية';

  @override
  String get notificationAttendanceTitle => 'تذكير الحضور';

  @override
  String get notificationAttendanceBody => 'أضف حضور اليوم.';

  @override
  String get notificationSalaryTitle => 'تذكير الراتب';

  @override
  String get notificationSalaryBody => 'سجّل دفع راتب هذا الشهر.';

  @override
  String get notificationDebtTitle => 'تنبيه دين';

  @override
  String get notificationDebtBody => 'الرصيد الصافي بالسالب هذا الشهر.';

  @override
  String get notificationMissingEntriesTitle => 'حضور مفقود';

  @override
  String get notificationMissingEntriesBody =>
      'لا يوجد تسجيل حضور خلال آخر يومين.';

  @override
  String get notificationActionAddAttendance => 'إضافة حضور اليوم';

  @override
  String get quickAddAttendanceTitle => 'حضور اليوم';

  @override
  String get quickAddAttendanceSubtitle => 'اختر نوع الحضور.';

  @override
  String get quickAddAttendanceNoProfile => 'لا يوجد ملف نشط';

  @override
  String get quickAddAttendanceSaved => 'تمت إضافة حضور اليوم';

  @override
  String get quickAddAttendanceAlreadyExists =>
      'تم تسجيل الحضور لهذا اليوم بالفعل';

  @override
  String get quickAddAttendanceLoadError => 'تعذر تحميل الحضور';

  @override
  String get quickAddAttendanceActionFailed => 'تعذر إضافة الحضور';

  @override
  String get masterPinSetupTitle => 'تعيين رمز رئيسي';

  @override
  String get masterPinSetupSubtitle => 'أنشئ رمزًا رئيسيًا لفتح الملفات.';

  @override
  String get masterPinUnlockTitle => 'فتح';

  @override
  String get masterPinUnlockSubtitle => 'أدخل الرمز الرئيسي للمتابعة.';

  @override
  String get pinLabel => 'الرمز';

  @override
  String get pinConfirmLabel => 'تأكيد الرمز';

  @override
  String get pinInvalid => 'الرمز يجب أن يكون 4-6 أرقام';

  @override
  String get pinMismatch => 'الرمزان غير متطابقين';

  @override
  String get pinLocked => 'تم قفل الرمز. حاول لاحقًا.';

  @override
  String pinLockedWithTime(int seconds) {
    return 'تم قفل الرمز. حاول بعد $secondsث.';
  }

  @override
  String get pinVerifyFailed => 'تعذر التحقق من الرمز';

  @override
  String get pinSaveFailed => 'تعذر حفظ الرمز';

  @override
  String get masterPinSaved => 'تم حفظ الرمز الرئيسي';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get unlockLabel => 'فتح';

  @override
  String get profileListTitle => 'الملفات';

  @override
  String get profileListEmpty => 'لا توجد ملفات بعد';

  @override
  String get profileListLoadError => 'تعذر تحميل الملفات';

  @override
  String get profileActiveLabel => 'نشط';

  @override
  String get profileCreateTitle => 'إنشاء ملف';

  @override
  String get profileCreateAction => 'إنشاء ملف';

  @override
  String get profileNameLabel => 'الاسم الكامل';

  @override
  String get profileNameInvalid => 'الاسم مطلوب';

  @override
  String get profilePinLabel => 'رمز الملف';

  @override
  String get profilePinConfirmLabel => 'تأكيد رمز الملف';

  @override
  String get profileBiometricLabel => 'تفعيل البصمة';

  @override
  String get profileCreateSuccess => 'تم إنشاء الملف';

  @override
  String get profileCreateFailed => 'تعذر إنشاء الملف';

  @override
  String get biometricNotSupported => 'البصمة غير مدعومة على هذا الجهاز';

  @override
  String get biometricNotEnrolled => 'لا توجد بصمات مسجلة';

  @override
  String get biometricAuthFailed => 'فشل التحقق بالبصمة';

  @override
  String get biometricPromptReason => 'أكد لتفعيل فتح البصمة.';

  @override
  String get attendanceCalendarTitle => 'الحضور';

  @override
  String get attendanceNoProfile => 'لا يوجد ملف نشط';

  @override
  String get attendanceLoadError => 'تعذر تحميل الحضور';

  @override
  String get previousMonthLabel => 'الشهر السابق';

  @override
  String get nextMonthLabel => 'الشهر التالي';

  @override
  String get attendanceDayTitle => 'تفاصيل اليوم';

  @override
  String get attendanceTypeLabel => 'نوع الحضور';

  @override
  String get attendanceNotesLabel => 'ملاحظات';

  @override
  String get attendanceNotesSave => 'حفظ الملاحظات';

  @override
  String get attendanceNotesSaved => 'تم حفظ الملاحظات';

  @override
  String get attendanceNotesSaveFailed => 'تعذر حفظ الملاحظات';

  @override
  String get attendanceSelectTypeFirst => 'اختر نوع الحضور أولاً';

  @override
  String get attendanceShiftsTitle => 'الورديات';

  @override
  String get attendanceAddShift => 'إضافة وردية';

  @override
  String get attendanceNoShifts => 'لا توجد ورديات بعد';

  @override
  String get attendanceShiftLoadError => 'تعذر تحميل الورديات';

  @override
  String get attendanceSaveFailed => 'تعذر حفظ الحضور';

  @override
  String get attendanceShiftLimitReached => 'تم الوصول للحد الأقصى للورديات';

  @override
  String get attendanceShiftStart => 'بداية الوردية';

  @override
  String get attendanceShiftEnd => 'نهاية الوردية';

  @override
  String get attendanceShiftBreak => 'الاستراحة';

  @override
  String get attendanceShiftBreakMinutesLabel => 'دقائق الاستراحة غير المدفوعة';

  @override
  String get attendanceBreakPaidLabel => 'استراحة غداء مدفوعة';

  @override
  String get attendanceBreakPaidHint => 'الاستراحة المدفوعة تُحتسب ضمن الساعات';

  @override
  String get attendanceShiftAdded => 'تمت إضافة الوردية';

  @override
  String get attendanceShiftAddFailed => 'تعذر إضافة الوردية';

  @override
  String get attendanceShiftDelete => 'حذف الوردية';

  @override
  String get attendanceShiftDeleteFailed => 'تعذر حذف الوردية';

  @override
  String attendanceShiftBreakValue(int minutes) {
    return 'استراحة غير مدفوعة: $minutes د';
  }

  @override
  String get cancelLabel => 'إلغاء';

  @override
  String get saveLabel => 'حفظ';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageArabic => 'العربية';

  @override
  String get settingsLanguageEnglish => 'الإنجليزية';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsThemeSystem => 'النظام';

  @override
  String get settingsSecurity => 'الأمان';

  @override
  String get settingsChangePin => 'تغيير الرمز';

  @override
  String get settingsBiometric => 'فتح بالبصمة';

  @override
  String get settingsAutoLock => 'مؤقت القفل التلقائي (دقائق)';

  @override
  String get settingsNotifications => 'الإشعارات';

  @override
  String get settingsAttendanceReminder => 'تذكير الحضور';

  @override
  String get settingsSalaryReminder => 'تذكير الراتب';

  @override
  String get settingsDebtAlert => 'تنبيه الدين';

  @override
  String get settingsMissingEntriesAlert => 'تنبيه الإدخالات المفقودة';

  @override
  String get settingsDefaults => 'الإعدادات الافتراضية';

  @override
  String get settingsDefaultCurrency => 'العملة الافتراضية';

  @override
  String get settingsStandardHours => 'ساعات العمل اليومية';

  @override
  String get settingsWorkingDays => 'أيام العمل الشهرية';

  @override
  String get settingsArchive => 'السجلات المؤرشفة';

  @override
  String get settingsArchiveDescription => 'عرض وإدارة السجلات المؤرشفة';

  @override
  String get settingsBackup => 'النسخ الاحتياطي';

  @override
  String get settingsExportBackup => 'تصدير نسخة احتياطية';

  @override
  String get settingsImportBackup => 'استيراد نسخة احتياطية';

  @override
  String get settingsBackupPassword => 'كلمة مرور النسخ الاحتياطي';

  @override
  String get settingsBackupConfirmPassword => 'تأكيد كلمة مرور النسخ الاحتياطي';

  @override
  String get profileWageTitle => 'إعدادات الأجر';

  @override
  String get profileWageType => 'نوع الأجر';

  @override
  String get profileWageAmount => 'قيمة الأجر';

  @override
  String get profileCurrency => 'العملة';

  @override
  String get profileJoinDate => 'تاريخ الالتحاق';

  @override
  String get profileFridayPaid => 'احتساب الجمعة كيوم عمل';

  @override
  String get profileOvertimeEnabled => 'تفعيل الساعات الإضافية';

  @override
  String get profileOvertimeRate => 'نسبة الساعات الإضافية (%)';

  @override
  String get profilePaidVacation => 'إجازة مدفوعة';

  @override
  String get profilePaidSick => 'إجازة مرضية مدفوعة';

  @override
  String get profileWageHistory => 'سجل الأجور';

  @override
  String get profileEditTitle => 'تعديل الملف';

  @override
  String get profileEditSuccess => 'تم تحديث الملف';

  @override
  String get profileEditFailed => 'تعذر تحديث الملف';

  @override
  String get transactionAddTitle => 'إضافة معاملة';

  @override
  String get transactionEditTitle => 'تعديل معاملة';

  @override
  String get transactionType => 'النوع';

  @override
  String get transactionAmount => 'المبلغ';

  @override
  String get transactionDate => 'التاريخ';

  @override
  String get transactionNotes => 'ملاحظات';

  @override
  String get transactionLinkWorkDay => 'مرتبط بيوم عمل';

  @override
  String get transactionAddSuccess => 'تمت إضافة المعاملة';

  @override
  String get transactionUpdateSuccess => 'تم تحديث المعاملة';

  @override
  String get transactionAddFailed => 'تعذر إضافة المعاملة';

  @override
  String get transactionDeleteConfirm => 'حذف هذه المعاملة؟';

  @override
  String get reportsTitle => 'التقارير';

  @override
  String get reportsType => 'نوع التقرير';

  @override
  String get reportsPeriod => 'الفترة';

  @override
  String get reportsGenerate => 'إنشاء التقرير';

  @override
  String get reportsExportPdf => 'تصدير PDF';

  @override
  String get reportsExportExcel => 'تصدير Excel';

  @override
  String get reportsNoData => 'لا توجد بيانات للفترة المحددة';

  @override
  String get archiveTitle => 'السجلات المؤرشفة';

  @override
  String get archiveRestore => 'استعادة';

  @override
  String get archivePermanentDelete => 'حذف نهائي';

  @override
  String get archiveRestoreSuccess => 'تمت استعادة السجل';

  @override
  String get archiveDeleteSuccess => 'تم حذف السجل نهائيًا';

  @override
  String get archiveConfirmPermanentDelete =>
      'حذف هذا السجل نهائيًا؟ لا يمكن التراجع عن هذا.';

  @override
  String get backupExportSuccess => 'تم تصدير النسخة الاحتياطية';

  @override
  String get backupExportFailed => 'تعذر تصدير النسخة الاحتياطية';

  @override
  String get backupImportSuccess => 'تمت استعادة النسخة الاحتياطية';

  @override
  String get backupImportFailed => 'تعذر استعادة النسخة الاحتياطية';

  @override
  String get backupPasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get backupCorruptAttachment => 'بعض المرفقات لم يتم التحقق منها';

  @override
  String get confirmLabel => 'تأكيد';

  @override
  String get deleteLabel => 'حذف';

  @override
  String get moreTabTitle => 'المزيد';

  @override
  String get moreSettingsSubtitle =>
      'اللغة، المظهر، الأمان والإعدادات الافتراضية';

  @override
  String get moreReportsSubtitle => 'إنشاء وتصدير التقارير';

  @override
  String get moreArchiveSubtitle => 'عرض واستعادة السجلات المؤرشفة';

  @override
  String get moreSwitchProfile => 'تبديل الملف الشخصي';

  @override
  String get moreCreateProfileSubtitle => 'إضافة ملف شخصي جديد لعامل';
}
