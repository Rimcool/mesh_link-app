import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../constants/app_strings.dart';
import '../../../theme/theme.dart';
import '../../auth/providers/auth_provider.dart';
import '../../onboarding/providers/onboarding_provider.dart';

/// Home page displayed when user is authenticated.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final authState = ref.watch(authStateProvider).asData?.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.homeTitle, style: theme.textTheme.headlineSmall),
        actions: [
          IconButton(
            tooltip: 'Reset Onboarding (Debug)',
            icon: const Icon(Icons.restart_alt_rounded),
            onPressed: () {
              ref.read(onboardingProvider.notifier).resetOnboarding();
            },
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout_rounded),
            onPressed: () {
              ref.read(authControllerProvider.notifier).signOut();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.paddingLg,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: RetroWindow(
                title: 'ACTIVE_NODE.TXT',
                bodyPadding: AppSpacing.paddingXl,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.retroGreen,
                          child: Icon(
                            Icons.wifi_tethering_rounded,
                            color: AppColors.retroInk,
                          ),
                        ),
                        AppSpacing.hGap12,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.homeWelcome,
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                'User ID: ${authState?.userId ?? "guest"}',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    AppSpacing.vGap16,
                    const Divider(),
                    AppSpacing.vGap16,
                    Text(
                      AppStrings.homeConnectedPeers,
                      style: theme.textTheme.headlineSmall,
                    ),
                    AppSpacing.vGap12,
                    Text(
                      'You are connected to the decentralized peer-to-peer mesh network. AES-256 encryption is active.',
                      style: theme.textTheme.bodyMedium,
                    ),
                    AppSpacing.vGap24,
                    ElevatedButton.icon(
                      onPressed: () {
                        ref.read(authControllerProvider.notifier).signOut();
                      },
                      icon: const Icon(Icons.power_settings_new_rounded),
                      label: const Text(AppStrings.logout),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
