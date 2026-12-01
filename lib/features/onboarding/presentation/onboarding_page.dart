import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../constants/app_strings.dart';
import '../../../theme/theme.dart';
import '../providers/onboarding_provider.dart';

/// Onboarding screen featuring a 3-page horizontal slide flow explaining
/// Offline Mesh Chat, AES-256 Encryption, and Zero Servers.
///
/// Uses [RetroWindow] for each slide card and persists completion state in [SharedPreferences].
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingSlideData> _slides = const [
    _OnboardingSlideData(
      titleBarText: 'SLIDE_01.TXT',
      icon: Icons.cell_tower_rounded,
      title: AppStrings.slide1Title,
      description: AppStrings.slide1Description,
      accentColor: AppColors.retroCyan,
    ),
    _OnboardingSlideData(
      titleBarText: 'SLIDE_02.TXT',
      icon: Icons.security_rounded,
      title: AppStrings.slide2Title,
      description: AppStrings.slide2Description,
      accentColor: AppColors.retroPink,
    ),
    _OnboardingSlideData(
      titleBarText: 'SLIDE_03.TXT',
      icon: Icons.cloud_off_rounded,
      title: AppStrings.slide3Title,
      description: AppStrings.slide3Description,
      accentColor: AppColors.retroYellow,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeAndNavigate();
    }
  }

  void _completeAndNavigate() {
    ref.read(onboardingProvider.notifier).completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('ONBOARDING_FLOW.EXE', style: theme.textTheme.headlineSmall),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: AppSpacing.paddingHorizSm,
            child: TextButton(
              onPressed: _completeAndNavigate,
              child: const Text(AppStrings.skip),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.paddingLg,
          child: Column(
            children: [
              // Page Count Indicator
              Text(
                'PAGE ${_currentPage + 1} OF ${_slides.length}',
                style: theme.textTheme.labelMedium?.copyWith(
                  fontFamily: AppTypography.fontMonospace,
                  letterSpacing: 1.0,
                ),
              ),

              AppSpacing.vGap16,

              // PageView with RetroWindow Slide Cards
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                      child: Center(
                        child: RetroWindow(
                          title: slide.titleBarText,
                          bodyPadding: AppSpacing.paddingXl,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Slide Feature Icon Avatar
                              CircleAvatar(
                                radius: 40,
                                backgroundColor: slide.accentColor,
                                child: Icon(
                                  slide.icon,
                                  size: 44,
                                  color: AppColors.retroInk,
                                ),
                              ),
                              AppSpacing.vGap24,
                              // Title
                              Text(
                                slide.title,
                                style: theme.textTheme.headlineMedium,
                                textAlign: TextAlign.center,
                              ),
                              AppSpacing.vGap16,
                              // Description
                              Text(
                                slide.description,
                                style: theme.textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              AppSpacing.vGap16,

              // Dots Indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                  (index) => _buildDotIndicator(index, theme),
                ),
              ),

              AppSpacing.vGap24,

              // Bottom Action Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Skip button
                  OutlinedButton(
                    onPressed: _completeAndNavigate,
                    child: const Text(AppStrings.skip),
                  ),

                  // Next / Get Started button
                  ElevatedButton(
                    onPressed: _onNextPressed,
                    child: Text(
                      _currentPage == _slides.length - 1
                          ? AppStrings.getStarted
                          : AppStrings.next,
                    ),
                  ),
                ],
              ),
              AppSpacing.vGap8,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDotIndicator(int index, ThemeData theme) {
    final isActive = index == _currentPage;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      width: isActive ? 24.0 : 10.0,
      height: 10.0,
      decoration: BoxDecoration(
        color: isActive ? theme.colorScheme.primary : theme.colorScheme.outline.withOpacity(0.3),
        borderRadius: BorderRadius.circular(5.0),
        border: Border.all(
          color: theme.colorScheme.outline,
          width: 1.0,
        ),
      ),
    );
  }
}

class _OnboardingSlideData {
  final String titleBarText;
  final IconData icon;
  final String title;
  final String description;
  final Color accentColor;

  const _OnboardingSlideData({
    required this.titleBarText,
    required this.icon,
    required this.title,
    required this.description,
    required this.accentColor,
  });
}
