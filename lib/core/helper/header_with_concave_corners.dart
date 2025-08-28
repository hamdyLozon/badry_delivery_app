import 'package:flutter/material.dart';

class HeaderWithConcaveCorners extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path = Path();
    path.moveTo(size.width, 0);
    path.lineTo(0, 0);
    path.lineTo(0, size.height);
    path.lineTo(size.width * 0.251, size.height); // تقريبًا 108 / 430
    path.cubicTo(
      size.width * 0.282, size.height,
      size.width * 0.298, size.height * 0.97,
      size.width * 0.308, size.height * 0.938,
    );
    path.cubicTo(
      size.width * 0.317, size.height * 0.91,
      size.width * 0.324, size.height * 0.85,
      size.width * 0.338, size.height * 0.68,
    );
    path.cubicTo(
      size.width * 0.363, size.height * 0.35,
      size.width * 0.426, size.height * 0.12,
      size.width * 0.5, size.height * 0.12,
    );
    path.cubicTo(
      size.width * 0.573, size.height * 0.12,
      size.width * 0.636, size.height * 0.35,
      size.width * 0.662, size.height * 0.68,
    );
    path.cubicTo(
      size.width * 0.676, size.height * 0.85,
      size.width * 0.683, size.height * 0.91,
      size.width * 0.693, size.height * 0.938,
    );
    path.cubicTo(
      size.width * 0.702, size.height * 0.97,
      size.width * 0.718, size.height,
      size.width * 0.749, size.height,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();

    Paint paint = Paint()..style = PaintingStyle.fill;
    paint.color = const Color(0xffF0C414);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}