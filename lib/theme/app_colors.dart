import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(
    0xFFA0CD4A,
  ); // green — CTAs, buttons, highlights
  static const Color danger = Color(
    0xFFF61B2C,
  ); // red   — errors, badges, sale tags
  static const Color dark = Color(
    0xFF231F20,
  ); // near-black — text, nav bar, headings

  // Surfaces
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF5F5F5); // light grey page bg
  static const Color surface = Color(0xFFFFFFFF); // cards, sheets

  // Text
  static const Color textPrimary = dark;
  static const Color textSecondary = Color(0xFF6B6868);
  static const Color textHint = Color(0xFFAFADAD);
  static const Color textOnPrimary =
      dark; // dark text on green bg (better contrast)
  static const Color textOnDark = white; // white text on dark bg

  // Borders & dividers
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFF0F0F0);

  // Semantic
  static const Color success = primary;
  static const Color error = danger;
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF1565C0);
}
