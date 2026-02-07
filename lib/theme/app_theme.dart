import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF66BB6A); // Fris lichtgroen
  static const Color secondary = Color(0xFF26A69A); // Rustgevend teal
  static const Color background = Color(0xFF1B2E28); // Diep donkergroen (zorgt voor rust)
  static const Color text = Color(0xFFFFFFFF); // Witte tekst
}

final ThemeData appTheme = ThemeData(
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.background,
    foregroundColor: AppColors.text,
    centerTitle: true,
  ),
);
