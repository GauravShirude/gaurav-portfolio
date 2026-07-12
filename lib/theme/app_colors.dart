import 'package:flutter/material.dart';

/// Central color palette matching the reference design:
/// near-black background with a crimson/red accent.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundAlt = Color(0xFFF6F6F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF0F0F2);
  static const Color accent = Color(0xFFE0224A); // crimson red — unchanged
  static const Color accentDark = Color(0xFFB71C3D);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF5C5C66);
  static const Color divider = Color(0xFFE2E2E7);

  // Dedicated dark surface, still used for the hero and footer bands so
  // they keep visual contrast even inside an otherwise light theme.
  static const Color darkSurface = Color(0xFF141414);
  static const Color darkSurfaceAlt = Color(0xFF1F1B15);
}
