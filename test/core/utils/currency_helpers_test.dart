import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/utils/currency_helpers.dart';

void main() {
  test('formats minor units with currency code', () {
    final value = CurrencyHelpers.formatMinorUnits(
      1050,
      currencyCode: 'USD',
      locale: 'en',
    );

    expect(value, '10.50 USD');
  });

  test('formats negative minor units', () {
    final value = CurrencyHelpers.formatMinorUnits(-99, locale: 'en');

    expect(value, '-0.99');
  });
}
