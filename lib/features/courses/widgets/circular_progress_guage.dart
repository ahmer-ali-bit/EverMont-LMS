import 'dart:math';
import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class CircularProgressGauge extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final String label;
  final Color? color;
  final double? size;

  const CircularProgressGauge({
    super.key,
    required this.progress,
    required this.label,
    this.color,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final gaugeSize = size ?? context.wp(22).clamp(80.0, 110.0);
    final strokeWidth = context.wp(2).clamp(6.0, 10.0);
    final activeColor = color ?? AppColors.primary;
    final percent = (progress * 100).toInt();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: gaugeSize,
          height: gaugeSize,
          child: CustomPaint(
            painter: _GaugePainter(
              progress: progress.clamp(0.0, 1.0),
              activeColor: activeColor,
              backgroundColor: activeColor.withValues(alpha: 0.12),
              strokeWidth: strokeWidth,
            ),
            child: Center(
              child: Text(
                '$percent%',
                style: TextStyle(
                  fontSize: context.sp(16).clamp(14.0, 22.0),
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: activeColor,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: context.sp(11).clamp(9.0, 13.0),
            fontWeight: FontWeight.w500,
            fontFamily: 'Inter',
            color: AppColors.textMedium,
          ),
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color backgroundColor;
  final double strokeWidth;

  _GaugePainter({
    required this.progress,
    required this.activeColor,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    const startAngle = -pi / 2;
    final sweepAngle = 2 * pi * progress;

    // Background circle
    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    // Progress arc
    if (progress > 0) {
      final progressPaint = Paint()
        ..color = activeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor;
  }
}
