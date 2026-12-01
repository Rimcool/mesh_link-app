import 'package:flutter_test/flutter_test.dart';
import 'package:mesh_link/features/auth/domain/auth_failure.dart';
import 'package:mesh_link/features/auth/domain/user_profile.dart';
import 'package:mesh_link/features/auth/presentation/auth_form_state.dart';

void main() {
  group('Auth Feature Domain Tests', () {
    test('AuthFailure sealed hierarchy message verification', () {
      const wrongPass = AuthFailure.wrongPassword();
      expect(wrongPass.message, contains('Incorrect password'));

      const userNotFound = AuthFailure.userNotFound();
      expect(userNotFound.message, contains('No account found'));

      const networkErr = AuthFailure.networkError();
      expect(networkErr.message, contains('Network connection failed'));

      const emailInUse = AuthFailure.emailAlreadyInUse();
      expect(emailInUse.message, contains('already exists'));

      const invalidEmail = AuthFailure.invalidEmail();
      expect(invalidEmail.message, contains('Invalid email'));

      const customUnknown = AuthFailure.unknown('Custom error');
      expect(customUnknown.message, equals('Custom error'));
    });

    test('UserProfile serialization & equality', () {
      final now = DateTime.now();
      final profile = UserProfile(
        uid: 'user_999',
        email: 'test@meshlink.p2p',
        displayName: 'TestUser',
        fcmToken: 'token_abc',
        x25519PublicKey: 'pubkey_xyz',
        lastSeen: now,
      );

      final map = profile.toMap();
      expect(map['uid'], equals('user_999'));
      expect(map['email'], equals('test@meshlink.p2p'));
      expect(map['displayName'], equals('TestUser'));
      expect(map['fcmToken'], equals('token_abc'));
      expect(map['x25519PublicKey'], equals('pubkey_xyz'));

      final restored = UserProfile.fromMap(map, 'user_999');
      expect(restored.uid, equals('user_999'));
      expect(restored.email, equals('test@meshlink.p2p'));
      expect(restored.displayName, equals('TestUser'));
    });

    test('AuthFormState copyWith state updates', () {
      const state = AuthFormState();
      expect(state.isSignUp, isFalse);
      expect(state.isSubmitting, isFalse);

      final updated = state.copyWith(
        email: 'user@mesh.p2p',
        isSignUp: true,
        isSubmitting: true,
      );

      expect(updated.email, equals('user@mesh.p2p'));
      expect(updated.isSignUp, isTrue);
      expect(updated.isSubmitting, isTrue);
    });
  });
}
