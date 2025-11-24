import 'package:flutter/material.dart';
import 'dart:math';

class SpeedArc extends StatelessWidget {
  final double percent; // 0.0 → 1.0
  final double speed;

  const SpeedArc({
    super.key,
    required this.percent,
    required this.speed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(

      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(350, 350),
            painter: ArcPainter(percent),
          ),

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                speed.toStringAsFixed(0),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 65,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                "km/h",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ArcPainter extends CustomPainter {
  final double percent;

  ArcPainter(this.percent);

  @override
  void paint(Canvas canvas, Size size) {
    const double strokeWidth = 22.0;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - strokeWidth;


    final bgPaint = Paint()
      ..color = const Color(0xff7D7D7D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;


    final fgPaint = Paint()
      ..color = const Color(0xffBCEF02)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // This matches your mockup: start angle ~140°, sweep ~260°
    const double startAngle = 3 * pi / 4; // 225°
    const double sweepAngleTotal = 3 * pi / 2; // about 315°

    // Draw background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngleTotal,
      false,
      bgPaint,
    );

    // Draw progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngleTotal * percent,
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
