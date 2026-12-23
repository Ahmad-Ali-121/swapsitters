import 'package:family_app/features/auth/domain/models/app_user.dart';
import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
      body: Center(child: Text('Welcome, ${user.name}')),
    );
  }
}