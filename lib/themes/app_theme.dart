import 'package:flutter/material.dart';

class AppColors {
  static const warmBeige = Color(0xFFD8C3A5);
  static const softBrown = Color(0xFF8B5E3C);
  static const creamWhite = Color(0xFFFFFBF4);
  static const matteBlack = Color(0xFF161412);
  static const darkChocolate = Color(0xFF3A2317);
  static const lightCoffee = Color(0xFFC7A17A);
  static const softGold = Color(0xFFC9A24D);
  static const charcoal = Color(0xFF24211F);
}

class AppTheme {
  static ThemeData light() => _theme(Brightness.light);
  static ThemeData dark() => _theme(Brightness.dark);

  static ThemeData _theme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.softBrown,
      brightness: brightness,
      primary: isDark ? AppColors.lightCoffee : AppColors.darkChocolate,
      secondary: AppColors.softGold,
      surface: isDark ? AppColors.matteBlack : AppColors.creamWhite,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark ? AppColors.matteBlack : AppColors.creamWhite,
      fontFamily: 'Poppins',
      appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0),
      cardTheme: CardTheme(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: isDark ? AppColors.lightCoffee : AppColors.matteBlack,
          foregroundColor: isDark ? AppColors.matteBlack : AppColors.creamWhite,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF211D1A) : const Color(0xFFF7EFE4),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
      ),
    );
  }
}
