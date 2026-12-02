import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF80AEDA);
  static const primaryDark = Color(0xFF4E84BD);
  static const primaryText = Color(0xFF152436);

  // Light Surfaces
  static const lightBg = Color(0xFFFFFFFF);
  static const lightCard = Color(0xFFF7FAFD);
  static const lightSoftBlue = Color(0xFFEEF5FC);
  static const lightMuted = Color(0xFF768497);
  static const lightDivider = Color(0xFFE8EFF7);

  // Dark Surfaces
  static const darkBg = Color(0xFF0E1116);
  static const darkCard = Color(0xFF161C26);
  static const darkCardAlt = Color(0xFF1F2735);
  static const darkMuted = Color(0xFF8E9DB2);
  static const darkDivider = Color(0xFF232B3A);

  static const danger = Color(0xFFD64550);
  static const success = Color(0xFF2F9E6E);
  static const gold = Color(0xFFF4C95D);
}

class AppTheme {
  static ThemeData light() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      brightness: Brightness.light,
    ),
  );

  static ThemeData dark() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      brightness: Brightness.dark,
    ),
  );
}
