import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_strings.dart';
import '../../../theme/theme.dart';
import 'auth_controller.dart';

/// Retro-Kawaii Authentication screen containing Email/Password form fields,
/// eye icon password toggle, strict input validators, loading spinners,
/// and Google Sign-In button wrapped in [RetroWindow].
class AuthPage extends ConsumerStatefulWidget {
  const AuthPage({super.key});

  @override
  ConsumerState<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends ConsumerState<AuthPage> {
  final _formKey = GlobalKey<FormState>();

  /// Toggles visibility of password text.
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final formState = ref.watch(authControllerProvider);
    final controller = ref.read(authControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          formState.isSignUp ? 'REGISTER_ACCOUNT.EXE' : AppStrings.authTitle,
          style: theme.textTheme.headlineSmall,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: AppSpacing.paddingLg,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: RetroWindow(
                title: formState.isSignUp ? 'SIGN_UP_FORM.TXT' : 'SIGN_IN_FORM.TXT',
                bodyPadding: AppSpacing.paddingXl,
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Header Avatar
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: formState.isSignUp
                            ? AppColors.retroCyan
                            : AppColors.retroPink,
                        child: Icon(
                          formState.isSignUp
                              ? Icons.person_add_rounded
                              : Icons.lock_person_rounded,
                          size: 36,
                          color: AppColors.retroInk,
                        ),
                      ),
                      AppSpacing.vGap16,
                      Text(
                        formState.isSignUp
                            ? 'CREATE NEW MESH IDENTITY'
                            : 'WELCOME BACK TO MESHLINK',
                        style: theme.textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      AppSpacing.vGap16,

                      // Error Text Area displaying AuthFailure
                      if (formState.failure != null) ...[
                        Container(
                          padding: AppSpacing.paddingMd,
                          decoration: BoxDecoration(
                            // ignore: deprecated_member_use
                            color: AppColors.dotClose.withOpacity(0.12),
                            border: Border.all(color: AppColors.dotClose, width: 1.0),
                            borderRadius: BorderRadius.circular(2.0),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.error_outline_rounded,
                                color: AppColors.dotClose,
                                size: 20,
                              ),
                              AppSpacing.hGap8,
                              Expanded(
                                child: Text(
                                  formState.failure!.message,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: AppColors.dotClose,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        AppSpacing.vGap16,
                      ],

                      // Display Name Field (Sign-Up mode only)
                      if (formState.isSignUp) ...[
                        TextFormField(
                          initialValue: formState.displayName,
                          decoration: const InputDecoration(
                            labelText: 'Display Name',
                            hintText: 'e.g. cyberpanda',
                            prefixIcon: Icon(Icons.badge_rounded),
                          ),
                          onChanged: controller.updateDisplayName,
                          validator: (value) {
                            if (formState.isSignUp) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter a display name';
                              }
                              if (value.trim().length < 2) {
                                return 'Display name must be at least 2 characters long';
                              }
                            }
                            return null;
                          },
                        ),
                        AppSpacing.vGap12,
                      ],

                      // Email TextFormField with RFC Email Validation
                      TextFormField(
                        initialValue: formState.email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email Address',
                          hintText: 'user@meshlink.p2p',
                          prefixIcon: Icon(Icons.email_rounded),
                        ),
                        onChanged: controller.updateEmail,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email address';
                          }
                          final emailRegex = RegExp(
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                          );
                          if (!emailRegex.hasMatch(value.trim())) {
                            return 'Please enter a valid email address';
                          }
                          return null;
                        },
                      ),

                      AppSpacing.vGap12,

                      // Password TextFormField with Eye Icon Toggle & Strong Password Validation
                      TextFormField(
                        initialValue: formState.password,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          hintText: '••••••••',
                          prefixIcon: const Icon(Icons.key_rounded),
                          suffixIcon: IconButton(
                            tooltip: _obscurePassword
                                ? 'Show Password'
                                : 'Hide Password',
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_rounded
                                  : Icons.visibility_rounded,
                              color: AppColors.retroInk,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        onChanged: controller.updatePassword,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters long';
                          }
                          return null;
                        },
                      ),

                      AppSpacing.vGap24,

                      // Submit Button with Loading Spinner
                      ElevatedButton(
                        onPressed: formState.isSubmitting
                            ? null
                            : () => controller.submit(_formKey),
                        child: formState.isSubmitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.0,
                                  color: AppColors.retroCream,
                                ),
                              )
                            : Text(
                                formState.isSignUp
                                    ? 'CREATE ACCOUNT ▶'
                                    : 'SIGN IN ▶',
                              ),
                      ),

                      AppSpacing.vGap12,

                      // Google Sign-In Button
                      OutlinedButton.icon(
                        onPressed: formState.isSubmitting
                            ? null
                            : controller.signInWithGoogle,
                        icon: const Icon(Icons.g_mobiledata_rounded, size: 24),
                        label: const Text('SIGN IN WITH GOOGLE'),
                      ),

                      AppSpacing.vGap16,

                      // Toggle Sign-In / Sign-Up Mode Link
                      TextButton(
                        onPressed: formState.isSubmitting
                            ? null
                            : controller.toggleAuthMode,
                        child: Text(
                          formState.isSignUp
                              ? 'Already have an account? Sign In'
                              : "Don't have an account? Sign Up",
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
