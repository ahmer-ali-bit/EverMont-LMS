import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class ProgressIndicatorBar extends StatelessWidget {
  final double progress;
  final double? height;
  final Color? activeColor;
  final Color? backgroundColor;
  final String? trailingText;

  const ProgressIndicatorBar({
    super.key,
    required this.progress,
    this.height,
    this.activeColor,
    this.backgroundColor,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    final barHeight = height ?? context.hp(0.8).clamp(4.0, 8.0);
    final radius = BorderRadius.circular(barHeight / 2);

    return Row(
      children: [
        Expanded(
          child: Container(
            height: barHeight,
            decoration: BoxDecoration(
              color:
                  backgroundColor ?? AppColors.primary.withValues(alpha: 0.12),
              borderRadius: radius,
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: activeColor ?? AppColors.primary,
                  borderRadius: radius,
                ),
              ),
            ),
          ),
        ),
        if (trailingText != null) ...[
          SizedBox(width: context.wp(2).clamp(4.0, 10.0)),
          Text(
            trailingText!,
            style: TextStyle(
              fontSize: context.sp(11).clamp(9.0, 14.0),
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
              color: AppColors.textMedium,
            ),
          ),
        ],
      ],
    );
  }
}
