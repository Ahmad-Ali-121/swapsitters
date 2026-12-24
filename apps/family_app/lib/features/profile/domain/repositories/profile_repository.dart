import 'package:family_app/features/profile/domain/models/profile.dart';

abstract class ProfileRepository {
  Future<Profile> getProfile(String userId);
}