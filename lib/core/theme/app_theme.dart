import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const forestGreen = Color(0xFF1B4332);
  static const mutedSage = Color(0xFF52796F);
  static const warmIvory = Color(0xFFFAF8F3);
  static const warmSurface = Color(0xFFFFFFFF);
  static const terracotta = Color(0xFFC86D3B);
  static const inkDark = Color(0xFF1F2421);
  static const inkMuted = Color(0xFF5E6561);
  static const hairline = Color(0xFFE6E1D6);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: forestGreen,
      primary: forestGreen,
      secondary: mutedSage,
      tertiary: terracotta,
      surface: warmSurface,
      onSurface: inkDark,
      onSurfaceVariant: inkMuted,
      outlineVariant: hairline,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: warmIvory,
      appBarTheme: const AppBarTheme(
        backgroundColor: warmIvory,
        foregroundColor: inkDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: forestGreen,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999), // Lebih humanis & modern
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
    );
  }
}