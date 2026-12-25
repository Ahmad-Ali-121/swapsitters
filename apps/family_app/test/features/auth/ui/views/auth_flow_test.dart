import 'package:family_app/core/design_system/design_system.dart';
import 'package:family_app/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:family_app/features/auth/data/repositories/fake_auth_repository.dart';
import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:family_app/features/profile/data/repositories/fake_profile_repository.dart';
import 'package:family_app/features/profile/data/repositories/profile_repository_provider.dart';
import 'package:family_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('sign in shows home, sign out shows welcome', (tester) async {
    // SET UP: start the real app (with its router), on fake repositories.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
          profileRepositoryProvider.overrideWithValue(FakeProfileRepository()),
        ],
        child: const SwapsittersApp(),
      ),
    );
    // The app asks for '/', the guard sends it to '/welcome'. Let that finish.
    await tester.pumpAndSettle();

    // Nobody is signed in, so the guard shows the welcome screen.
    expect(find.text('Get started'), findsOneWidget);

    // Go to the login screen.
    await tester.tap(find.text('I have an account'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(SsButton, 'Sign in'), findsOneWidget);

    // DO: type and tap, like a user.
    await tester.enterText(find.byType(TextFormField).at(0), 'ali@test.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'test1234');
    await tester.tap(find.widgetWithText(SsButton, 'Sign in'));
    await tester.pump(const Duration(seconds: 1)); // the fake takes 1 second
    await tester.pumpAndSettle(); // the guard moves us to home; wait for it

    // CHECK: the guard sent us to the home screen.
    expect(find.text('Welcome, Test Parent'), findsOneWidget);

    // Sign out: the guard must send us back to welcome.
    await tester.tap(find.byTooltip('Sign out'));
    await tester.pump(const Duration(milliseconds: 300)); // the fake takes 300 ms
    await tester.pumpAndSettle();
    expect(find.text('Get started'), findsOneWidget);
  });

  testWidgets('a signed-in user starts on home', (tester) async {
    // SET UP: same ProviderScope as the first test, with ONE difference:
    // the fake auth repository starts with a user already inside.
    // Look at FakeAuthRepository's constructor for the parameter name,
    // and at login_view_model_test.dart for how you did this before.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(
            FakeAuthRepository(
              startUser: const AppUser(
                email: 'ali@test.com',
                name: "Ali",
                id: "1",
              ),
            ),
          ),
          profileRepositoryProvider.overrideWithValue(FakeProfileRepository()),
        ],
        child: const SwapsittersApp(),
      )
    );

    // DO: nothing to tap. Only wait for the app to settle.
    await tester.pumpAndSettle();

    // CHECK: the home text is on screen, and 'Get started' is NOT.
    expect(find.text('Welcome, Test Parent'), findsOneWidget);
    expect(find.text('Get started'), findsNothing);
  });
}
