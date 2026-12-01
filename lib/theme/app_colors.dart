import 'package:flutter/material.dart';

/// Defines color palettes for both Retro Light and Kawaii Dark themes
/// in the Retro-Kawaii messenger design system.
abstract final class AppColors {
  // ---------------------------------------------------------------------------
  // RETRO LIGHT PALETTE
  // ---------------------------------------------------------------------------

  /// Cream background color (`#F2EEE4`) for the Retro Light theme.
  static const Color retroCream = Color(0xFFF2EEE4);

  /// Off-cream color for retro light surface / container fills (`#FAF7F0`).
  static const Color retroCreamSurface = Color(0xFFFAF7F0);

  /// Solid Ink color (`#1A1A1A`) for borders, text, and hard shadows.
  static const Color retroInk = Color(0xFF1A1A1A);

  /// Secondary ink shade (`#333333`) for secondary text.
  static const Color retroInkSecondary = Color(0xFF333333);

  /// Retro Pastel Yellow accent (`#FFE599`) for dots, badges, or buttons.
  static const Color retroYellow = Color(0xFFFFE599);

  /// Retro Pastel Pink accent (`#FFB7C5`) for dots or close buttons.
  static const Color retroPink = Color(0xFFFFB7C5);

  /// Retro Pastel Mint Green accent (`#B5EAD7`) for success or status.
  static const Color retroGreen = Color(0xFFB5EAD7);

  /// Retro Pastel Cyan accent (`#70D6FF`) for window accents and highlights.
  static const Color retroCyan = Color(0xFF70D6FF);

  /// Retro Pastel Lilac accent (`#E2F0CB`) for secondary badges.
  static const Color retroLilac = Color(0xFFE2C0FF);

  // ---------------------------------------------------------------------------
  // KAWAII DARK PALETTE
  // ---------------------------------------------------------------------------

  /// Deep plum background color (`#231225`) for the Kawaii Dark theme.
  static const Color kawaiiPlum = Color(0xFF231225);

  /// Slightly lighter plum color (`#2F1932`) for surface contrast.
  static const Color kawaiiPlumSurface = Color(0xFF2F1932);

  /// Deep plum background variant (`#1A0C1C`) for background gradients.
  static const Color kawaiiPlumDark = Color(0xFF1A0C1C);

  /// Frosted pastel pink color (`#FFB7D5`) for primary accents & glass glows.
  static const Color kawaiiPastelPink = Color(0xFFFFB7D5);

  /// Soft pastel pink secondary variant (`#FFCCE1`).
  static const Color kawaiiPastelPinkLight = Color(0xFFFFCCE1);

  /// Frosted pastel blue color (`#AEC6CF`) for secondary accents & highlights.
  static const Color kawaiiPastelBlue = Color(0xFFAEC6CF);

  /// Soft sky blue variant (`#C5E3F6`).
  static const Color kawaiiPastelBlueLight = Color(0xFFC5E3F6);

  /// Frosted lavender accent (`#D8B4F8`).
  static const Color kawaiiPastelLavender = Color(0xFFD8B4F8);

  /// Frosted glass background fill with 12% white opacity.
  static const Color kawaiiGlassWhite = Color(0x1FFFFFFF); // Colors.white.withOpacity(0.12)

  /// Frosted glass border color with subtle white translucent tint.
  static const Color kawaiiGlassBorder = Color(0x3BFFFFFF); // White with ~23% opacity

  /// Soft white text color (`#F8F2F8`) for Kawaii Dark theme readability.
  static const Color kawaiiTextPrimary = Color(0xFFF8F2F8);

  /// Muted pastel text color (`#D3C2D8`) for secondary descriptions.
  static const Color kawaiiTextSecondary = Color(0xFFD3C2D8);

  // ---------------------------------------------------------------------------
  // SHARED / UTILITY ACCENTS
  // ---------------------------------------------------------------------------

  /// Retro window dot close red (`#FF6B6B`).
  static const Color dotClose = Color(0xFFFF6B6B);

  /// Retro window dot minimize yellow (`#FFD166`).
  static const Color dotMinimize = Color(0xFFFFD166);

  /// Retro window dot maximize green (`#06D6A0`).
  static const Color dotMaximize = Color(0xFF06D6A0);
}
