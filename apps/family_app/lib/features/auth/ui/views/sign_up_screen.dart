import 'package:family_app/core/design_system/design_system.dart';
import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    String name = value?.trim() ?? '';
    if(name.isEmpty){
      return 'Enter your name';
    }else if(name.length < 2){
      return 'Name is too short';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Enter your email';
    if (!email.contains('@')) return 'Enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Enter a password';
    if (value.length < 8) return 'At least 8 characters';
    return null;
  }

  String? _validateConfirm(String? value) {
    if (value == null || value.isEmpty) return 'Enter confirm password';
    if(value != _passwordController.text) return "Passwords do not match";
    return null;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    ref.read(loginViewModelProvider.notifier).signUp(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    // LISTEN: when a user appears, close this screen.
    // The AuthGate underneath is already showing the home screen.
    ref.listen(loginViewModelProvider, (previous, next) {
      if (next.value != null) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    });

    final state = ref.watch(loginViewModelProvider);
    final isLoading = state.isLoading;

    return SsFormPage(
      title: 'Create account',
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Join your neighbourhood',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: SsSpacing.s8),
            Text(
              'It takes a minute. You add your family details after this.',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: context.colors.muted),
            ),
            const SizedBox(height: SsSpacing.s32),
            SsTextField(
              label: 'Full name',
              hint: 'Sara Khan',
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              validator: _validateName,
            ),
            const SizedBox(height: SsSpacing.s16),
            SsTextField(
              label: 'Email',
              hint: 'you@example.com',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: _validateEmail,
            ),
            const SizedBox(height: SsSpacing.s16),
            SsTextField(
              label: 'Password',
              hint: 'At least 8 characters',
              controller: _passwordController,
              isPassword: true,
              textInputAction: TextInputAction.next,
              validator: _validatePassword,
            ),
            const SizedBox(height: SsSpacing.s16),
            SsTextField(
              label: 'Confirm password',
              hint: 'Type your password again',
              controller: _confirmController,
              isPassword: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              validator: _validateConfirm,
            ),
            const SizedBox(height: SsSpacing.s24),
            if (state.hasError && !isLoading) ...[
              SsErrorBanner(message: state.error.toString(),),
              const SizedBox(height: SsSpacing.s16),
            ],
            SsButton(
              label: 'Create account',
              isLoading: isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
