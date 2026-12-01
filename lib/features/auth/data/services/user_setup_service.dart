import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cryptography/cryptography.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../domain/user_profile.dart';

/// Service responsible for setting up user profile document in Firestore,
/// generating X25519 encryption keypair, storing private key securely,
/// and fetching FCM notification token.
class UserSetupService {
  final FirebaseFirestore? _customFirestore;
  final FirebaseMessaging? _customMessaging;
  final FlutterSecureStorage _secureStorage;

  UserSetupService({
    FirebaseFirestore? firestore,
    FirebaseMessaging? messaging,
    FlutterSecureStorage? secureStorage,
  })  : _customFirestore = firestore,
        _customMessaging = messaging,
        _secureStorage = secureStorage ?? const FlutterSecureStorage();

  FirebaseFirestore? get _firestore {
    if (_customFirestore != null) return _customFirestore;
    try {
      return FirebaseFirestore.instance;
    } catch (e) {
      debugPrint('UserSetupService: Firestore instance unavailable: $e');
      return null;
    }
  }

  FirebaseMessaging? get _messaging {
    if (_customMessaging != null) return _customMessaging;
    try {
      return FirebaseMessaging.instance;
    } catch (e) {
      debugPrint('UserSetupService: FirebaseMessaging instance unavailable: $e');
      return null;
    }
  }

  /// Creates or updates the user profile document in Firestore at `users/$uid`.
  /// Called automatically from the repository layer after successful sign-up or sign-in.
  Future<UserProfile> setupUserDocument({
    required String uid,
    required String email,
    String? displayName,
    String? photoUrl,
  }) async {
    // 1. Fetch FCM Token safely
    String? fcmToken;
    final messaging = _messaging;
    if (messaging != null) {
      try {
        // ignore: deprecated_member_use
      fcmToken = await messaging.getToken();
      } catch (e) {
        debugPrint('UserSetupService: FCM token fetch failed: $e');
      }
    }

    // 2. Generate or retrieve X25519 keypair
    String? x25519PublicKey;
    try {
      x25519PublicKey = await _getOrGenerateX25519PublicKey(uid);
    } catch (e) {
      debugPrint('UserSetupService: X25519 keypair generation failed: $e');
    }

    final effectiveDisplayName = displayName ?? (email.contains('@') ? email.split('@').first : email);

    // 3. Build document payload with server timestamp
    final userData = <String, dynamic>{
      'uid': uid,
      'email': email,
      'displayName': effectiveDisplayName,
      'photoUrl': photoUrl,
      'fcmToken': fcmToken,
      'x25519PublicKey': x25519PublicKey,
      'lastSeen': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    // 4. Save/Merge document into Firestore if available
    final firestore = _firestore;
    if (firestore != null) {
      try {
        final docRef = firestore.collection('users').doc(uid);
        await docRef.set(userData, SetOptions(merge: true));
      } catch (e) {
        debugPrint('UserSetupService: Firestore save error (continuing gracefully): $e');
      }
    }

    return UserProfile(
      uid: uid,
      email: email,
      displayName: effectiveDisplayName,
      photoUrl: photoUrl,
      fcmToken: fcmToken,
      x25519PublicKey: x25519PublicKey,
      lastSeen: DateTime.now(),
    );
  }

  /// Retrieves existing X25519 public key or generates a new X25519 keypair
  /// using the `cryptography` package.
  /// Private key is saved securely in [FlutterSecureStorage].
  Future<String> _getOrGenerateX25519PublicKey(String uid) async {
    final storageKey = 'x25519_private_key_$uid';
    String? existingPrivateKeyBase64;

    try {
      existingPrivateKeyBase64 = await _secureStorage.read(key: storageKey);
    } catch (e) {
      debugPrint('UserSetupService: Secure storage read error: $e');
    }

    final algorithm = X25519();

    if (existingPrivateKeyBase64 != null) {
      try {
        final privateKeyBytes = base64Decode(existingPrivateKeyBase64);
        final keyPair = await algorithm.newKeyPairFromSeed(privateKeyBytes);
        final publicKey = await keyPair.extractPublicKey();
        return base64Encode(publicKey.bytes);
      } catch (e) {
        debugPrint('UserSetupService: Failed to re-derive keypair from seed: $e');
      }
    }

    // Generate fresh keypair
    final keyPair = await algorithm.newKeyPair();
    final privateKeyBytes = await keyPair.extractPrivateKeyBytes();
    final publicKey = await keyPair.extractPublicKey();

    final privateKeyBase64 = base64Encode(privateKeyBytes);
    final publicKeyBase64 = base64Encode(publicKey.bytes);

    // Save private key in FlutterSecureStorage
    try {
      await _secureStorage.write(
        key: storageKey,
        value: privateKeyBase64,
      );
    } catch (e) {
      debugPrint('UserSetupService: Secure storage write error: $e');
    }

    return publicKeyBase64;
  }
}
