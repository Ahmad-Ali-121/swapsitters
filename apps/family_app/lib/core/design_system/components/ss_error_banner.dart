import 'package:family_app/core/design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

class SsErrorBanner extends StatelessWidget {
  const SsErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: EdgeInsets.all(SsSpacing.s12),
      decoration: BoxDecoration(
        color: c.berry.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(SsRadius.input),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: c.berry),
          SizedBox(width: SsSpacing.s8),
          Expanded(child: Text(message, style: TextStyle(color: c.berry),))
        ],
      ),
    );
  }
}