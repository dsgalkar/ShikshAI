import 'package:flutter/material.dart';

import '../theme/shiksh_tokens.dart';

/// Custom vector brand mark: open textbook folio with a saffron learning spark.
class ShikshBrandMark extends StatelessWidget {
  const ShikshBrandMark({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    final tokens = ShikshTokens.of(context);
    return Semantics(
      label: 'ShikshAI logo',
      image: true,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _ShikshMarkPainter(
            background: tokens.tealPrimary,
            pageInk: Colors.white,
            spark: tokens.saffronTint,
          ),
        ),
      ),
    );
  }
}

class _ShikshMarkPainter extends CustomPainter {
  const _ShikshMarkPainter({
    required this.background,
    required this.pageInk,
    required this.spark,
  });

  final Color background;
  final Color pageInk;
  final Color spark;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(size.width * 0.26)),
      Paint()..color = background,
    );

    final stroke = Paint()
      ..color = pageInk
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.065
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    // Open book left & right folios.
    final bookPath = Path()
      ..moveTo(w * 0.24, h * 0.34)
      ..quadraticBezierTo(w * 0.38, h * 0.30, w * 0.50, h * 0.39)
      ..quadraticBezierTo(w * 0.62, h * 0.30, w * 0.76, h * 0.34)
      ..lineTo(w * 0.76, h * 0.72)
      ..quadraticBezierTo(w * 0.62, h * 0.67, w * 0.50, h * 0.76)
      ..quadraticBezierTo(w * 0.38, h * 0.67, w * 0.24, h * 0.72)
      ..close();
    canvas.drawPath(bookPath, stroke);

    // Center spine.
    canvas.drawLine(
      Offset(w * 0.50, h * 0.39),
      Offset(w * 0.50, h * 0.75),
      stroke,
    );

    // Saffron learning spark above spine.
    canvas.drawCircle(
      Offset(w * 0.50, h * 0.23),
      w * 0.065,
      Paint()..color = spark,
    );
  }

  @override
  bool shouldRepaint(covariant _ShikshMarkPainter oldDelegate) =>
      background != oldDelegate.background ||
      pageInk != oldDelegate.pageInk ||
      spark != oldDelegate.spark;
}
