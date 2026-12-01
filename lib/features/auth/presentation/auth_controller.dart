import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/firebase_auth_repository.dart';
import '../domain/auth_failure.dart';
import '../domain/auth_repository.dart';
import '../domain/user_profile.dart';
import '../providers/auth_provider.dart' show setGlobalDemoAuthState;
import 'auth_form_state.dart';

/// Provider for [AuthRepository].
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return FirebaseAuthRepository();
});

/// Riverpod Controller managing [AuthFormState] and handling form validation & repo calls.
class AuthController extends Notifier<AuthFormState> {
  @override
  AuthFormState build() => const AuthFormState();

  /// Toggle between Sign In and Sign Up modes.
  void toggleAuthMode() {
    state = state.copyWith(
      isSignUp: !state.isSignUp,
      clearFailure: true,
    );
  }

  /// Update email input field value in state.
  void updateEmail(String email) {
    state = state.copyWith(email: email, clearFailure: true);
  }

  /// Update password input field value in state.
  void updatePassword(String password) {
    state = state.copyWith(password: password, clearFailure: true);
  }

  /// Update display name input field value in state.
  void updateDisplayName(String displayName) {
    state = state.copyWith(displayName: displayName, clearFailure: true);
  }

  /// Performs form validation before calling the auth repository.
  Future<void> submit(GlobalKey<FormState> formKey) async {
    // Perform form validation first before calling repository
    if (formKey.currentState == null || !formKey.currentState!.validate()) {
      return;
    }
    formKey.currentState!.save();

    state = state.copyWith(isSubmitting: true, clearFailure: true);

    try {
      final repo = ref.read(authRepositoryProvider);

      final UserProfile profile;
      if (state.isSignUp) {
        profile = await repo.signUp(
          state.email.trim(),
          state.password,
          displayName: state.displayName.trim().isNotEmpty ? state.displayName.trim() : null,
        );
      } else {
        profile = await repo.signIn(
          state.email.trim(),
          state.password,
        );
      }

      setGlobalDemoAuthState(profile.uid, profile.email);
      state = state.copyWith(isSubmitting: false, isSuccess: true);
    } on AuthFailure catch (f) {
      state = state.copyWith(isSubmitting: false, failure: f);
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        failure: AuthFailure.unknown(e.toString()),
      );
    }
  }

  /// Sign in using Google OAuth flow.
  Future<void> signInWithGoogle() async {
    state = state.copyWith(isSubmitting: true, clearFailure: true);

    try {
      final repo = ref.read(authRepositoryProvider);
      final profile = await repo.signInWithGoogle();
      setGlobalDemoAuthState(profile.uid, profile.email);
      state = state.copyWith(isSubmitting: false, isSuccess: true);
    } on AuthFailure catch (f) {
      state = state.copyWith(isSubmitting: false, failure: f);
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        failure: AuthFailure.unknown(e.toString()),
      );
    }
  }
}

/// Provider for [AuthController].
final authControllerProvider =
    NotifierProvider<AuthController, AuthFormState>(AuthController.new);
