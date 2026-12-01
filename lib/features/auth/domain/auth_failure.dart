/// Sealed hierarchy representing domain-level authentication failures.
sealed class AuthFailure implements Exception {
  final String message;
  const AuthFailure(this.message);

  /// Failure thrown when password provided is incorrect.
  const factory AuthFailure.wrongPassword([String? message]) = _WrongPasswordFailure;

  /// Failure thrown when user account is not found.
  const factory AuthFailure.userNotFound([String? message]) = _UserNotFoundFailure;

  /// Failure thrown when network connection error occurs.
  const factory AuthFailure.networkError([String? message]) = _NetworkErrorFailure;

  /// Failure thrown when creating account with an email that is already registered.
  const factory AuthFailure.emailAlreadyInUse([String? message]) = _EmailAlreadyInUseFailure;

  /// Failure thrown when email address format is invalid.
  const factory AuthFailure.invalidEmail([String? message]) = _InvalidEmailFailure;

  /// Generic/unknown failure with custom detail message.
  const factory AuthFailure.unknown([String? message]) = _UnknownAuthFailure;
}

class _WrongPasswordFailure extends AuthFailure {
  const _WrongPasswordFailure([String? message])
      : super(message ?? 'Incorrect password. Please try again.');
}

class _UserNotFoundFailure extends AuthFailure {
  const _UserNotFoundFailure([String? message])
      : super(message ?? 'No account found with this email address.');
}

class _NetworkErrorFailure extends AuthFailure {
  const _NetworkErrorFailure([String? message])
      : super(message ?? 'Network connection failed. Check your internet access.');
}

class _EmailAlreadyInUseFailure extends AuthFailure {
  const _EmailAlreadyInUseFailure([String? message])
      : super(message ?? 'An account already exists with this email address.');
}

class _InvalidEmailFailure extends AuthFailure {
  const _InvalidEmailFailure([String? message])
      : super(message ?? 'Invalid email address format.');
}

class _UnknownAuthFailure extends AuthFailure {
  const _UnknownAuthFailure([String? message])
      : super(message ?? 'An unexpected error occurred during authentication.');
}
