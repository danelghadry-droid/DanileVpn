import 'package:flutter/material.dart';

class DaniVpnTheme {
  static const Color darkBackground = Color(0xFF0F0C24);
  static const Color cardBg = Color(0xFF191638);
  static const Color neonPurple = Color(0xFF8B5CF6);
  static const Color neonCyan = Color(0xFF06B6D4);
  static const Color electricIndigo = Color(0xFF4F46E5);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF94A3B8);

  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: darkBackground,
      primaryColor: neonPurple,
      colorScheme: const ColorScheme.dark(
        primary: neonPurple,
        secondary: neonCyan,
        surface: cardBg,
      ),
    );
  }
}
