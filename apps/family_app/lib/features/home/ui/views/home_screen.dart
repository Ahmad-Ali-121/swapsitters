import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:family_app/features/profile/domain/models/profile_failure.dart';
import 'package:family_app/features/profile/ui/view_models/my_profile_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(myProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Swapsitters'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(loginViewModelProvider.notifier).signOut();
            },
          ),
        ],
      ),
      body: Center(
        child: switch (profile) {
          AsyncData(:final value) => Text('Welcome, ${value.fullName}'),
          AsyncError(:final error) => Text(
            error is ProfileFailure ? error.message : 'Something went wrong',
          ),
          AsyncLoading() => const CircularProgressIndicator(),
        },
      ),
    );
  }
}