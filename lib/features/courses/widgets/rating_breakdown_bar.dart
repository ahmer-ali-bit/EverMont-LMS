import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:flutter/material.dart';

class RatingBreakdownBar extends StatelessWidget {
  final RatingBreakdown breakdown;

  const RatingBreakdownBar({
    super.key,
    required this.breakdown,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildRow(context, 5, breakdown.percent(5)),
        SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
        _buildRow(context, 4, breakdown.percent(4)),
        SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
        _buildRow(context, 3, breakdown.percent(3)),
        SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
        _buildRow(context, 2, breakdown.percent(2)),
        SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
        _buildRow(context, 1, breakdown.percent(1)),
      ],
    );
  }

  Widget _buildRow(BuildContext context, int stars, double percent) {
    final barHeight = context.hp(1).clamp(6.0, 10.0);
    final percentText = '${(percent * 100).toInt()}%';

    return Row(
      children: [
        // Star label
        SizedBox(
          width: context.wp(8).clamp(28.0, 40.0),
          child: Text(
            '$stars★',
            style: TextStyle(
              fontSize: context.sp(11).clamp(9.0, 13.0),
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
              color: AppColors.textMedium,
            ),
          ),
        ),
        SizedBox(width: context.wp(2).clamp(6.0, 10.0)),

        // Bar
        Expanded(
          child: Container(
            height: barHeight,
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(barHeight / 2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percent.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(barHeight / 2),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: context.wp(2).clamp(6.0, 10.0)),

        // Percentage
        SizedBox(
          width: context.wp(10).clamp(32.0, 44.0),
          child: Text(
            percentText,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: context.sp(11).clamp(9.0, 13.0),
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
              color: AppColors.textLight,
            ),
          ),
        ),
      ],
    );
  }
}
