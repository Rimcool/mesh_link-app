import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider for [SharedPreferences] instance. Must be overridden in [ProviderScope].
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Initialize sharedPreferencesProvider in ProviderScope overrides');
});

/// Notifier to manage onboarding completion state persisted in [SharedPreferences].
class OnboardingNotifier extends Notifier<bool> {
  static const String _keyHasOnboarded = 'has_onboarded';

  @override
  bool build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return prefs.getBool(_keyHasOnboarded) ?? false;
  }

  /// Complete onboarding flow and persist state in [SharedPreferences].
  Future<void> completeOnboarding() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(_keyHasOnboarded, true);
    state = true;
  }

  /// Reset onboarding state (for testing or debugging).
  Future<void> resetOnboarding() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(_keyHasOnboarded, false);
    state = false;
  }
}

/// Provider for onboarding state.
final onboardingProvider =
    NotifierProvider<OnboardingNotifier, bool>(OnboardingNotifier.new);
