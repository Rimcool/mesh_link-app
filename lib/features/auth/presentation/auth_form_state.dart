import '../domain/auth_failure.dart';

/// Immutable state class representing the Auth Form UI state.
class AuthFormState {
  final String email;
  final String password;
  final String displayName;
  final bool isSignUp;
  final bool isSubmitting;
  final AuthFailure? failure;
  final bool isSuccess;

  const AuthFormState({
    this.email = '',
    this.password = '',
    this.displayName = '',
    this.isSignUp = false,
    this.isSubmitting = false,
    this.failure,
    this.isSuccess = false,
  });

  AuthFormState copyWith({
    String? email,
    String? password,
    String? displayName,
    bool? isSignUp,
    bool? isSubmitting,
    AuthFailure? failure,
    bool clearFailure = false,
    bool? isSuccess,
  }) {
    return AuthFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      displayName: displayName ?? this.displayName,
      isSignUp: isSignUp ?? this.isSignUp,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      failure: clearFailure ? null : (failure ?? this.failure),
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthFormState &&
        other.email == email &&
        other.password == password &&
        other.displayName == displayName &&
        other.isSignUp == isSignUp &&
        other.isSubmitting == isSubmitting &&
        other.failure == failure &&
        other.isSuccess == isSuccess;
  }

  @override
  int get hashCode => Object.hash(
        email,
        password,
        displayName,
        isSignUp,
        isSubmitting,
        failure,
        isSuccess,
      );
}
