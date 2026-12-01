import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mesh_link/features/onboarding/providers/onboarding_provider.dart';
import 'package:mesh_link/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('MeshLinkApp loads splash screen and redirects to onboarding', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: const MeshLinkApp(),
      ),
    );

    expect(find.text('MeshLink'), findsWidgets);

    // Fast-forward fake timer by 1.2 seconds for splash minimum delay
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump();
    await tester.pump();

    // Verify redirection to Onboarding screen
    expect(find.text('ONBOARDING_FLOW.EXE'), findsOneWidget);
  });
}
