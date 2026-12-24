import 'package:family_app/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:family_app/features/auth/data/repositories/fake_auth_repository.dart';
import 'package:family_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the app starts', (tester) async {
    // The app reads providers, so the test needs a ProviderScope too.
    await tester.pumpWidget(ProviderScope(
        overrides: [
        authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
      ],
        child: const SwapsittersApp(),
    ));
    expect(find.text('Swapsitters'), findsOneWidget);
  });
}
