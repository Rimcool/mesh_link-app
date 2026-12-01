import '../features/auth/domain/auth_state.dart';

/// Pure function that determines the target navigation path based on user
/// authentication state and onboarding completion status.
///
/// Parameters:
/// - [state]: The current [AuthState] (initial, unauthenticated, authenticated).
/// - [hasOnboarded]: Whether the user has completed onboarding (persisted in SharedPreferences).
/// - [currentLocation]: Optional current route path to avoid redundant redirection loops.
///
/// Returns:
/// - Target route string (`'/splash'`, `'/onboarding'`, `'/auth'`, or `'/'`), or `null` if no redirection is needed.
String? resolveRedirect(
  AuthState state,
  bool hasOnboarded, {
  String? currentLocation,
}) {
  // 1. Initial/Loading State -> Remain on or go to Splash
  if (state.isInitial) {
    if (currentLocation == '/splash') return null;
    return '/splash';
  }

  // 2. Authenticated User -> Navigate to Home ('/')
  if (state.isAuthenticated) {
    if (currentLocation == '/' || currentLocation == '/home') return null;
    return '/';
  }

  // 3. Unauthenticated User
  if (state.isUnauthenticated) {
    if (!hasOnboarded) {
      // First launch -> Onboarding flow
      if (currentLocation == '/onboarding') return null;
      return '/onboarding';
    } else {
      // Already onboarded -> Auth login page
      if (currentLocation == '/auth') return null;
      return '/auth';
    }
  }

  return null;
}
