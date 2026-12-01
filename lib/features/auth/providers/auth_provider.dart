import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/auth_state.dart';

/// Provider for the [FirebaseAuth] instance. Returns null if Firebase is uninitialized.
final firebaseAuthProvider = Provider<FirebaseAuth?>((ref) {
  try {
    return FirebaseAuth.instance;
  } catch (_) {
    return null;
  }
});

/// Mock/In-Memory auth state stream controller for offline/test/demo mode.
final _demoAuthStateController = StreamController<AuthState>.broadcast();

/// In-memory current auth state for demo/offline fallback.
AuthState _currentDemoAuthState = const AuthState.unauthenticated();

/// Updates demo auth state globally for fallback redirection.
void setGlobalDemoAuthState(String userId, String email) {
  _currentDemoAuthState = AuthState.authenticated(
    userId: userId,
    email: email,
  );
  _demoAuthStateController.add(_currentDemoAuthState);
}

/// StreamProvider exposing [AuthState], derived from [FirebaseAuth.authStateChanges].
/// Yields [AuthState.unauthenticated] immediately and updates on auth state changes.
final authStateProvider = StreamProvider<AuthState>((ref) async* {
  yield _currentDemoAuthState;
  final firebaseAuth = ref.watch(firebaseAuthProvider);

  if (firebaseAuth != null) {
    try {
      await for (final user in firebaseAuth.authStateChanges()) {
        if (user != null) {
          yield AuthState.authenticated(
            userId: user.uid,
            email: user.email ?? 'user@meshlink.p2p',
          );
        } else {
          yield _currentDemoAuthState;
        }
      }
    } catch (_) {
      await for (final state in _demoAuthStateController.stream) {
        yield state;
      }
    }
  } else {
    await for (final state in _demoAuthStateController.stream) {
      yield state;
    }
  }
});

/// Controller to perform authentication actions (login/logout).
class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState.unauthenticated();

  /// Log in as guest or demo user.
  Future<void> signInAsGuest() async {
    final firebaseAuth = ref.read(firebaseAuthProvider);
    if (firebaseAuth != null) {
      try {
        await firebaseAuth.signInAnonymously();
        return;
      } catch (_) {}
    }
    // Fallback for demo mode
    setGlobalDemoAuthState('guest_12345', 'guest@meshlink.p2p');
    state = _currentDemoAuthState;
  }

  /// Sign out.
  Future<void> signOut() async {
    final firebaseAuth = ref.read(firebaseAuthProvider);
    if (firebaseAuth != null) {
      try {
        await firebaseAuth.signOut();
      } catch (_) {}
    }
    _currentDemoAuthState = const AuthState.unauthenticated();
    state = _currentDemoAuthState;
    _demoAuthStateController.add(_currentDemoAuthState);
  }
}

/// Provider for [AuthController].
final authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);
