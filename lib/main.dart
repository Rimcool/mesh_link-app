import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/onboarding/providers/onboarding_provider.dart';
import 'firebase_options.dart';
import 'routing/app_router.dart';
import 'theme/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase safely using DefaultFirebaseOptions for the target platform
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Main: Firebase initialization warning: $e');
  }

  // Initialize SharedPreferences before running app
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const MeshLinkApp(),
    ),
  );
}

/// Root widget of MeshLink Application using [MaterialApp.router] with GoRouter & Riverpod.
class MeshLinkApp extends ConsumerWidget {
  const MeshLinkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'MeshLink',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeRetroLight,
      darkTheme: AppTheme.themeKawaiiDark,
      themeMode: ThemeMode.light,
      routerConfig: router,
    );
  }
}
