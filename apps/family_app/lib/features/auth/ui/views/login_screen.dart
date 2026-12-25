import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design_system/design_system.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value){
    final email = value?.trim() ?? '';

    if(email.isEmpty){
      return 'Enter your email';
    }
    if(!email.contains('@')){
      return 'Enter a valid email';
    }
    return null;
  }

  String? _validatePassword(String? value){
    if(value == null || value.isEmpty){
      return 'Enter your password';
    }
    if(value.length < 8){
      return 'At least 8 characters';
    }
    return null;
  }

  void _submit(){
    if(!(_formKey.currentState?.validate() ?? false)){
      return;
    }
    ref.read(loginViewModelProvider.notifier).signIn(email: _emailController.text.trim(), password: _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginViewModelProvider);
    final isLoading = loginState.isLoading;

    return SsFormPage(
      title: "Sign in",
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Welcome back!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: SsSpacing.s32),
              SsTextField(
                label: 'Email',
                hint: "you@example.com",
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
                textInputAction: TextInputAction.done,
                validator: _validatePassword,
              ),
              const SizedBox(height: SsSpacing.s24),
              if ( loginState.hasError && !isLoading )...[
                SsErrorBanner(message: loginState.error.toString(),),
                const SizedBox(height: SsSpacing.s16),
              ],
              SsButton(
                  label: 'Sign in',
                  isLoading: isLoading,
                  onPressed: _submit),
              const SizedBox(height: SsSpacing.s12),
              SsButton(
                label: 'Continue with Google',
                variant: SsButtonVariant.secondary,
                onPressed:() => ref.read(loginViewModelProvider.notifier).signInWithGoogle(),
              ),
            ],
          ),
        ),
    );
  }
}