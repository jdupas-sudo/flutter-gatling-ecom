import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette (from website gradient)
  static const Color indigo = Color(0xFF6366F1);
  static const Color pink = Color(0xFFEC4899);
  static const Color orange = Color(0xFFFB923C);

  // Backgrounds
  static const Color darkNavy = Color(0xFF0F0E20);
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF9FAFB);

  // Text
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9CA3AF);

  // Status
  static const Color error = Color(0xFFE74C3C);
  static const Color success = Color(0xFF07BC0C);
  static const Color warning = Color(0xFFF1C40F);

  // Misc
  static const Color divider = Color(0xFFE5E7EB);
  static const Color cardShadow = Color(0x1A000000);

  static const LinearGradient heroGradient = LinearGradient(
    colors: [indigo, pink, orange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
