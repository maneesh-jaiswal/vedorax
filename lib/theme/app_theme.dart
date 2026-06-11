import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primaryTeal,
      scaffoldBackgroundColor: AppColors.lightGray,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryNavy,
        foregroundColor: AppColors.white,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryTeal,
        primary: AppColors.primaryTeal,
        secondary: AppColors.primaryNavy,
        surface: AppColors.white,
        background: AppColors.lightGray,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.textGray),
        bodyMedium: TextStyle(color: AppColors.textGray),
      ),
    );
  }
}
