import 'package:family_app/features/auth/domain/models/app_user.dart';

abstract class AuthRepository {
  AppUser? currentUser();

  Future<AppUser> signIn({required String email, required String password});

  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
  });

  /// Starts Google sign-in. On web the browser leaves the app, goes to
  /// Google, and comes back signed in. So this returns nothing: the new user
  /// arrives through [authStateChanges].
  Future<void> signInWithGoogle();

  /// Tells us every time the signed-in user changes: the user after a
  /// sign-in (also one that finished outside the app, like Google), or null
  /// after a sign-out or an expired session.
  Stream<AppUser?> authStateChanges();

  Future<void> signOut();
}
