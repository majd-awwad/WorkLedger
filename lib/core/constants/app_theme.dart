import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  const AppTheme._();

  static const Color _primary = Color(0xFF1A237E);
  static const Color _secondary = Color(0xFF00897B);

  static ThemeData light(Locale locale) {
    final isArabic = locale.languageCode == 'ar';
    final fontFamily = isArabic ? GoogleFonts.cairo().fontFamily : 'Roboto';
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _primary,
      brightness: Brightness.light,
    ).copyWith(secondary: _secondary);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
    );
  }

  static ThemeData dark(Locale locale) {
    final isArabic = locale.languageCode == 'ar';
    final fontFamily = isArabic ? GoogleFonts.cairo().fontFamily : 'Roboto';
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _primary,
      brightness: Brightness.dark,
    ).copyWith(secondary: _secondary);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
    );
  }
}
