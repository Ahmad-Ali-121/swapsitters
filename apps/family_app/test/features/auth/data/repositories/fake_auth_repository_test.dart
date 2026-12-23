import 'package:family_app/features/auth/data/repositories/fake_auth_repository.dart';
import 'package:family_app/features/auth/domain/models/auth_failure.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FakeAuthRepository', () {
    test('signs in with the right password', () async {
      final repository = FakeAuthRepository();

      final user = await repository.signIn(
        email: 'ali@test.com',
        password: 'test1234',
      );

      expect(user.email, 'ali@test.com');
    });

    test('throws an AuthFailure when the password is wrong', () async {
      final repository = FakeAuthRepository();
      expect(
          () => repository.signIn(email: 'ali@test.com', password: 'wrong'),
        throwsA(isA<AuthFailure>()),
      );
    });
  });
}