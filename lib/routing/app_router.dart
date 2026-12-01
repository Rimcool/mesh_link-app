import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/domain/auth_state.dart';
import '../features/auth/presentation/auth_page.dart';
import '../features/auth/providers/auth_provider.dart';
import '../features/home/presentation/home_page.dart';
import '../features/onboarding/presentation/onboarding_page.dart';
import '../features/onboarding/providers/onboarding_provider.dart';
import '../features/splash/presentation/splash_page.dart';
import 'redirect_logic.dart';

/// FutureProvider that enforces a 1.2s minimum display duration for the splash screen.
final splashMinTimerProvider = FutureProvider<void>((ref) async {
  await Future.delayed(const Duration(milliseconds: 1200));
});

/// Listenable bridge to trigger GoRouter refresh whenever Riverpod providers update.
class _RouterRefreshNotifier extends ChangeNotifier {
  _RouterRefreshNotifier(Ref ref) {
    ref.listen<AsyncValue<void>>(splashMinTimerProvider, (_, __) => notifyListeners());
    ref.listen<AsyncValue<AuthState>>(authStateProvider, (_, __) => notifyListeners());
    ref.listen<bool>(onboardingProvider, (_, __) => notifyListeners());
  }
}

/// Provider exposing the configured [GoRouter] instance.
final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterRefreshNotifier(ref);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (BuildContext context, GoRouterState state) {
      final splashTimerAsync = ref.read(splashMinTimerProvider);
      
      // Keep on splash page until 1.2s minimum display time has elapsed
      if (splashTimerAsync.isLoading) {
        if (state.matchedLocation == '/splash') return null;
        return '/splash';
      }

      final authState = ref.read(authStateProvider).asData?.value ?? const AuthState.initial();
      final hasOnboarded = ref.read(onboardingProvider);

      return resolveRedirect(
        authState,
        hasOnboarded,
        currentLocation: state.matchedLocation,
      );
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => const AuthPage(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
});
