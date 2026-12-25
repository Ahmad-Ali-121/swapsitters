import 'package:family_app/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginViewModel extends AsyncNotifier<AppUser?> {
  @override
  AppUser? build() {
    final repository = ref.read(authRepositoryProvider);

    // Follow sign-ins and sign-outs that happen outside this class:
    // coming back from Google, or a session that expired.
    final subscription = repository.authStateChanges().listen((user) {
      if (user?.id != state.value?.id) {
        state = AsyncData(user);
      }
    });
    ref.onDispose(subscription.cancel);

    return repository.currentUser();
  }

  Future<void> signInWithGoogle() async {
    final repository = ref.read(authRepositoryProvider);
    // 2. try: await the repository's signInWithGoogle().
    try{
      await repository.signInWithGoogle();
    }catch (e, stackTrace){
      state = AsyncError(e, stackTrace);
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    final repository = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await repository.signIn(email: email, password: password);
    });
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final repository = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await repository.signUp(
        name: name,
        email: email,
        password: password,
      );
    });
  }

  Future<void> signOut() async {
    final repository = ref.read(authRepositoryProvider);
    await repository.signOut();
    state = const AsyncData(null);
  }
}

final loginViewModelProvider =
    AsyncNotifierProvider<LoginViewModel, AppUser?>(() => LoginViewModel());
