import 'package:flutter/material.dart';

class AppTheme {
  // Paleta de colores extraída directamente de los mockups
  static const Color backgroundDark = Color(0xFF09101D);
  static const Color surfaceDark = Color(0xFF101C30);
  static const Color cardDark = Color(0xFF162540);
  static const Color cardDarkTranslucent = Color(0xD9162540);
  static const Color cardBorder = Color(0xFF223659);
  
  // Colores de acento
  static const Color accentPink = Color(0xFFFF3B69);
  static const Color accentPinkGlow = Color(0x66FF3B69);
  static const Color radarBlue = Color(0xFF387CF6);
  static const Color radarBlueTranslucent = Color(0x40387CF6);
  
  // Colores semánticos
  static const Color greenAdd = Color(0xFF34C759);
  static const Color yellowWarning = Color(0xFFFFCC00);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8E9EB5);
  static const Color textMuted = Color(0xFF5A6E8A);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundDark,
      primaryColor: accentPink,
      colorScheme: const ColorScheme.dark(
        primary: accentPink,
        secondary: radarBlue,
        surface: surfaceDark,
        background: backgroundDark,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: accentPink),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentPink,
          foregroundColor: textPrimary,
          elevation: 4,
          shadowColor: accentPinkGlow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
    );
  }
}
