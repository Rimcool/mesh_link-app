import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Typography scale and font configurations for Retro-Kawaii messenger app.
///
/// Features:
/// - Monospace display font for headers and system font for body in Retro Light theme.
/// - Soft system font scale in Kawaii Dark theme.
abstract final class AppTypography {
  /// Font family used for retro monospace headers.
  static const String fontMonospace = 'monospace';

  // ---------------------------------------------------------------------------
  // RETRO LIGHT TEXT THEME
  // Monospace headers + system font body.
  // ---------------------------------------------------------------------------

  /// Creates the [TextTheme] for Retro Light theme.
  /// Headers use [fontMonospace] with sharp weight, body uses default system font.
  static TextTheme get retroLightTextTheme {
    const ink = AppColors.retroInk;
    const inkSec = AppColors.retroInkSecondary;

    return const TextTheme(
      // Monospace display font for headers
      displayLarge: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 32.0,
        fontWeight: FontWeight.w800,
        color: ink,
        letterSpacing: -0.5,
        height: 1.2,
      ),
      displayMedium: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 26.0,
        fontWeight: FontWeight.w700,
        color: ink,
        letterSpacing: -0.25,
        height: 1.2,
      ),
      displaySmall: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 22.0,
        fontWeight: FontWeight.w700,
        color: ink,
        height: 1.25,
      ),

      // Monospace headline font for headers
      headlineLarge: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 20.0,
        fontWeight: FontWeight.w700,
        color: ink,
        height: 1.3,
      ),
      headlineMedium: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 18.0,
        fontWeight: FontWeight.w700,
        color: ink,
        height: 1.3,
      ),
      headlineSmall: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 16.0,
        fontWeight: FontWeight.w700,
        color: ink,
        height: 1.35,
      ),

      // Monospace titles
      titleLarge: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 16.0,
        fontWeight: FontWeight.w700,
        color: ink,
        height: 1.35,
      ),
      titleMedium: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 14.0,
        fontWeight: FontWeight.w700,
        color: ink,
        height: 1.35,
      ),
      titleSmall: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 12.0,
        fontWeight: FontWeight.w700,
        color: ink,
        height: 1.35,
      ),

      // System font for body
      bodyLarge: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.w400,
        color: ink,
        height: 1.45,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w400,
        color: ink,
        height: 1.4,
      ),
      bodySmall: TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        color: inkSec,
        height: 1.35,
      ),

      // System font for labels / buttons
      labelLarge: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 14.0,
        fontWeight: FontWeight.w700,
        color: ink,
        letterSpacing: 0.5,
      ),
      labelMedium: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 12.0,
        fontWeight: FontWeight.w700,
        color: ink,
        letterSpacing: 0.25,
      ),
      labelSmall: TextStyle(
        fontFamily: fontMonospace,
        fontSize: 10.0,
        fontWeight: FontWeight.w700,
        color: inkSec,
        letterSpacing: 0.25,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // KAWAII DARK TEXT THEME
  // Soft, readable system typography scale with pastel accents.
  // ---------------------------------------------------------------------------

  /// Creates the [TextTheme] for Kawaii Dark theme.
  static TextTheme get kawaiiDarkTextTheme {
    const textPrimary = AppColors.kawaiiTextPrimary;
    const textSecondary = AppColors.kawaiiTextSecondary;
    const pastelPink = AppColors.kawaiiPastelPink;

    return const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32.0,
        fontWeight: FontWeight.w800,
        color: textPrimary,
        letterSpacing: -0.5,
        height: 1.2,
      ),
      displayMedium: TextStyle(
        fontSize: 26.0,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        letterSpacing: -0.25,
        height: 1.2,
      ),
      displaySmall: TextStyle(
        fontSize: 22.0,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        height: 1.25,
      ),

      headlineLarge: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        height: 1.3,
      ),
      headlineMedium: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        height: 1.3,
      ),
      headlineSmall: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        height: 1.35,
      ),

      titleLarge: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        height: 1.35,
      ),
      titleMedium: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        height: 1.35,
      ),
      titleSmall: TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.w600,
        color: pastelPink,
        height: 1.35,
      ),

      bodyLarge: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.w400,
        color: textPrimary,
        height: 1.45,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w400,
        color: textPrimary,
        height: 1.4,
      ),
      bodySmall: TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        color: textSecondary,
        height: 1.35,
      ),

      labelLarge: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        letterSpacing: 0.5,
      ),
      labelMedium: TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.25,
      ),
      labelSmall: TextStyle(
        fontSize: 10.0,
        fontWeight: FontWeight.w500,
        color: textSecondary,
        letterSpacing: 0.25,
      ),
    );
  }
}
