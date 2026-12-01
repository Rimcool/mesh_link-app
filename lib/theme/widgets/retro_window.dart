import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../app_spacing.dart';
import '../app_typography.dart';

/// A retro desktop window widget styled with a chunky ink outline, hard outer shadow,
/// and a title bar containing three 10px dots (close, minimize, maximize) with ink outlines.
///
/// Example:
/// ```dart
/// RetroWindow(
///   title: 'CHAT_LOG.TXT',
///   onCloseTap: () => print('Closed'),
///   child: Text('Hello World!'),
/// )
/// ```
class RetroWindow extends StatelessWidget {
  /// The title displayed in the center or left of the window title bar.
  final String? title;

  /// Custom widget title if [title] String is not sufficient.
  final Widget? titleWidget;

  /// Main content inside the retro window.
  final Widget child;

  /// Optional leading widget in title bar.
  final Widget? leading;

  /// Optional trailing widgets in title bar.
  final List<Widget>? actions;

  /// Callback when the close dot (red dot) is tapped.
  final VoidCallback? onCloseTap;

  /// Callback when the minimize dot (yellow dot) is tapped.
  final VoidCallback? onMinimizeTap;

  /// Callback when the maximize dot (green dot) is tapped.
  final VoidCallback? onMaximizeTap;

  /// Background color of the window container. Defaults to cream `#F2EEE4`.
  final Color? backgroundColor;

  /// Background color of the title bar. Defaults to [backgroundColor] or surface color.
  final Color? titleBarColor;

  /// Border and text ink color. Defaults to `#1A1A1A`.
  final Color inkColor;

  /// Border width for the window container and title bar. Defaults to 1.5px.
  final double borderWidth;

  /// Hard outer shadow offset bottom-right. Defaults to `Offset(4.0, 4.0)`.
  final Offset shadowOffset;

  /// Hard outer shadow color. Defaults to [inkColor].
  final Color? shadowColor;

  /// Content inner padding inside the window body.
  final EdgeInsetsGeometry bodyPadding;

  /// Title bar vertical/horizontal padding.
  final EdgeInsetsGeometry titleBarPadding;

  /// Corner border radius. Defaults to `BorderRadius.circular(2.0)`.
  final BorderRadius borderRadius;

  /// Whether to show the three 10px dots in title bar. Defaults to `true`.
  final bool showTitleDots;

  /// Creates a [RetroWindow] widget.
  const RetroWindow({
    super.key,
    required this.child,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.onCloseTap,
    this.onMinimizeTap,
    this.onMaximizeTap,
    this.backgroundColor,
    this.titleBarColor,
    this.inkColor = AppColors.retroInk,
    this.borderWidth = 1.5,
    this.shadowOffset = const Offset(4.0, 4.0),
    this.shadowColor,
    this.bodyPadding = AppSpacing.paddingLg,
    this.titleBarPadding = const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
    this.borderRadius = const BorderRadius.all(Radius.circular(2.0)),
    this.showTitleDots = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBgColor = backgroundColor ?? Theme.of(context).cardColor;
    final effectiveShadowColor = shadowColor ?? inkColor;

    return Container(
      decoration: BoxDecoration(
        color: effectiveBgColor,
        borderRadius: borderRadius,
        border: Border.all(
          color: inkColor,
          width: borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: effectiveShadowColor,
            offset: shadowOffset,
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title bar row
            _buildTitleBar(context),
            // Divider line separating title bar and body content
            Container(
              height: borderWidth,
              color: inkColor,
            ),
            // Body content
            Padding(
              padding: bodyPadding,
              child: child,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleBar(BuildContext context) {
    final effectiveTitleBarColor = titleBarColor ?? backgroundColor ?? AppColors.retroCreamSurface;

    return Container(
      color: effectiveTitleBarColor,
      padding: titleBarPadding,
      child: Row(
        children: [
          if (showTitleDots) ...[
            _buildDotsRow(),
            const SizedBox(width: AppSpacing.sm),
          ],
          if (leading != null) ...[
            leading!,
            const SizedBox(width: AppSpacing.xs),
          ],
          Expanded(
            child: titleWidget ??
                (title != null
                    ? Text(
                        title!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: AppTypography.fontMonospace,
                          fontSize: 13.0,
                          fontWeight: FontWeight.w700,
                          color: inkColor,
                          letterSpacing: 0.5,
                        ),
                      )
                    : const SizedBox.shrink()),
          ),
          if (actions != null) ...actions!,
        ],
      ),
    );
  }

  /// Builds three 10px dots (close/min/max) with 1px ink outline style.
  Widget _buildDotsRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _WindowDot(
          color: AppColors.dotClose,
          inkColor: inkColor,
          onTap: onCloseTap,
          tooltip: 'Close',
        ),
        const SizedBox(width: 6.0),
        _WindowDot(
          color: AppColors.dotMinimize,
          inkColor: inkColor,
          onTap: onMinimizeTap,
          tooltip: 'Minimize',
        ),
        const SizedBox(width: 6.0),
        _WindowDot(
          color: AppColors.dotMaximize,
          inkColor: inkColor,
          onTap: onMaximizeTap,
          tooltip: 'Maximize',
        ),
      ],
    );
  }
}

/// A 10px circular dot widget with an ink outline style.
class _WindowDot extends StatelessWidget {
  final Color color;
  final Color inkColor;
  final VoidCallback? onTap;
  final String tooltip;

  const _WindowDot({
    required this.color,
    required this.inkColor,
    this.onTap,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final dotWidget = Container(
      width: 10.0,
      height: 10.0,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: inkColor,
          width: 1.0,
        ),
      ),
    );

    if (onTap == null) {
      return dotWidget;
    }

    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: dotWidget,
        ),
      ),
    );
  }
}
