import 'package:flutter/material.dart';

/// Brand and semantic colors for Muzna / Fashion Store.
/// See [docs/COLORS.md] for usage map.
abstract final class AppColors {
  // Brand
  static const navyPrimary = Color(0xFF1A2A4E);
  static const navyDark = Color(0xFF0F1925);
  static const navyInput = Color(0xFF1F2E45);
  static const purpleText = Color(0xFF2D1B2E);
  static const goldAccent = Color(0xFFD4A574);
  static const goldDark = Color(0xFFC89850);
  static const textDark = Color(0xFF424242);
  static const textMedium = Color(0xFF626262);
  static const surfaceLight = Color(0xFFF5F5F5);

  // Gradients (use with LinearGradient)
  static const List<Color> navyHeroGradient = [navyPrimary, navyDark];
  static const List<Color> loginBackdropGradient = [navyDark, navyPrimary];
  static const List<Color> goldCtaGradient = [goldAccent, goldDark];
}
