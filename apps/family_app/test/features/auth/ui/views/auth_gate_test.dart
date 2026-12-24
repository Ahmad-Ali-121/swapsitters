import 'package:family_app/core/design_system/components/ss_button.dart';
import 'package:family_app/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:family_app/features/auth/data/repositories/fake_auth_repository.dart';
import 'package:family_app/features/auth/ui/views/auth_gate.dart';
import 'package:family_app/features/profile/data/repositories/fake_profile_repository.dart';
import 'package:family_app/features/profile/data/repositories/profile_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('sign in shows home, sign out shows welcome', (tester) async {
    // SET UP: show the app
    await tester.pumpWidget(
      ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
            profileRepositoryProvider.overrideWithValue(FakeProfileRepository()),
          ],
          child: const MaterialApp(home: AuthGate())),
    );

    // The first screen is now the welcome screen. Go to the login screen.
    expect(find.text('Get started'), findsOneWidget);
    await tester.tap(find.text('I have an account'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(SsButton, 'Sign in'), findsOneWidget);

    // DO: type and tap, like a user
    await tester.enterText(find.byType(TextFormField).at(0), 'ali@test.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'test1234');
    await tester.tap(find.widgetWithText(SsButton, 'Sign in'));
    await tester.pump(const Duration(seconds: 1)); // let the fake's 1 second pass
    await tester.pump();                            // redraw

    // CHECK: we're on the home screen
    expect(find.text('Welcome, Test Parent'), findsOneWidget);

    await tester.tap(find.byTooltip('Sign out'));
    await tester.pump(const Duration(milliseconds: 300)); // let the fake's 1 second pass
    await tester.pump();                            // redraw
    expect(find.text('Get started'), findsOneWidget);

  });
}