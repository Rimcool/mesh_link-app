import 'dart:ui';
import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../app_spacing.dart';

/// A glassmorphic card widget designed for the Kawaii Dark theme.
///
/// Features:
/// - Frosted glass effect using [BackdropFilter] with customizable blur.
/// - Translucent white background with 12% opacity by default.
/// - Smooth 20px border radius.
/// - Soft pastel pink and blue translucent border gradient or glass stroke.
///
/// Example:
/// ```dart
/// KawaiiCard(
///   child: Text('Frosted glass messenger bubble!'),
/// )
/// ```
class KawaiiCard extends StatelessWidget {
  /// The widget content inside the card.
  final Widget child;

  /// Background fill color with opacity. Defaults to white 12% opacity (`Colors.white.withOpacity(0.12)`).
  final Color? backgroundColor;

  /// Blur intensity for [BackdropFilter]. Defaults to `12.0`.
  final double blurSigma;

  /// Border radius of the glass card. Defaults to 20px (`BorderRadius.circular(20.0)`).
  final BorderRadius borderRadius;

  /// Card content inner padding. Defaults to 16px (`AppSpacing.paddingLg`).
  final EdgeInsetsGeometry padding;

  /// Card outer margin.
  final EdgeInsetsGeometry? margin;

  /// Custom border color. If null, a subtle frosted pastel gradient/translucent border is used.
  final Color? borderColor;

  /// Border width. Defaults to 1.0px.
  final double borderWidth;

  /// Optional width of card.
  final double? width;

  /// Optional height of card.
  final double? height;

  /// Optional tap callback.
  final VoidCallback? onTap;

  /// Whether to display a soft pastel glow shadow behind the card. Defaults to `true`.
  final bool enableGlow;

  /// Creates a [KawaiiCard] widget.
  const KawaiiCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.blurSigma = 12.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(20.0)),
    this.padding = AppSpacing.paddingLg,
    this.margin,
    this.borderColor,
    this.borderWidth = 1.0,
    this.width,
    this.height,
    this.onTap,
    this.enableGlow = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBgColor = backgroundColor ?? Colors.white.withOpacity(0.12);

    Widget cardContent = Container(
      width: width,
      height: height,
      padding: padding,
      child: child,
    );

    if (onTap != null) {
      cardContent = InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        child: cardContent,
      );
    }

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: enableGlow
            ? [
                BoxShadow(
                  color: AppColors.kawaiiPastelPink.withOpacity(0.12),
                  blurRadius: 20.0,
                  spreadRadius: -2.0,
                ),
                BoxShadow(
                  color: AppColors.kawaiiPastelBlue.withOpacity(0.10),
                  blurRadius: 16.0,
                  spreadRadius: -4.0,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Container(
            decoration: BoxDecoration(
              color: effectiveBgColor,
              borderRadius: borderRadius,
              border: Border.all(
                color: borderColor ?? AppColors.kawaiiGlassBorder,
                width: borderWidth,
              ),
            ),
            child: cardContent,
          ),
        ),
      ),
    );
  }
}
