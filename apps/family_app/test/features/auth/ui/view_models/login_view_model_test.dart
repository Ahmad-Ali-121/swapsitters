import 'package:family_app/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:family_app/features/auth/data/repositories/fake_auth_repository.dart';
import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:family_app/features/auth/domain/models/auth_failure.dart';
import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LoginViewModel', () {
    test('starts with nobody signed in', () {
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      final state = container.read(loginViewModelProvider);

      expect(state.value, null);
    });

    test('signing in with the right password stores the user', () async {
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      await container
          .read(loginViewModelProvider.notifier)
          .signIn(email: 'ali@test.com', password: 'test1234');

      final state = container.read(loginViewModelProvider);
      expect(state.value?.email, 'ali@test.com');
    });

    test('signing in with a wrong password gives an error state.', () async {
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      await container
          .read(loginViewModelProvider.notifier)
          .signIn(email: 'ali@test.com', password: 'wrong');

      final state = container.read(loginViewModelProvider);
      expect(state.hasError, true);
      expect(state.error, isA<AuthFailure>());
    });

    test('signing out after signing in leaves nobody signed in.', () async {
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      await container
          .read(loginViewModelProvider.notifier)
          .signIn(email: 'ali@test.com', password: 'test1234');

      await container
          .read(loginViewModelProvider.notifier)
          .signOut();

      final state = container.read(loginViewModelProvider);
      expect(state.value, null);
    });

    test('starts signed in when a session already exists', () {
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository(startUser: AppUser(id: "u1", name: "Test User", email: "ali@test.com"))),
        ],
      );

      final state = container.read(loginViewModelProvider);

      expect(state.value, isNotNull);
      expect(state.value?.id, "u1");
      expect(state.value?.name, "Test User");
      expect(state.value?.email, "ali@test.com");
    });

    test('signing up stores the new user', () async {
      // SET UP: a storeroom that uses the fake repository
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      // DO: sign up, and wait until it finishes
      await container
          .read(loginViewModelProvider.notifier)
          .signUp(name: 'Sara Khan', email: 'sara@test.com', password: 'test1234');

      // CHECK: the user is stored, with the name we sent
      final state = container.read(loginViewModelProvider);
      expect(state.value?.name, 'Sara Khan');
      expect(state.value?.email, 'sara@test.com');
    });

    test('signing up with a taken email gives an error state', () async {
      // SET UP
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      // DO: the fake says this email already has an account
      await container
          .read(loginViewModelProvider.notifier)
          .signUp(name: 'Sara Khan', email: 'taken@test.com', password: 'test1234');

      // CHECK: an error, of OUR type, and nobody signed in
      final state = container.read(loginViewModelProvider);
      expect(state.hasError, true);
      expect(state.error, isA<AuthFailure>());
      expect(state.value, null);
    });

    test('signing up stores the new user', () async {
      // SET UP: a storeroom that uses the fake repository
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      // DO: sign up, and wait until it finishes
      await container
          .read(loginViewModelProvider.notifier)
          .signUp(name: 'Sara Khan', email: 'sara@test.com', password: 'test1234');

      // CHECK: the user is stored, with the name we sent
      final state = container.read(loginViewModelProvider);
      expect(state.value?.name, 'Sara Khan');
      expect(state.value?.email, 'sara@test.com');
    });

    test('signing up stores the new user', () async {
      // SET UP: a storeroom that uses the fake repository
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      // DO: sign up, and wait until it finishes
      await container
          .read(loginViewModelProvider.notifier)
          .signUp(name: 'Sara Khan', email: 'sara@test.com', password: 'test1234');

      // CHECK: the user is stored, with the name we sent
      final state = container.read(loginViewModelProvider);
      expect(state.value?.name, 'Sara Khan');
      expect(state.value?.email, 'sara@test.com');
    });

    test('signing up with a taken email gives an error state', () async {
      // SET UP
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
      );

      // DO: the fake says this email already has an account
      await container
          .read(loginViewModelProvider.notifier)
          .signUp(name: 'Sara Khan', email: 'taken@test.com', password: 'test1234');

      // CHECK: an error, of OUR type, and nobody signed in
      final state = container.read(loginViewModelProvider);
      expect(state.hasError, true);
      expect(state.error, isA<AuthFailure>());
      expect(state.value, null);
    });


  });
}
