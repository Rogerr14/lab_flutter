import 'package:flutter/material.dart';

class AppTheme {
  static const Color pokeballRed = Color(0xFF9E4846);
  static const Color electricYellow = Color(0xFFFFCA28);
  static const Color nightBlue = Color(0xFF2D3363);
  static const Color shell = Color(0xFF2A2F59);
  static const Color skyBlue = Color(0xFF4FC3F7);
  static const Color mist = Color(0xFFF5F7FB);
  static const Color ink = Color(0xFF1B1B1F);
  static const Color mint = Color(0xFFC8E6DA);
   static const Color midnight = Color(0xFF151937);

  ThemeData theme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppTheme.mist),
      scaffoldBackgroundColor: AppTheme.midnight,
      canvasColor: AppTheme.midnight,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppTheme.nightBlue,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: nightBlue, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: Color(0xFFD8DEE9), width: 1.6),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: nightBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(58),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
