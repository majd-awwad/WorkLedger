import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/utils/time_helpers.dart';

void main() {
  test('toUtc converts to UTC', () {
    final local = DateTime(2024, 5, 16, 10, 30);
    final utc = TimeHelpers.toUtc(local);

    expect(utc.isUtc, true);
  });

  test('toLocal converts to local time', () {
    final utc = DateTime.utc(2024, 5, 16, 10, 30);
    final local = TimeHelpers.toLocal(utc);

    expect(local.isUtc, false);
  });

  test('date-only helpers keep the same day', () {
    final value = DateTime(2024, 5, 16, 14, 20, 45);

    final utcDate = TimeHelpers.utcDateOnly(value);
    expect(utcDate, DateTime.utc(2024, 5, 16));

    final localDate = TimeHelpers.localDateOnly(value);
    expect(localDate, DateTime(2024, 5, 16));

    final localFromUtc = TimeHelpers.localDateFromUtc(
      DateTime.utc(2024, 5, 16, 23, 59),
    );
    expect(localFromUtc, DateTime(2024, 5, 16));
  });

  test('overnight detection', () {
    final start = DateTime(2024, 5, 16, 22, 0);
    final end = DateTime(2024, 5, 16, 6, 0);

    expect(TimeHelpers.isOvernight(start, end), true);
    expect(TimeHelpers.isOvernight(start, DateTime(2024, 5, 16, 23, 0)), false);
  });
}
