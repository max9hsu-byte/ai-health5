import 'package:flutter/material.dart';

class AppTheme {
  static const Color navy = Color(0xFF0F2747);
  static const Color blue = Color(0xFF1F5AA6);
  static const Color sky = Color(0xFFEAF4FF);
  static const Color mint = Color(0xFF0E9F8A);
  static const Color warn = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFDC2626);
  static const Color ink = Color(0xFF111827);
  static const Color subInk = Color(0xFF6B7280);
  static const Color panel = Colors.white;
  static const Color background = Color(0xFFF5F8FC);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: blue,
        primary: blue,
        secondary: mint,
        surface: panel,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: ink,
        elevation: 0,
      ),
      cardTheme: CardTheme(
        color: panel,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFE5EDF7)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFFD7E3F3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFFD7E3F3)),
        ),
      ),
    );
  }
}
