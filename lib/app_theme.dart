import 'package:flutter/material.dart';

class AppTheme {
  static const Color bgDeep = Color(0xFF0D1B2A);
  static const Color bgCard = Color(0xFF152236);
  static const Color bgCardLight = Color(0xFF1C2E45);
  static const Color accentMint = Color(0xFF00E5CC);
  static const Color accentCoral = Color(0xFFFF6B6B);
  static const Color accentGold = Color(0xFFFFBF47);
  static const Color textPrimary = Color(0xFFF0F4FF);
  static const Color textSecondary = Color(0xFF7A95B0);
  static const Color textMuted = Color(0xFF3D5A73);

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bgDeep,
    colorScheme: const ColorScheme.dark(
      primary: accentMint,
      secondary: accentCoral,
      surface: bgCard,
    ),
    fontFamily: 'Roboto',
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w900,
        color: textPrimary,
        letterSpacing: -1.5,
      ),
      headlineMedium: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      titleMedium: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: textSecondary,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: textMuted,
        letterSpacing: 0.8,
      ),
    ),
  );
}