// ignore: deprecated_member_use
import 'package:flutter/material.dart';

const blush = Color(0xFFE83E79),
    cream = Color(0xFFFFF7ED),
    gold = Color(0xFFD6A84B),
    cocoa = Color(0xFF48251C);

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 56});
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: Image.asset(
      'assets/logo/faith_jj_logo.png',
      fit: BoxFit.contain,
      semanticLabel: 'FAITH JJ BAKING SHOP logo',
      errorBuilder: (_, _, _) =>
          const CustomPaint(painter: BakeryMarkPainter()),
    ),
  );
}

class BakeryMarkPainter extends CustomPainter {
  const BakeryMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final creamPaint = Paint()..color = cream;
    final goldPaint = Paint()
      ..color = gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * .035
      ..strokeCap = StrokeCap.round;
    final w = size.width;
    final h = size.height;
    final cake = Path()
      ..moveTo(w * .24, h * .59)
      ..quadraticBezierTo(w * .24, h * .44, w * .38, h * .40)
      ..quadraticBezierTo(w * .50, h * .36, w * .62, h * .40)
      ..quadraticBezierTo(w * .76, h * .44, w * .76, h * .59)
      ..lineTo(w * .76, h * .64)
      ..lineTo(w * .24, h * .64)
      ..close();
    canvas.drawPath(cake, creamPaint);
    final base = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * .20, h * .63, w * .80, h * .78),
      Radius.circular(w * .05),
    );
    canvas.drawRRect(base, creamPaint);
    canvas.drawLine(
      Offset(w * .27, h * .64),
      Offset(w * .73, h * .64),
      goldPaint,
    );
    for (final x in [.42, .50, .58]) {
      canvas.drawLine(
        Offset(w * x, h * .36),
        Offset(w * x, h * .23),
        goldPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
