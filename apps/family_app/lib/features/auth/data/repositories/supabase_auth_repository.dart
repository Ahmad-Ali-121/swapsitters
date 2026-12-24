import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:family_app/features/auth/domain/models/auth_failure.dart';
import 'package:family_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAuthRepository implements AuthRepository {
  final SupabaseClient _client;
  const SupabaseAuthRepository(this._client);

  @override
  Future<AppUser> signIn({required String email, required String password}) async {
    try{
      final response = await _client.auth.signInWithPassword(password: password, email: email);
      final user = response.user!;
      return AppUser(
        id: user.id,
        email: user.email ?? email,
        name: user.userMetadata?['name'] ?? 'Friend',
      );
    } on AuthException catch(e){
      throw AuthFailure(e.message);
    }
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

}