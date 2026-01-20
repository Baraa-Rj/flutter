import 'package:flutter/material.dart';

/// App-wide constants for consistent styling
class AppConstants {
  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 30.0;

  // Border Radius
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;

  // Font Sizes
  static const double fontSizeSmall = 16.0;
  static const double fontSizeMedium = 18.0;
  static const double fontSizeLarge = 20.0;
  static const double fontSizeXLarge = 24.0;
  static const double fontSizeXXLarge = 32.0;
  static const double fontSizeXXXLarge = 48.0;

  // Icon Sizes
  static const double iconSizeSmall = 24.0;
  static const double iconSizeMedium = 60.0;
  static const double iconSizeLarge = 120.0;

  // Colors
  static const Color primaryColor = Colors.deepPurple;
  static const Color accentColor = Colors.purpleAccent;
  static const Color successColor = Colors.green;
  static const Color warningColor = Colors.orange;
  static const Color errorColor = Colors.red;
  static const Color trophyColor = Colors.amber;

  // Shadows
  static BoxShadow primaryShadow = BoxShadow(
    color: primaryColor.withValues(alpha: 0.3),
    blurRadius: 10,
    offset: const Offset(0, 5),
  );

  static BoxShadow lightShadow = BoxShadow(
    color: primaryColor.withValues(alpha: 0.2),
    blurRadius: 5,
    offset: const Offset(0, 3),
  );
}
