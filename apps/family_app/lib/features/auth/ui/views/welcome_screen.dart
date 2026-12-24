import 'package:family_app/core/design_system/design_system.dart';
import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:family_app/features/auth/ui/views/login_screen.dart';
import 'package:family_app/features/auth/ui/views/sign_up_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The first screen for someone who is not signed in:
/// three slides about the app, then two buttons.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _Slide {
  const _Slide(this.icon, this.title, this.body);
  final IconData icon;
  final String title;
  final String body;
}

const _slides = [
  _Slide(
    Icons.groups_outlined,
    'Find your people',
    'Meet vetted parents near you who need the same help you do.',
  ),
  _Slide(
    Icons.swap_horiz_rounded,
    'Trade care, not cash',
    'Give an hour of care, earn Care Points, spend them when you need a hand.',
  ),
  _Slide(
    Icons.verified_user_outlined,
    'Safe by design',
    'Every family is checked and approved before they can swap.',
  ),
];

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  final _pageController = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _open(Widget screen) {
    // Start the next screen clean: forget an old error from an earlier try.
    ref.invalidate(loginViewModelProvider);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return SsFormPage(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: SsLogo(size: 72)),
          const SizedBox(height: SsSpacing.s12),
          Text(
            'Swapsitters',
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium,
          ),
          const SizedBox(height: SsSpacing.s32),
          SizedBox(
            height: 200,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (index) => setState(() => _page = index),
              itemBuilder: (context, index) {
                final slide = _slides[index];
                return Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: c.surfaceAlt,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(slide.icon, size: 36, color: c.primary),
                    ),
                    const SizedBox(height: SsSpacing.s20),
                    Text(
                      slide.title,
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: SsSpacing.s8),
                    Text(
                      slide.body,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge?.copyWith(color: c.muted),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: SsSpacing.s16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < _slides.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: SsSpacing.s4),
                  height: 8,
                  width: i == _page ? 24 : 8,
                  decoration: BoxDecoration(
                    color: i == _page ? c.coral : c.line,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
          const SizedBox(height: SsSpacing.s40),
          SsButton(
            label: 'Get started',
            onPressed: () => _open(const SignUpScreen()),
          ),
          const SizedBox(height: SsSpacing.s12),
          SsButton(
            label: 'I have an account',
            variant: SsButtonVariant.secondary,
            onPressed: () => _open(const LoginScreen()),
          ),
        ],
      ),
    );
  }
}
