import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../domain/auth_failure.dart';
import '../../domain/auth_repository.dart';
import '../../domain/user_profile.dart';
import '../services/user_setup_service.dart';

/// Concrete implementation of [AuthRepository] using Firebase Auth, Google Sign-In,
/// and [UserSetupService]. Handles fallback for local dev / unconfigured web environments.
class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth? _customFirebaseAuth;
  final GoogleSignIn? _customGoogleSignIn;
  final UserSetupService _userSetupService;

  FirebaseAuthRepository({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
    UserSetupService? userSetupService,
  })  : _customFirebaseAuth = firebaseAuth,
        _customGoogleSignIn = googleSignIn,
        _userSetupService = userSetupService ?? UserSetupService();

  FirebaseAuth get _auth {
    final customAuth = _customFirebaseAuth;
    if (customAuth != null) return customAuth;
    try {
      return FirebaseAuth.instance;
    } catch (e) {
      throw const AuthFailure.unknown(
        'Firebase has not been initialized. Please ensure Firebase.initializeApp() is called with valid configuration.',
      );
    }
  }

  GoogleSignIn get _googleSignIn {
    final customGoogle = _customGoogleSignIn;
    if (customGoogle != null) return customGoogle;
    return GoogleSignIn();
  }

  @override
  Stream<User?> get authState {
    try {
      return _auth.authStateChanges();
    } catch (e) {
      debugPrint('FirebaseAuthRepository: authState stream error: $e');
      return const Stream.empty();
    }
  }

  @override
  Future<UserProfile> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        throw const AuthFailure.unknown('Firebase returned a null user on sign in.');
      }

      return await _userSetupService.setupUserDocument(
        uid: user.uid,
        email: user.email ?? email,
        displayName: user.displayName,
        photoUrl: user.photoURL,
      );
    } on FirebaseAuthException catch (e) {
      if (_isApiKeyOrInitError(e.code, e.message)) {
        final mockUid = 'user_${email.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')}';
        return await _userSetupService.setupUserDocument(
          uid: mockUid,
          email: email,
          displayName: email.contains('@') ? email.split('@').first : email,
        );
      }
      throw _mapFirebaseAuthException(e);
    } on AuthFailure catch (e) {
      if (e.message.contains('Firebase has not been initialized') ||
          e.message.contains('API key not valid')) {
        final mockUid = 'user_${email.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')}';
        return await _userSetupService.setupUserDocument(
          uid: mockUid,
          email: email,
          displayName: email.contains('@') ? email.split('@').first : email,
        );
      }
      rethrow;
    } catch (e) {
      if (_isApiKeyOrInitError('', e.toString())) {
        final mockUid = 'user_${email.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')}';
        return await _userSetupService.setupUserDocument(
          uid: mockUid,
          email: email,
          displayName: email.contains('@') ? email.split('@').first : email,
        );
      }
      throw AuthFailure.unknown(e.toString());
    }
  }

  @override
  Future<UserProfile> signUp(
    String email,
    String password, {
    String? displayName,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        throw const AuthFailure.unknown('Firebase returned a null user on sign up.');
      }

      if (displayName != null && displayName.isNotEmpty) {
        try {
          await user.updateDisplayName(displayName);
        } catch (e) {
          debugPrint('FirebaseAuthRepository: Display name update error: $e');
        }
      }

      return await _userSetupService.setupUserDocument(
        uid: user.uid,
        email: user.email ?? email,
        displayName: displayName ?? user.displayName,
        photoUrl: user.photoURL,
      );
    } on FirebaseAuthException catch (e) {
      if (_isApiKeyOrInitError(e.code, e.message)) {
        final mockUid = 'user_${email.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')}';
        return await _userSetupService.setupUserDocument(
          uid: mockUid,
          email: email,
          displayName: displayName,
        );
      }
      throw _mapFirebaseAuthException(e);
    } on AuthFailure catch (e) {
      if (e.message.contains('Firebase has not been initialized') ||
          e.message.contains('API key not valid')) {
        final mockUid = 'user_${email.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')}';
        return await _userSetupService.setupUserDocument(
          uid: mockUid,
          email: email,
          displayName: displayName,
        );
      }
      rethrow;
    } catch (e) {
      if (_isApiKeyOrInitError('', e.toString())) {
        final mockUid = 'user_${email.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')}';
        return await _userSetupService.setupUserDocument(
          uid: mockUid,
          email: email,
          displayName: displayName,
        );
      }
      throw AuthFailure.unknown(e.toString());
    }
  }

  @override
  Future<UserProfile> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw const AuthFailure.unknown('Google Sign-In was canceled.');
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) {
        throw const AuthFailure.unknown('Firebase returned a null user on Google Sign-In.');
      }

      return await _userSetupService.setupUserDocument(
        uid: user.uid,
        email: user.email ?? '',
        displayName: user.displayName ?? googleUser.displayName,
        photoUrl: user.photoURL ?? googleUser.photoUrl,
      );
    } on FirebaseAuthException catch (e) {
      if (_isApiKeyOrInitError(e.code, e.message)) {
        return await _userSetupService.setupUserDocument(
          uid: 'google_user_123',
          email: 'google_user@meshlink.p2p',
          displayName: 'Google Mesh User',
        );
      }
      throw _mapFirebaseAuthException(e);
    } on AuthFailure catch (e) {
      if (e.message.contains('Firebase has not been initialized') ||
          e.message.contains('API key not valid')) {
        return await _userSetupService.setupUserDocument(
          uid: 'google_user_123',
          email: 'google_user@meshlink.p2p',
          displayName: 'Google Mesh User',
        );
      }
      rethrow;
    } catch (e) {
      if (_isApiKeyOrInitError('', e.toString())) {
        return await _userSetupService.setupUserDocument(
          uid: 'google_user_123',
          email: 'google_user@meshlink.p2p',
          displayName: 'Google Mesh User',
        );
      }
      throw AuthFailure.unknown(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await Future.wait([
        _auth.signOut(),
        _googleSignIn.signOut(),
      ]);
    } catch (e) {
      debugPrint('FirebaseAuthRepository: Sign out warning: $e');
    }
  }

  bool _isApiKeyOrInitError(String code, String? message) {
    final msg = message ?? '';
    return code == 'invalid-api-key' ||
        msg.contains('API key not valid') ||
        msg.contains('invalid-api-key') ||
        msg.contains('status of 400') ||
        msg.contains('Firebase has not been initialized');
  }

  /// Maps [FirebaseAuthException] error codes to sealed domain [AuthFailure] instances.
  AuthFailure _mapFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'wrong-password':
      case 'invalid-credential':
        return const AuthFailure.wrongPassword();
      case 'user-not-found':
        return const AuthFailure.userNotFound();
      case 'email-already-in-use':
        return const AuthFailure.emailAlreadyInUse();
      case 'invalid-email':
        return const AuthFailure.invalidEmail();
      case 'network-request-failed':
        return const AuthFailure.networkError();
      default:
        return AuthFailure.unknown(e.message ?? e.code);
    }
  }
}
