import 'package:family_app/core/design_system/tokens/ss_colors.dart';
import 'package:family_app/core/design_system/tokens/ss_spacing.dart';
import 'package:material_ui/material_ui.dart';

enum SsButtonVariant {
  /// Coral. The one main action on a screen.
  primary,

  /// Outline. The second choice.
  secondary,

  /// Text only. The least important action.
  tertiary,

  /// Berry. Deletes or cancels something.
  destructive,
}

/// The only button screens should use.
class SsButton extends StatelessWidget {
  const SsButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = SsButtonVariant.primary,
    this.isLoading = false,
  });

  final String label;

  /// `null` switches the button off.
  final VoidCallback? onPressed;
  final SsButtonVariant variant;

  /// Shows a spinner in place of the label and blocks taps.
  final bool isLoading;

  static const double _height = 52;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final onTap = isLoading ? null : onPressed;

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(SsRadius.input),
    );
    const textStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.w700);
    const minSize = Size.fromHeight(_height);

    Widget child(Color spinnerColor) {
      if (!isLoading) return Text(label);
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2, color: spinnerColor),
      );
    }

    return switch (variant) {
      SsButtonVariant.primary => FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            backgroundColor: c.coral,
            foregroundColor: Colors.white,
            disabledBackgroundColor: c.coral.withValues(alpha: 0.6),
            disabledForegroundColor: Colors.white,
            minimumSize: minSize,
            shape: shape,
            textStyle: textStyle,
          ),
          child: child(Colors.white),
        ),
      SsButtonVariant.destructive => FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            backgroundColor: c.berry,
            foregroundColor: Colors.white,
            disabledBackgroundColor: c.berry.withValues(alpha: 0.6),
            disabledForegroundColor: Colors.white,
            minimumSize: minSize,
            shape: shape,
            textStyle: textStyle,
          ),
          child: child(Colors.white),
        ),
      SsButtonVariant.secondary => OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: c.ink,
            side: BorderSide(color: c.ink, width: 1.5),
            minimumSize: minSize,
            shape: shape,
            textStyle: textStyle,
          ),
          child: child(c.ink),
        ),
      SsButtonVariant.tertiary => TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: c.primary,
            minimumSize: minSize,
            shape: shape,
            textStyle: textStyle,
          ),
          child: child(c.primary),
        ),
    };
  }
}
