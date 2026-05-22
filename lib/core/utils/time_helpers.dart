class TimeHelpers {
  const TimeHelpers._();

  static DateTime toUtc(DateTime value) {
    return value.isUtc ? value : value.toUtc();
  }

  static DateTime toLocal(DateTime value) {
    return value.isUtc ? value.toLocal() : value;
  }

  static DateTime utcDateOnly(DateTime value) {
    return DateTime.utc(value.year, value.month, value.day);
  }

  static DateTime localDateOnly(DateTime value) {
    return DateTime(value.year, value.month, value.day);
  }

  static DateTime localDateFromUtc(DateTime utcDate) {
    return DateTime(utcDate.year, utcDate.month, utcDate.day);
  }

  static bool isOvernight(DateTime start, DateTime end) {
    return end.isBefore(start);
  }
}
