import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF163A8A); // azul profundo
  static const Color accent = Color(0xFFFB7F2D); // naranja
  static const Color lightCard = Color(0xFFF7F2FF);
  static const Color danger = Color(0xFFE53935);
  static const Color success = Color(0xFF2ECC71);

  static ThemeData themeData = ThemeData(
    primaryColor: primary,
    scaffoldBackgroundColor: primary,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
  );
}
