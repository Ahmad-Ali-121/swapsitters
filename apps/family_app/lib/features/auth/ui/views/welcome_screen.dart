import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:family_app/features/auth/ui/views/login_screen.dart';
import 'package:family_app/features/auth/ui/views/sign_up_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The first screen for someone who is not signed in.
class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  void _open(BuildContext context, WidgetRef ref, Widget screen) {
    // Start the next screen clean: forget an old error from an earlier try.
    ref.invalidate(loginViewModelProvider);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Swapsitters',
                  textAlign: TextAlign.center,
                  style: textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Trade care, not cash.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: 48),
                FilledButton(
                  onPressed: () => _open(context, ref, const SignUpScreen()),
                  child: const Text('Create account'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => _open(context, ref, const LoginScreen()),
                  child: const Text('I already have an account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
