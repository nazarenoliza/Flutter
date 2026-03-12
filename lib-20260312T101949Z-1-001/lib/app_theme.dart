import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    const primaryColor = Color(0xFF1565C0); // Blue
    const accentColor = Color(0xFF2E7D32);  // Green

    return ThemeData(
      primaryColor: primaryColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: accentColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
      ),
      scaffoldBackgroundColor: const Color(0xFFF4F6F8),
      useMaterial3: false,
      fontFamily: 'Roboto',
    );
  }
}
