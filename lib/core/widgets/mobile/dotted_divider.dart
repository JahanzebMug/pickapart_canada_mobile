import 'package:flutter/material.dart';

class DottedDivider extends StatelessWidget {
  final double height;
  final double spacing;
  final Color color;

  const DottedDivider({
    Key? key,
    this.height = 2.0,
    this.spacing = 4.0,
    this.color = Colors.black,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(double.infinity, height),
      painter:
          _DottedLinePainter(height: height, spacing: spacing, color: color),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  final double height;
  final double spacing;
  final Color color;

  _DottedLinePainter({
    required this.height,
    required this.spacing,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeCap = StrokeCap.round
      ..strokeWidth = height;

    double startX = 0.0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + height, 0), paint);
      startX += height + spacing;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
