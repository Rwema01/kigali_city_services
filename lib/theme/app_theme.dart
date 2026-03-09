import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color(0xFF0D1B3D);
  static const accentColor = Color(0xFFF4B942);

  static ThemeData theme = ThemeData(
    primaryColor: primaryColor,
    scaffoldBackgroundColor: Colors.white,

    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accentColor,
        foregroundColor: Colors.black,
      ),
    ),
  );
}
