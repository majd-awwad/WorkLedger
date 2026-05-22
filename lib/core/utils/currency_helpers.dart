import 'package:intl/intl.dart';

class CurrencyHelpers {
  const CurrencyHelpers._();

  static final _formatterCache = <String?, NumberFormat>{};

  static NumberFormat _formatter(String? locale) {
    return _formatterCache.putIfAbsent(
      locale,
      () => NumberFormat.decimalPattern(locale),
    );
  }

  static String formatMinorUnits(
    int amountMinor, {
    String? currencyCode,
    String? locale,
  }) {
    final isNegative = amountMinor < 0;
    final absMinor = amountMinor.abs();
    final major = absMinor ~/ 100;
    final minor = absMinor % 100;

    final formatter = _formatter(locale);
    final majorText = formatter.format(major);
    final decimalSeparator = formatter.symbols.DECIMAL_SEP;
    final minorText = minor.toString().padLeft(2, '0');
    final sign = isNegative ? '-' : '';
    final suffix = currencyCode == null ? '' : ' $currencyCode';

    return '$sign$majorText$decimalSeparator$minorText$suffix';
  }
}
