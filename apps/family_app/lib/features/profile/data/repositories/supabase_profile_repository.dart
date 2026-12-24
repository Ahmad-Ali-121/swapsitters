import 'package:family_app/features/profile/domain/models/profile.dart';
import 'package:family_app/features/profile/domain/models/profile_failure.dart';
import 'package:family_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseProfileRepository implements ProfileRepository {
  final SupabaseClient _client;
  const SupabaseProfileRepository(this._client);

  @override
  Future<Profile> getProfile(String userId) async {
    try {
      final Map<String, dynamic> data = await _client
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();
      return Profile.fromMap(data);
    } on PostgrestException catch (e) {
      throw ProfileFailure(e.message);
    }
  }
}
