import 'package:flutter/material.dart';

/// Simple breakpoint helper used across all sections so mobile / tablet /
/// desktop layouts stay consistent throughout the site.
class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 700;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return w >= 700 && w < 1100;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  /// Horizontal page padding that shrinks on smaller screens.
  static double hPadding(BuildContext context) {
    if (isMobile(context)) return 20;
    if (isTablet(context)) return 48;
    return 100;
  }

  /// Max content width so text doesn't stretch edge-to-edge on huge screens.
  static double maxContentWidth(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return w > 1400 ? 1400 : w;
  }
}
