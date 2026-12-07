// HANDLES THE DESIGN SYSTEM TYPOGRAPHY SCALING AND STYLING
// AKA maps semantic roles to fonts + sizes!

import 'package:flutter/material.dart';
import 'package:wp_world/theme/app_typography.dart';
import 'package:wp_world/utils/responsive.dart';
import 'package:wp_world/utils/text_sizes.dart'; // uses the constants for font sizes

class AppTextTheme {
  static TextTheme get textTheme {
    final isTablet = Responsive.isTablet;
    final isDesktop = Responsive.isDesktop;

    final h1 = isDesktop
        ? TextSizes.h1Desktop
        : isTablet
        ? TextSizes.h1Tablet
        : TextSizes.h1Mobile;

    final h2 = isDesktop
        ? TextSizes.h2Desktop
        : isTablet
        ? TextSizes.h2Tablet
        : TextSizes.h2Mobile;

    final h3 = isDesktop
        ? TextSizes.h3Desktop
        : isTablet
        ? TextSizes.h3Tablet
        : TextSizes.h3Mobile;

    final h4 = isDesktop
        ? TextSizes.h4Desktop
        : isTablet
        ? TextSizes.h4Tablet
        : TextSizes.h4Mobile;

    return TextTheme(
      // EDITORIAL DISPLAY HEADINGS (TAPESTRY)
      headlineLarge: TextStyle(
        fontFamily: AppTypography.displayFont,
        fontSize: h1,
        height: 1.0,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.5,
      ),

      headlineMedium: TextStyle(
        fontFamily: AppTypography.displayFont,
        fontSize: h2,
        height: 1.1,
        fontWeight: FontWeight.w400,
      ),

      headlineSmall: TextStyle(
        fontFamily: AppTypography.displayFont,
        fontSize: h3,
        height: 1.2,
        fontWeight: FontWeight.w400,
      ),

      // CARD / CONTENT HEADINGS (URBANIST)
      titleLarge: TextStyle(
        fontFamily: AppTypography.bodyFont,
        fontSize: h4,
        height: 1.3,
        fontWeight: FontWeight.w700,
      ),

      titleMedium: TextStyle(
        fontFamily: AppTypography.bodyFont,
        fontSize: TextSizes.bodyLargeMobile,
        height: 1.4,
        fontWeight: FontWeight.w600,
      ),

      titleSmall: TextStyle(
        fontFamily: AppTypography.bodyFont,
        fontSize: TextSizes.bodySmallMobile,
        height: 1.4,
        fontWeight: FontWeight.w600,
      ),

      // BODY
      bodyLarge: TextStyle(
        fontFamily: AppTypography.bodyFont,
        fontSize: TextSizes.bodyLargeMobile,
        height: 1.6,
      ),

      bodyMedium: TextStyle(
        fontFamily: AppTypography.bodyFont,
        fontSize: TextSizes.bodyMobile,
        height: 1.6,
      ),

      bodySmall: TextStyle(
        fontFamily: AppTypography.bodyFont,
        fontSize: TextSizes.bodySmallMobile,
        height: 1.5,
      ),

      // TAGS / CAPSULES / META TEXT
      labelSmall: TextStyle(
        fontFamily: AppTypography.bodyFont,
        fontSize: TextSizes.captionMobile,
        height: 1.3,
        letterSpacing: 0.3,
      ),
    );
  }
}
