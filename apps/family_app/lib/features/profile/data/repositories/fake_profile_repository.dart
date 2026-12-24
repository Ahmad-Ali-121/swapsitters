import 'package:family_app/features/profile/domain/models/profile.dart';
import 'package:family_app/features/profile/domain/repositories/profile_repository.dart';

class FakeProfileRepository implements ProfileRepository {
  @override
  Future<Profile> getProfile(String userId) async {
    return Profile(id: userId, fullName: 'Test Parent');
  }
}