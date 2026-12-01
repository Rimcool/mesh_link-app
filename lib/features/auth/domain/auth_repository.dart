import 'package:firebase_auth/firebase_auth.dart';
import 'user_profile.dart';

/// Contract interface for authentication repository operations.
abstract interface class AuthRepository {
  /// Signs in user with [email] and [password].
  Future<UserProfile> signIn(String email, String password);

  /// Signs up new user with [email], [password], and optional [displayName].
  Future<UserProfile> signUp(String email, String password, {String? displayName});

  /// Signs in user via Google OAuth flow.
  Future<UserProfile> signInWithGoogle();

  /// Signs out the currently authenticated user.
  Future<void> signOut();

  /// Stream emitting changes to the current [User] authentication status.
  Stream<User?> get authState;
}
