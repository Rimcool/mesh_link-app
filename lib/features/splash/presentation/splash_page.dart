import 'package:flutter/material.dart';
import '../../../constants/app_strings.dart';
import '../../../theme/theme.dart';

/// Splash screen widget.
///
/// Displays the app logo (pixel-art butterfly PNG asset) and splash text.
/// Enforces a minimum 1.2s display duration before router redirects to onboarding,
/// auth, or home screen.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: AppSpacing.paddingXl,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Retro Window wrapping the Pixel-Art Butterfly Logo
              RetroWindow(
                showTitleDots: true,
                title: 'SPLASH.EXE',
                bodyPadding: AppSpacing.paddingXl,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Pixel-Art Butterfly PNG Asset
                    Image.asset(
                      'assets/images/butterfly.png',
                      width: 96.0,
                      height: 96.0,
                      filterQuality: FilterQuality.none, // Preserve pixel art crispness
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.flutter_dash_rounded,
                          size: 80.0,
                          color: AppColors.retroPink,
                        );
                      },
                    ),
                    AppSpacing.vGap16,
                    Text(
                      AppStrings.appName,
                      style: theme.textTheme.displaySmall,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.vGap8,
                    Text(
                      AppStrings.appTagline,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              AppSpacing.vGap24,

              // Loading Indicator & Subtitle
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                    ),
                  ),
                  AppSpacing.hGap12,
                  Text(
                    AppStrings.splashLoading,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
