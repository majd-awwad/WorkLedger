class AppConstants {
  const AppConstants._();

  static const int dbSchemaVersion = 1;

  static const int minPinLength = 4;
  static const int maxPinLength = 6;

  static const int defaultStandardHours = 8;
  static const int defaultWorkingDaysPerMonth = 30;
  static const int defaultOvertimeRatePercent = 150;
  static const String defaultCurrency = 'ILS';

  static const int maxShiftsPerDay = 3;
  static const int maxWorkDayImages = 5;
  static const int maxWorkDayPdfs = 2;

  static const int profilePhotoMaxKb = 200;
  static const int attachmentImageMaxKb = 300;
  static const int attachmentImageMaxWidthPx = 1024;

  static const int defaultAttendanceReminderHour = 8;
  static const int defaultAttendanceReminderMinute = 0;
}
