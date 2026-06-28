import 'package:flutter/material.dart';

class AppTheme {
  static const Color ivory = Color(0xFFF8F4EC);
  static const Color paper = Color(0xFFFFFCF7);
  static const Color ink = Color(0xFF1F2430);
  static const Color mutedInk = Color(0xFF6C7280);
  static const Color coral = Color(0xFFE6785E);
  static const Color sage = Color(0xFF8CBFA3);
  static const Color gold = Color(0xFFE8C676);
  static const Color sky = Color(0xFF9EBFDC);
  static const Color border = Color(0xFFE8DFD1);

  static ThemeData build() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: coral,
          brightness: Brightness.light,
        ).copyWith(
          surface: paper,
          primary: coral,
          secondary: sage,
          outline: border,
        );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: ivory,
      useMaterial3: true,
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 34,
          height: 1.05,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          height: 1.2,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
        bodyLarge: TextStyle(fontSize: 16, height: 1.45, color: ink),
        bodyMedium: TextStyle(fontSize: 14, height: 1.45, color: mutedInk),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
      ),
      cardTheme: CardThemeData(
        color: paper,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: const BorderSide(color: border),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: coral, width: 1.4),
        ),
      ),
    );
  }

  static Color moodColor(String mood) {
    switch (mood) {
      case 'sage':
        return sage;
      case 'gold':
        return gold;
      case 'sky':
        return sky;
      case 'coral':
      default:
        return coral;
    }
  }
}
