import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF212121); 
  static const Color secondary = Color(0xFF757575); 
  static const Color background = Color(0xFFF5F5F5); 
  static const Color surface = Color(0xFFFFFFFF); 
  static const Color text = Color(0xFF000000); 
  static const Color accent = Color(0xFF3F51B5); 
  static const Color muted = Color(0xFFE0E0E0); 
}

final ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.background,
  primaryColor: AppColors.primary,

  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.surface,
  ),
);
