import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  final Course course;
  final VoidCallback? onTap;

  const CourseCard({
    super.key,
    required this.course,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconData = _getCategoryIcon(course.category, course.title);
    final iconBgColor = _getCategoryColor(course.category);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
        padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 18.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 16.0)),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // ── Category Icon ──
            Container(
              width: context.wp(12).clamp(44.0, 56.0),
              height: context.wp(12).clamp(44.0, 56.0),
              decoration: BoxDecoration(
                color: iconBgColor.withValues(alpha: 0.12),
                borderRadius:
                    BorderRadius.circular(context.wp(2.5).clamp(8.0, 14.0)),
              ),
              child: Icon(
                iconData,
                color: iconBgColor,
                size: context.wp(6).clamp(22.0, 28.0),
              ),
            ),
            SizedBox(width: context.wp(3).clamp(10.0, 16.0)),

            // ── Title + Subtitle + Badges ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(13.5).clamp(12.0, 17.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
                  Text(
                    course.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(11).clamp(9.0, 13.0),
                      fontFamily: 'Inter',
                      color: AppColors.textLight,
                    ),
                  ),
                  SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),

                  // ── Metadata Badges Row ──
                  Wrap(
                    spacing: context.wp(1.5).clamp(4.0, 8.0),
                    runSpacing: context.hp(0.4).clamp(2.0, 4.0),
                    children: [
                      _buildBadge(
                        context,
                        course.levelLabel,
                        _getLevelColor(course.level),
                      ),
                      _buildBadge(
                        context,
                        '${course.totalModules} Modules',
                        AppColors.primary,
                      ),
                      _buildBadge(
                        context,
                        '★ ${course.rating} (${course.reviewCount})',
                        AppColors.gold,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: context.wp(2).clamp(6.0, 10.0)),

            // ── Chevron ──
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textLight,
              size: context.wp(5.5).clamp(20.0, 26.0),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(BuildContext context, String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(2).clamp(6.0, 10.0),
        vertical: context.hp(0.3).clamp(2.0, 4.0),
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(context.wp(1.5).clamp(4.0, 8.0)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: context.sp(9.5).clamp(8.0, 11.0),
          fontWeight: FontWeight.w600,
          fontFamily: 'Inter',
          color: color,
        ),
      ),
    );
  }

  IconData _getCategoryIcon(CourseCategory category, String title) {
    switch (category) {
      case CourseCategory.development:
        if (title.toLowerCase().contains('flutter')) {
          return Icons.phone_android_rounded;
        }
        return Icons.code_rounded;
      case CourseCategory.marketing:
        return Icons.campaign_rounded;
      case CourseCategory.design:
        if (title.toLowerCase().contains('video')) {
          return Icons.movie_creation_rounded;
        }
        return Icons.edit_rounded;
      default:
        return Icons.menu_book_rounded;
    }
  }

  Color _getCategoryColor(CourseCategory category) {
    switch (category) {
      case CourseCategory.development:
        return AppColors.primary;
      case CourseCategory.marketing:
        return AppColors.coral;
      case CourseCategory.design:
        return AppColors.teal;
      default:
        return AppColors.primary;
    }
  }

  Color _getLevelColor(CourseLevel level) {
    switch (level) {
      case CourseLevel.all:
      case CourseLevel.beginner:
        return AppColors.success;
      case CourseLevel.intermediate:
        return AppColors.warning;
      case CourseLevel.advanced:
        return AppColors.error;
    }
  }
}
