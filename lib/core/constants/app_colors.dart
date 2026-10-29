import 'package:flutter/material.dart';

class AppColors {
  // Primary
  static const Color primary900 = Color(0xFF0A0E24);
  static const Color primary800 = Color(0xFF141A3A);
  static const Color primary700 = Color(0xFF1E2749); // Main Figma Theme Blue
  static const Color primary600 = Color(0xFF2D3A5F);
  static const Color primary500 = Color(0xFF4A6B9C);
  static const Color primary400 = Color(0xFF6B88B5);
  static const Color primary300 = Color(0xFF8FA5C7);
  static const Color primary200 = Color(0xFFB8C5D9);
  static const Color primary100 = Color(0xFFDCE3EF);
  static const Color primary50 = Color(0xFFF0F3F9);

  // Accents & Semantic
  static const Color gold = Color(0xFFD4A857);
  static const Color teal = Color(0xFF4A9B9B);
  static const Color coral = Color(0xFFD97757);
  static const Color success = Color(0xFF2E8B57);
  static const Color error = Color(0xFFB84242);
  static const Color warning =
      Color(0xFFFFA500); // Added for In-Progress/Pending status

  // Neutrals & Text
  static const Color background = Color(0xFFF7F8FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE1E5EE);
  static const Color textPrimary = Color(0xFF141A3A);
  static const Color textSecondary = Color(0xFF4A5578);
  static const Color textTertiary = Color(0xFF8A95B2);
  static const Color textInverse = Color(0xFFFFFFFF);

  // =========================================================
  // 🟢 NEW ALIASES ADDED FOR MODULE 02 (UI COMPONENTS)
  // =========================================================

  // Maps to your brand's main deep blue used in Buttons, Tabs & AppBars
  static const Color primary = primary700;

  // Typography mapping matching Figma's exact text hierarchy
  static const Color textDark = textPrimary; // For Headings & Titles
  static const Color textMedium = textSecondary; // For Subtitles & Descriptions
  static const Color textLight = textTertiary; // For Dates, Meta info & Hints
}
