/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const cream = Color(0xFFF8EEDC);
  static const coffee = Color(0xFF7B4B2A);
  static const darkBrown = Color(0xFF2B170E);
  static const gold = Color(0xFFD4AF37);
  static const black = Color(0xFF0B0908);
  static const white = Color(0xFFFFFFFF);
}

class AppTheme {
  static ThemeData light() => _theme(Brightness.light);
  static ThemeData dark() => _theme(Brightness.dark);

  static ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.coffee,
      brightness: brightness,
      primary: AppColors.coffee,
      secondary: AppColors.gold,
      surface: dark ? AppColors.black : AppColors.cream,
    );
    final textTheme = GoogleFonts.playfairDisplayTextTheme().copyWith(
      bodyMedium: GoogleFonts.lato(),
      bodyLarge: GoogleFonts.lato(fontSize: 16),
      labelLarge: GoogleFonts.lato(fontWeight: FontWeight.w700),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? AppColors.black : AppColors.cream,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(centerTitle: true, backgroundColor: scheme.surface, elevation: 0),
      cardTheme: CardThemeData(elevation: 4, color: dark ? AppColors.darkBrown : AppColors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
      inputDecorationTheme: InputDecorationTheme(filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none)),
      elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: AppColors.darkBrown, foregroundColor: AppColors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)), padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20))),
    );
  }
}
