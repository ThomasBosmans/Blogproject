import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF212121); // Donkere tint
  static const Color secondary = Color(0xFF757575); // Secundaire tekstkleur
  static const Color background = Color(0xFFF5F5F5); // Basic wit / lichte achtergrond
  static const Color surface = Color(0xFFFFFFFF); // Wit voor kaarten
  static const Color text = Color(0xFF000000); // Zwarte tekst
  static const Color accent = Color(0xFF3F51B5); // Indigo accent kleur
  static const Color muted = Color(0xFFE0E0E0); // Lichte grijstint voor placeholders
}

final ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.background,
  primaryColor: AppColors.primary,

  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.surface,
    iconTheme: IconThemeData(color: AppColors.primary),
  ),
  cardTheme: const CardThemeData(
    color: AppColors.surface,
  ),
);
