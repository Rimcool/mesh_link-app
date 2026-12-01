import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

/// Top-level getter alias for [AppTheme.themeRetroLight].
ThemeData get ThemeRetroLight => AppTheme.themeRetroLight;

/// Top-level getter alias for [AppTheme.themeKawaiiDark].
ThemeData get ThemeKawaiiDark => AppTheme.themeKawaiiDark;

/// Design System theme generator for the Retro-Kawaii messenger app.
///
/// Exposes two [ThemeData] configurations:
/// - [themeRetroLight]: Cream background (`#F2EEE4`), solid ink (`#1A1A1A`), 1px ink borders,
///   2px rounded chunky buttons, monospace display headers, and system body text.
/// - [themeKawaiiDark]: Deep plum background (`#231225`), frosted pastel pink/blue glass cards,
///   and 20px rounded borders.
abstract final class AppTheme {
  // ---------------------------------------------------------------------------
  // RETRO LIGHT THEME
  // ---------------------------------------------------------------------------

  /// The [ThemeData] for Retro Light mode.
  static ThemeData get themeRetroLight {
    const cream = AppColors.retroCream;
    const creamSurface = AppColors.retroCreamSurface;
    const ink = AppColors.retroInk;

    final textTheme = AppTypography.retroLightTextTheme;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      cardColor: creamSurface,
      dialogBackgroundColor: cream,
      dividerColor: ink,

      colorScheme: const ColorScheme.light(
        primary: ink,
        onPrimary: cream,
        secondary: AppColors.retroPink,
        onSecondary: ink,
        tertiary: AppColors.retroYellow,
        onTertiary: ink,
        surface: creamSurface,
        onSurface: ink,
        error: AppColors.dotClose,
        onError: cream,
        outline: ink,
      ),

      textTheme: textTheme,

      // 1px ink borders for cards
      cardTheme: CardThemeData(
        color: creamSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2.0),
          side: const BorderSide(color: ink, width: 1.0),
        ),
      ),

      // 1px ink borders for dialogs
      dialogTheme: DialogThemeData(
        backgroundColor: cream,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2.0),
          side: const BorderSide(color: ink, width: 1.0),
        ),
        titleTextStyle: textTheme.headlineMedium,
        contentTextStyle: textTheme.bodyMedium,
      ),

      // 2px rounded chunky buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ink,
          foregroundColor: cream,
          disabledBackgroundColor: ink.withOpacity(0.3),
          disabledForegroundColor: cream.withOpacity(0.7),
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2.0),
            side: const BorderSide(color: ink, width: 1.5),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTypography.fontMonospace,
            fontSize: 14.0,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
          side: const BorderSide(color: ink, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2.0),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTypography.fontMonospace,
            fontSize: 14.0,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ink,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2.0),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTypography.fontMonospace,
            fontSize: 14.0,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: ink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2.0),
            side: const BorderSide(color: ink, width: 1.0),
          ),
        ),
      ),

      // Form input styling with 1px ink borders
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: creamSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
        hintStyle: TextStyle(
          fontFamily: AppTypography.fontMonospace,
          fontSize: 13.0,
          color: ink.withOpacity(0.5),
        ),
        labelStyle: const TextStyle(
          fontFamily: AppTypography.fontMonospace,
          fontSize: 13.0,
          color: ink,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: ink, width: 1.0),
          borderRadius: BorderRadius.circular(2.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: ink, width: 2.0),
          borderRadius: BorderRadius.circular(2.0),
        ),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: ink, width: 1.0),
          borderRadius: BorderRadius.circular(2.0),
        ),
      ),

      dividerTheme: const DividerThemeData(
        color: ink,
        thickness: 1.0,
        space: 1.0,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: cream,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineMedium,
        iconTheme: const IconThemeData(color: ink),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.retroYellow,
        foregroundColor: ink,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2.0),
          side: const BorderSide(color: ink, width: 1.5),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // KAWAII DARK THEME
  // ---------------------------------------------------------------------------

  /// The [ThemeData] for Kawaii Dark mode.
  static ThemeData get themeKawaiiDark {
    const plum = AppColors.kawaiiPlum;
    const plumSurface = AppColors.kawaiiPlumSurface;
    const pastelPink = AppColors.kawaiiPastelPink;
    const pastelBlue = AppColors.kawaiiPastelBlue;

    final textTheme = AppTypography.kawaiiDarkTextTheme;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: plum,
      cardColor: AppColors.kawaiiGlassWhite,
      dialogBackgroundColor: plumSurface,
      dividerColor: AppColors.kawaiiGlassBorder,

      colorScheme: ColorScheme.dark(
        primary: pastelPink,
        onPrimary: plum,
        secondary: pastelBlue,
        onSecondary: plum,
        tertiary: AppColors.kawaiiPastelLavender,
        onTertiary: plum,
        surface: plumSurface,
        onSurface: AppColors.kawaiiTextPrimary,
        error: AppColors.dotClose,
        onError: AppColors.kawaiiTextPrimary,
        outline: AppColors.kawaiiGlassBorder,
      ),

      textTheme: textTheme,

      // Glassmorphic cards with 20px border radius
      cardTheme: CardThemeData(
        color: AppColors.kawaiiGlassWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
          side: BorderSide(
            color: pastelPink.withOpacity(0.3),
            width: 1.0,
          ),
        ),
      ),

      // Dialogs with 20px border radius
      dialogTheme: DialogThemeData(
        backgroundColor: plumSurface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
          side: BorderSide(
            color: pastelBlue.withOpacity(0.3),
            width: 1.0,
          ),
        ),
        titleTextStyle: textTheme.headlineMedium,
        contentTextStyle: textTheme.bodyMedium,
      ),

      // Soft rounded kawaii buttons with 20px radius
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: pastelPink,
          foregroundColor: plum,
          elevation: 4,
          shadowColor: pastelPink.withOpacity(0.35),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          textStyle: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: pastelBlue,
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
          side: BorderSide(color: pastelBlue.withOpacity(0.6), width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          textStyle: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: pastelPink,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          textStyle: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: pastelPink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
        ),
      ),

      // Input styling with 20px border radius
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withOpacity(0.08),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        hintStyle: TextStyle(
          fontSize: 13.0,
          color: AppColors.kawaiiTextSecondary.withOpacity(0.7),
        ),
        labelStyle: const TextStyle(
          fontSize: 13.0,
          color: AppColors.kawaiiTextPrimary,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.kawaiiGlassBorder, width: 1.0),
          borderRadius: BorderRadius.circular(20.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: pastelPink, width: 1.5),
          borderRadius: BorderRadius.circular(20.0),
        ),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.kawaiiGlassBorder, width: 1.0),
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),

      dividerTheme: const DividerThemeData(
        color: AppColors.kawaiiGlassBorder,
        thickness: 1.0,
        space: 1.0,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: plum,
        foregroundColor: AppColors.kawaiiTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineMedium,
        iconTheme: const IconThemeData(color: pastelPink),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: pastelPink,
        foregroundColor: plum,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
    );
  }
}
