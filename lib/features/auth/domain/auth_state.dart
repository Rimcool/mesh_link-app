/// Status of authentication state.
enum AuthStateStatus {
  /// App is checking authentication state or initial loading.
  initial,

  /// User is not authenticated.
  unauthenticated,

  /// User is authenticated.
  authenticated,
}

/// Immutable model representing the authentication state of the user.
class AuthState {
  /// The current status of authentication.
  final AuthStateStatus status;

  /// User ID if authenticated.
  final String? userId;

  /// User email or display identifier if authenticated.
  final String? email;

  /// Creates an instance of [AuthState].
  const AuthState({
    required this.status,
    this.userId,
    this.email,
  });

  /// Initial state constructor.
  const AuthState.initial()
      : status = AuthStateStatus.initial,
        userId = null,
        email = null;

  /// Unauthenticated state constructor.
  const AuthState.unauthenticated()
      : status = AuthStateStatus.unauthenticated,
        userId = null,
        email = null;

  /// Authenticated state constructor.
  const AuthState.authenticated({
    required String userId,
    String? email,
  })  : status = AuthStateStatus.authenticated,
        userId = userId,
        email = email;

  /// Returns true if the user is authenticated.
  bool get isAuthenticated => status == AuthStateStatus.authenticated;

  /// Returns true if the user is unauthenticated.
  bool get isUnauthenticated => status == AuthStateStatus.unauthenticated;

  /// Returns true if authentication state is initial or loading.
  bool get isInitial => status == AuthStateStatus.initial;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthState &&
        other.status == status &&
        other.userId == userId &&
        other.email == email;
  }

  @override
  int get hashCode => Object.hash(status, userId, email);

  @override
  String toString() => 'AuthState(status: $status, userId: $userId, email: $email)';
}
