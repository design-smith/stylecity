import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Application theme — built from design tokens only (no component styling).
class AppTheme {
  AppTheme._();

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: AppColors.primary500,
        onPrimary: AppColors.white,
        primaryContainer: AppColors.primary100,
        onPrimaryContainer: AppColors.primary700,
        secondary: AppColors.primary400,
        onSecondary: AppColors.primary700,
        surface: AppColors.light300,
        onSurface: AppColors.text900,
        onSurfaceVariant: AppColors.text500,
        outline: AppColors.text200,
        error: AppColors.red500,
        onError: AppColors.white,
        surfaceContainerHighest: AppColors.light500,
      ),
      scaffoldBackgroundColor: AppColors.light300,
      textTheme: AppTextStyles.textTheme(AppColors.text900),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shadowColor: AppColors.softDropShadowColor,
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
        primary: AppColors.primary400,
        onPrimary: AppColors.dark900,
        primaryContainer: AppColors.primary700,
        onPrimaryContainer: AppColors.primary100,
        secondary: AppColors.primary500,
        onSecondary: AppColors.white,
        surface: AppColors.dark900,
        onSurface: AppColors.text100,
        onSurfaceVariant: AppColors.text400,
        outline: AppColors.dark400,
        error: AppColors.red300,
        onError: AppColors.dark900,
        surfaceContainerHighest: AppColors.dark400,
      ),
      scaffoldBackgroundColor: AppColors.dark900,
      textTheme: AppTextStyles.textTheme(AppColors.text100),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shadowColor: AppColors.rebeccaPurpleDropShadowColor,
      ),
    );
  }
}
