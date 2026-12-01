import 'package:flutter_test/flutter_test.dart';
import 'package:mesh_link/features/auth/domain/auth_state.dart';
import 'package:mesh_link/routing/redirect_logic.dart';

void main() {
  group('resolveRedirect Pure Function Tests', () {
    test('Should return /splash when AuthState is initial', () {
      const state = AuthState.initial();
      
      expect(resolveRedirect(state, false), equals('/splash'));
      expect(resolveRedirect(state, true), equals('/splash'));
      expect(resolveRedirect(state, false, currentLocation: '/splash'), isNull);
    });

    test('Should return /onboarding when unauthenticated and hasOnboarded is false', () {
      const state = AuthState.unauthenticated();
      
      expect(resolveRedirect(state, false), equals('/onboarding'));
      expect(
        resolveRedirect(state, false, currentLocation: '/onboarding'),
        isNull,
      );
    });

    test('Should return /auth when unauthenticated and hasOnboarded is true', () {
      const state = AuthState.unauthenticated();
      
      expect(resolveRedirect(state, true), equals('/auth'));
      expect(
        resolveRedirect(state, true, currentLocation: '/auth'),
        isNull,
      );
    });

    test('Should return / when user is authenticated regardless of hasOnboarded', () {
      const state = AuthState.authenticated(userId: 'user_123');
      
      expect(resolveRedirect(state, false), equals('/'));
      expect(resolveRedirect(state, true), equals('/'));
      expect(
        resolveRedirect(state, false, currentLocation: '/'),
        isNull,
      );
      expect(
        resolveRedirect(state, true, currentLocation: '/home'),
        isNull,
      );
    });
  });
}
