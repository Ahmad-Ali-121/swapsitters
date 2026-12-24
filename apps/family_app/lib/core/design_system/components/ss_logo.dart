import 'package:family_app/core/design_system/tokens/ss_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The Swapsitters mark: two overlapping curved lines that form a nest.
class SsLogo extends StatelessWidget {
  const SsLogo({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      label: 'Swapsitters logo',
      child: CustomPaint(
        size: Size.square(size),
        painter: _NestPainter(front: c.coral, back: c.primary),
      ),
    );
  }
}

class _NestPainter extends CustomPainter {
  const _NestPainter({required this.front, required this.back});

  final Color front;
  final Color back;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.12;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;
    final ovalSize = Size(w * 0.62, h * 0.62);

    // Two ovals, one shifted left and up, one right and down.
    final backRect = Offset(w * 0.08, h * 0.10) & ovalSize;
    final frontRect = Offset(w * 0.30, h * 0.28) & ovalSize;

    // Each is drawn as an open curve, so together they read as a woven loop.
    canvas.drawArc(backRect, 0.6, 5.2, false, paint..color = back);
    canvas.drawArc(frontRect, 3.7, 5.2, false, paint..color = front);
  }

  @override
  bool shouldRepaint(_NestPainter old) {
    return old.front != front || old.back != back;
  }
}
