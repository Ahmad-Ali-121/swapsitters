import 'package:family_app/features/auth/data/repositories/fake_auth_repository.dart';
import 'package:family_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) => FakeAuthRepository());