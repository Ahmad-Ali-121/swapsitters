import 'package:family_app/core/design_system/tokens/ss_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// The frame for a form screen (login, sign up, onboarding steps):
/// safe area, scrolls when the keyboard is open, content never wider
/// than a comfortable column on tablets and the web.
class SsFormPage extends StatelessWidget {
  const SsFormPage({super.key, required this.child, this.title});

  /// Shown in the top bar, with a back arrow when there is a screen to go back to.
  final String? title;
  final Widget child;

  static const double maxWidth = 440;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: title == null ? null : AppBar(title: Text(title!)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: SsSpacing.screen,
              vertical: SsSpacing.s24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxWidth),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
