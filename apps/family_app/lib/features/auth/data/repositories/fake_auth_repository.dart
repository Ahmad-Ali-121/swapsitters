import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:family_app/features/auth/domain/models/auth_failure.dart';
import 'package:family_app/features/auth/domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  final AppUser? startUser;
  FakeAuthRepository({this.startUser});

  @override
  AppUser? currentUser() {
    return startUser;
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(Duration(seconds: 1));

    if (password != 'test1234') {
      throw const AuthFailure('Wrong email or password');
    }
    return AppUser(id: 'u1', email: email, name: "Test User");
  }

  /// Pretends 'taken@test.com' already has an account.
  @override
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(Duration(seconds: 1));

    if (email == 'taken@test.com') {
      throw const AuthFailure('User already registered');
    }
    return AppUser(id: 'u2', email: email, name: name);
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(Duration(milliseconds: 300));
    return;
  }
}
