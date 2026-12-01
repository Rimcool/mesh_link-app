import 'package:flutter/material.dart';

/// Top-level spacing constants required by the Retro-Kawaii design system.
const double kSpacing4 = 4.0;
const double kSpacing8 = 8.0;
const double kSpacing12 = 12.0;
const double kSpacing16 = 16.0;
const double kSpacing24 = 24.0;

/// Standardized spacing scale and layout helper utilities for Retro-Kawaii UI.
abstract final class AppSpacing {
  /// Extra small spacing (4.0 px).
  static const double xs = kSpacing4;

  /// Small spacing (8.0 px).
  static const double sm = kSpacing8;

  /// Medium spacing (12.0 px).
  static const double md = kSpacing12;

  /// Large spacing (16.0 px).
  static const double lg = kSpacing16;

  /// Extra large spacing (24.0 px).
  static const double xl = kSpacing24;

  // ---------------------------------------------------------------------------
  // EDGE INSETS HELPERS
  // ---------------------------------------------------------------------------

  /// Uniform padding of 4.0 px.
  static const EdgeInsets paddingXs = EdgeInsets.all(xs);

  /// Uniform padding of 8.0 px.
  static const EdgeInsets paddingSm = EdgeInsets.all(sm);

  /// Uniform padding of 12.0 px.
  static const EdgeInsets paddingMd = EdgeInsets.all(md);

  /// Uniform padding of 16.0 px.
  static const EdgeInsets paddingLg = EdgeInsets.all(lg);

  /// Uniform padding of 24.0 px.
  static const EdgeInsets paddingXl = EdgeInsets.all(xl);

  /// Horizontal padding of 8.0 px.
  static const EdgeInsets paddingHorizSm = EdgeInsets.symmetric(horizontal: sm);

  /// Horizontal padding of 16.0 px.
  static const EdgeInsets paddingHorizLg = EdgeInsets.symmetric(horizontal: lg);

  /// Horizontal padding of 24.0 px.
  static const EdgeInsets paddingHorizXl = EdgeInsets.symmetric(horizontal: xl);

  /// Vertical padding of 8.0 px.
  static const EdgeInsets paddingVertSm = EdgeInsets.symmetric(vertical: sm);

  /// Vertical padding of 16.0 px.
  static const EdgeInsets paddingVertLg = EdgeInsets.symmetric(vertical: lg);

  // ---------------------------------------------------------------------------
  // SIZEDBOX GAPS
  // ---------------------------------------------------------------------------

  /// Vertical gap of 4.0 px.
  static const Widget vGap4 = SizedBox(height: xs);

  /// Vertical gap of 8.0 px.
  static const Widget vGap8 = SizedBox(height: sm);

  /// Vertical gap of 12.0 px.
  static const Widget vGap12 = SizedBox(height: md);

  /// Vertical gap of 16.0 px.
  static const Widget vGap16 = SizedBox(height: lg);

  /// Vertical gap of 24.0 px.
  static const Widget vGap24 = SizedBox(height: xl);

  /// Horizontal gap of 4.0 px.
  static const Widget hGap4 = SizedBox(width: xs);

  /// Horizontal gap of 8.0 px.
  static const Widget hGap8 = SizedBox(width: sm);

  /// Horizontal gap of 12.0 px.
  static const Widget hGap12 = SizedBox(width: md);

  /// Horizontal gap of 16.0 px.
  static const Widget hGap16 = SizedBox(width: lg);

  /// Horizontal gap of 24.0 px.
  static const Widget hGap24 = SizedBox(width: xl);
}
