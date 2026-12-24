// imports: flutter_riverpod, app_user.dart, auth_repository_provider.dart

import 'package:family_app/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginViewModel extends AsyncNotifier<AppUser?> {

  @override
  AppUser? build(){
    final repository = ref.read(authRepositoryProvider);
    return repository.currentUser();
  }

  Future<void> signIn({required String email, required String password}) async{
    final repository = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await repository.signIn(email: email, password: password);
    });
  }


  Future<void> signOut() async {
    final repository = ref.read(authRepositoryProvider);
    await repository.signOut();
    state = const AsyncData(null);
  }
}

// 4. The provider: loginViewModelProvider
//    AsyncNotifierProvider<LoginViewModel, AppUser?>, same shape as balanceProvider.
final loginViewModelProvider = AsyncNotifierProvider<LoginViewModel, AppUser?>(() => LoginViewModel());