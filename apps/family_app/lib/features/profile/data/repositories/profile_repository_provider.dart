import 'package:family_app/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:family_app/features/profile/data/repositories/supabase_profile_repository.dart';
import 'package:family_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => SupabaseProfileRepository(ref.watch(supabaseClientProvider)),
);