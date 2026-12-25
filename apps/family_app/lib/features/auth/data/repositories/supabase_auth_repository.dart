import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:family_app/features/auth/domain/models/auth_failure.dart';
import 'package:family_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAuthRepository implements AuthRepository {
  final SupabaseClient _client;
  const SupabaseAuthRepository(this._client);

  @override
  AppUser? currentUser() {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    return _toAppUser(user);
  }

  AppUser _toAppUser(User user, {String fallbackEmail = ''}) {
    return AppUser(
      id: user.id,
      email: user.email ?? fallbackEmail,
      // Email sign-up saves 'full_name'. Google sends 'full_name' and 'name'.
      name: user.userMetadata?['full_name'] ?? user.userMetadata?['name'] ?? 'Friend',
    );
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async
  {
    try {
      final response = await _client.auth.signInWithPassword(
        password: password,
        email: email,
      );
      return _toAppUser(response.user!, fallbackEmail: email);
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    }
  }

  @override
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        // Saved on the user in auth.users. The database trigger reads
        // 'full_name' from here to create the profile row.
        data: {'full_name': name},
      );

      // No session means Supabase wants the email confirmed first.
      if (response.session == null) {
        throw const AuthFailure('Check your email to confirm your account.');
      }
      return _toAppUser(response.user!, fallbackEmail: email);
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    }
  }

  @override
  Future<void> signInWithGoogle() async {
    try {
      await _client.auth.signInWithOAuth(
        OAuthProvider.google,
        // Where Google sends the user back to. On web: this app's own address.
        redirectTo: kIsWeb ? Uri.base.origin : null,
      );
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    }
  }

  @override
  Stream<AppUser?> authStateChanges() {
    return _client.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      return user == null ? null : _toAppUser(user);
    });
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }
}
