import 'package:cloud_firestore/cloud_firestore.dart';

/// User profile data model stored in Firestore (`users/$uid`).
class UserProfile {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final String? fcmToken;
  final String? x25519PublicKey;
  final DateTime? lastSeen;

  const UserProfile({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.fcmToken,
    this.x25519PublicKey,
    this.lastSeen,
  });

  /// Converts model instance to Firestore JSON payload.
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'fcmToken': fcmToken,
      'x25519PublicKey': x25519PublicKey,
      'lastSeen': lastSeen != null ? Timestamp.fromDate(lastSeen!) : FieldValue.serverTimestamp(),
    };
  }

  /// Deserializes model instance from Firestore map data.
  factory UserProfile.fromMap(Map<String, dynamic> map, String uid) {
    return UserProfile(
      uid: uid,
      email: map['email'] as String? ?? '',
      displayName: map['displayName'] as String?,
      photoUrl: map['photoUrl'] as String?,
      fcmToken: map['fcmToken'] as String?,
      x25519PublicKey: map['x25519PublicKey'] as String?,
      lastSeen: map['lastSeen'] is Timestamp
          ? (map['lastSeen'] as Timestamp).toDate()
          : null,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserProfile &&
        other.uid == uid &&
        other.email == email &&
        other.displayName == displayName &&
        other.photoUrl == photoUrl &&
        other.fcmToken == fcmToken &&
        other.x25519PublicKey == x25519PublicKey;
  }

  @override
  int get hashCode => Object.hash(
        uid,
        email,
        displayName,
        photoUrl,
        fcmToken,
        x25519PublicKey,
      );
}
