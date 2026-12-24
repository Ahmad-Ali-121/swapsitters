import 'package:family_app/core/design_system/tokens/ss_colors.dart';
import 'package:family_app/core/design_system/tokens/ss_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// The only text box screens should use: a label above, the box below.
/// With `isPassword: true` it hides the text and adds a show/hide eye.
class SsTextField extends StatefulWidget {
  const SsTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.validator,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.isPassword = false,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final bool isPassword;
  final ValueChanged<String>? onSubmitted;

  @override
  State<SsTextField> createState() => _SsTextFieldState();
}

class _SsTextFieldState extends State<SsTextField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: SsSpacing.s8),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          textCapitalization: widget.textCapitalization,
          textInputAction: widget.textInputAction,
          onFieldSubmitted: widget.onSubmitted,
          obscureText: widget.isPassword && _hidden,
          style: Theme.of(context).textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: widget.hint,
            suffixIcon: widget.isPassword
                ? IconButton(
                    tooltip: _hidden ? 'Show password' : 'Hide password',
                    icon: Icon(
                      _hidden ? Icons.visibility_off : Icons.visibility,
                      color: c.muted,
                    ),
                    onPressed: () => setState(() => _hidden = !_hidden),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
