import 'dart:math';
import 'package:flutter/material.dart';

class CustomArcMeter extends StatelessWidget {
  final double value;

  const CustomArcMeter({
    super.key,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),

      duration: const Duration(
        milliseconds: 1000,
      ),

      curve: Curves.easeOutCubic,

      builder: (context, animatedValue, child) {
        return CustomPaint(
          painter: ArcPainter(animatedValue),

          child: SizedBox(
            width: 180,
            height: 180,

            child: Center(
              child: Text(
                '${(animatedValue * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class ArcPainter extends CustomPainter {
  final double value;

  ArcPainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = min(
      size.width,
      size.height,
    ) / 2.5;
    final backgroundPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(
        center: center,
        radius: radius,
      ),

      pi,

      pi,

      false,

      backgroundPaint,
    );
    final valuePaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Colors.green,
          Colors.blue,
        ],
      ).createShader(
        Rect.fromCircle(
          center: center,
          radius: radius,
        ),
      )
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(
        center: center,
        radius: radius,
      ),

      pi,

      pi * value,

      false,

      valuePaint,
    );
  }

  @override
  bool shouldRepaint(
      covariant ArcPainter oldDelegate,
      ) {
    return oldDelegate.value != value;
  }
}