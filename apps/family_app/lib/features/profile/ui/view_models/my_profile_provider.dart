import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:family_app/features/profile/data/repositories/profile_repository_provider.dart';
import 'package:family_app/features/profile/domain/models/profile.dart';
import 'package:family_app/features/profile/domain/models/profile_failure.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final myProfileProvider = FutureProvider<Profile>(
      (ref) async {
    final AppUser? user = ref.watch(loginViewModelProvider).value;
    if (user == null) throw const ProfileFailure('Nobody is signed in');
    return ref.watch(profileRepositoryProvider).getProfile(user.id);
  },
  retry: (retryCount, error) => null,
);