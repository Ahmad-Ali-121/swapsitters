import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:family_app/features/auth/ui/views/welcome_screen.dart';
import 'package:family_app/features/home/ui/views/home_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(loginViewModelProvider).value;
    if (user != null) {
      return HomeScreen(user: user);
    } else {
      return const WelcomeScreen();
    }
  }
}
