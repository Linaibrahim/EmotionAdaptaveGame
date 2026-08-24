import 'dart:math' as math;
import 'package:flutter/material.dart';

class AnimatedShapesBackground extends StatefulWidget {
  final Color accent;
  const AnimatedShapesBackground({super.key, required this.accent});

  @override
  State<AnimatedShapesBackground> createState() => _AnimatedShapesBackgroundState();
}

class _AnimatedShapesBackgroundState extends State<AnimatedShapesBackground> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, __) => CustomPaint(
          painter: _ShapesPainter(accent: widget.accent, t: _c.value),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _ShapesPainter extends CustomPainter {
  final Color accent;
  final double t;
  _ShapesPainter({required this.accent, required this.t});

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    final fill = Paint()..style = PaintingStyle.fill;

    fill.color = accent.withOpacity(0.10);
    final c1 = Offset(size.width * (0.18 + 0.06 * math.sin(t * 2 * math.pi)), size.height * 0.18);
    canvas.drawCircle(c1, size.shortestSide * 0.22, fill);

    fill.color = Colors.white.withOpacity(0.07);
    final rectCenter = Offset(size.width * 0.88, size.height * (0.20 + 0.05 * math.cos(t * 2 * math.pi)));
    canvas.save();
    canvas.translate(rectCenter.dx, rectCenter.dy);
    canvas.rotate(0.35 + 0.25 * math.sin(t * 2 * math.pi));
    final r = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: size.shortestSide * 0.34, height: size.shortestSide * 0.20),
      const Radius.circular(24),
    );
    canvas.drawRRect(r, fill);
    canvas.restore();

    fill.color = accent.withOpacity(0.12);
    for (int i = 0; i < 10; i++) {
      final dx = size.width * (0.12 + i * 0.08);
      final dy = size.height * (0.82 + 0.03 * math.sin((t + i * 0.1) * 2 * math.pi));
      canvas.drawCircle(Offset(dx % size.width, dy), 3.5, fill);
    }

    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = Colors.white.withOpacity(0.08);
    canvas.drawLine(Offset(size.width * 0.10, size.height * 0.62), Offset(size.width * 0.62, size.height * 0.10), stroke);
  }

  @override
  bool shouldRepaint(covariant _ShapesPainter oldDelegate) => oldDelegate.t != t || oldDelegate.accent != accent;
}
