import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:flutter/material.dart';

class ReviewCard extends StatelessWidget {
  final CourseReview review;

  const ReviewCard({
    super.key,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    final initials = review.authorName.isNotEmpty
        ? review.authorName
            .split(' ')
            .map((w) => w.isNotEmpty ? w[0].toUpperCase() : '')
            .take(2)
            .join()
        : '?';

    final dateStr = _formatDate(review.date);

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
      padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 18.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Author Row ──
          Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: context.wp(4.5).clamp(16.0, 22.0),
                backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: context.sp(12).clamp(10.0, 15.0),
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(width: context.wp(2.5).clamp(8.0, 12.0)),

              // Name + Date
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.authorName,
                      style: TextStyle(
                        fontSize: context.sp(13).clamp(11.0, 16.0),
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      dateStr,
                      style: TextStyle(
                        fontSize: context.sp(10).clamp(8.0, 12.0),
                        fontFamily: 'Inter',
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
              ),

              // Stars
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(5, (i) {
                  return Icon(
                    i < review.rating
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    size: context.wp(4).clamp(14.0, 18.0),
                    color: AppColors.gold,
                  );
                }),
              ),
            ],
          ),
          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

          // ── Comment ──
          Text(
            review.comment,
            style: TextStyle(
              fontSize: context.sp(12).clamp(10.0, 15.0),
              fontFamily: 'Inter',
              color: AppColors.textMedium,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays == 0) return 'Today';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).toInt()} weeks ago';

    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
