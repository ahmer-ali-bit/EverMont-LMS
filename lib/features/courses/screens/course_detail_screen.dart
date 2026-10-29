import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/courses/widgets/review_card.dart';
import 'package:evermont_lms/features/shared/widgets/custom_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseId;
  const CourseDetailScreen({super.key, required this.courseId});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<CoursesProvider>();
      if (provider.courses.isEmpty) {
        await provider.loadCourses();
      }
      provider.selectCourse(widget.courseId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();
    final course = provider.selectedCourse;

    if (course == null || provider.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                // ── Video Banner ──
                _buildVideoBanner(context, provider, course),

                // ── Scrollable Content ──
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(5).clamp(16.0, 24.0),
                      vertical: context.hp(1.5).clamp(8.0, 14.0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          course.title,
                          style: TextStyle(
                            fontSize: context.sp(18).clamp(16.0, 24.0),
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),

                        // Subtitle
                        Text(
                          course.subtitle,
                          style: TextStyle(
                            fontSize: context.sp(13).clamp(11.0, 16.0),
                            fontFamily: 'Inter',
                            color: AppColors.textMedium,
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                        // Rating + Meta Badges
                        _buildMetaRow(context, course),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                        // Action Buttons
                        _buildActionButtons(context, provider, course),
                        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                        // Tabs
                        CustomTabBar(
                          tabs: const ['Overview', 'Modules', 'Reviews'],
                          selectedIndex: provider.courseDetailTab,
                          onTabChanged: (i) {
                            provider.setCourseDetailTab(i);
                            if (i == 1) {
                              context.push('/courses/${course.id}/overview');
                            } else if (i == 2) {
                              context.push('/courses/${course.id}/reviews');
                            }
                          },
                          isFilled: false,
                        ),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                        // Tab Content
                        if (provider.courseDetailTab == 0)
                          _buildOverviewTab(context, course),
                        if (provider.courseDetailTab == 1)
                          _buildModulesPreview(context, course),
                        if (provider.courseDetailTab == 2)
                          _buildReviewsPreview(context, course),

                        SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoBanner(
      BuildContext context, CoursesProvider provider, Course course) {
    return Stack(
      children: [
        // Dark banner
        Container(
          width: double.infinity,
          height: context.hp(25).clamp(180.0, 240.0),
          decoration: BoxDecoration(
            color: AppColors.primary900,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(context.wp(4).clamp(12.0, 20.0)),
              bottomRight: Radius.circular(context.wp(4).clamp(12.0, 20.0)),
            ),
          ),
          child: Center(
            child: Container(
              width: context.wp(16).clamp(56.0, 72.0),
              height: context.wp(16).clamp(56.0, 72.0),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: context.wp(9).clamp(32.0, 44.0),
              ),
            ),
          ),
        ),

        // Back button (top-left)
        Positioned(
          top: context.hp(1.5).clamp(8.0, 16.0),
          left: context.wp(4).clamp(12.0, 20.0),
          child: GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: context.wp(9).clamp(34.0, 42.0),
              height: context.wp(9).clamp(34.0, 42.0),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: context.wp(4).clamp(14.0, 18.0),
              ),
            ),
          ),
        ),

        // Bookmark button (top-right)
        Positioned(
          top: context.hp(1.5).clamp(8.0, 16.0),
          right: context.wp(4).clamp(12.0, 20.0),
          child: GestureDetector(
            onTap: () {
              provider.toggleBookmark(course.id);
            },
            child: Container(
              width: context.wp(9).clamp(34.0, 42.0),
              height: context.wp(9).clamp(34.0, 42.0),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                course.isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: course.isBookmarked ? AppColors.gold : Colors.white,
                size: context.wp(5).clamp(18.0, 24.0),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetaRow(BuildContext context, Course course) {
    return Wrap(
      spacing: context.wp(2).clamp(6.0, 10.0),
      runSpacing: context.hp(0.5).clamp(2.0, 6.0),
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        // Star rating
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.star_rounded,
              color: AppColors.gold,
              size: context.wp(4).clamp(14.0, 18.0),
            ),
            SizedBox(width: context.wp(0.5).clamp(2.0, 4.0)),
            Text(
              '${course.rating} (${course.reviewCount} reviews)',
              style: TextStyle(
                fontSize: context.sp(12).clamp(10.0, 15.0),
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
                color: AppColors.textMedium,
              ),
            ),
          ],
        ),
        _metaBadge(context, course.levelLabel, _levelColor(course.level)),
        _metaBadge(
            context, '${course.totalModules} Modules', AppColors.primary),
        _metaBadge(context, '${course.totalHours} hrs', AppColors.teal),
      ],
    );
  }

  Widget _metaBadge(BuildContext context, String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(2.5).clamp(6.0, 12.0),
        vertical: context.hp(0.4).clamp(2.0, 5.0),
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(context.wp(1.5).clamp(4.0, 8.0)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: context.sp(10.5).clamp(8.0, 13.0),
          fontWeight: FontWeight.w600,
          fontFamily: 'Inter',
          color: color,
        ),
      ),
    );
  }

  Color _levelColor(CourseLevel level) {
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

  Widget _buildActionButtons(
      BuildContext context, CoursesProvider provider, Course course) {
    final isInProgress = course.status == CourseStatus.inProgress;
    final isCompleted = course.status == CourseStatus.completed;
    final btnText = isCompleted
        ? 'Review Course'
        : isInProgress
            ? 'Continue Learning'
            : 'Start Learning';

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: context.hp(6).clamp(46.0, 56.0),
            child: ElevatedButton(
              onPressed: () {
                if (isCompleted) {
                  context.push('/courses/${course.id}/progress');
                } else {
                  context.push('/courses/${course.id}/overview');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
                ),
              ),
              child: Text(
                btnText,
                style: TextStyle(
                  fontSize: context.sp(14).clamp(12.0, 18.0),
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
        // Bookmark button
        GestureDetector(
          onTap: () => provider.toggleBookmark(course.id),
          child: Container(
            width: context.hp(6).clamp(46.0, 56.0),
            height: context.hp(6).clamp(46.0, 56.0),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius:
                  BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
              border: Border.all(color: AppColors.border),
            ),
            child: Icon(
              course.isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: course.isBookmarked ? AppColors.gold : AppColors.primary,
              size: context.wp(5.5).clamp(20.0, 26.0),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOverviewTab(BuildContext context, Course course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // About
        Text(
          'About This Course',
          style: TextStyle(
            fontSize: context.sp(14).clamp(12.0, 18.0),
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
        Text(
          course.description,
          style: TextStyle(
            fontSize: context.sp(12.5).clamp(10.0, 15.0),
            fontFamily: 'Inter',
            color: AppColors.textMedium,
            height: 1.6,
          ),
        ),
        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

        // What You'll Learn
        Text(
          "What You'll Learn",
          style: TextStyle(
            fontSize: context.sp(14).clamp(12.0, 18.0),
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
        ...course.learningOutcomes.map((outcome) {
          return Padding(
            padding: EdgeInsets.only(bottom: context.hp(0.8).clamp(4.0, 8.0)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: context.wp(4.5).clamp(16.0, 20.0),
                ),
                SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
                Expanded(
                  child: Text(
                    outcome,
                    style: TextStyle(
                      fontSize: context.sp(12.5).clamp(10.0, 15.0),
                      fontFamily: 'Inter',
                      color: AppColors.textMedium,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildModulesPreview(BuildContext context, Course course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Course Modules (${course.totalModules})',
          style: TextStyle(
            fontSize: context.sp(14).clamp(12.0, 18.0),
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
        ...course.modules.take(4).map((module) {
          return _modulePreviewCard(context, module, course.id);
        }),
        if (course.modules.length > 4)
          GestureDetector(
            onTap: () {
              context.push('/courses/${course.id}/overview');
            },
            child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical: context.hp(1).clamp(6.0, 10.0)),
              child: Center(
                child: Text(
                  'View All ${course.totalModules} Modules →',
                  style: TextStyle(
                    fontSize: context.sp(13).clamp(11.0, 16.0),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _modulePreviewCard(
      BuildContext context, CourseModule module, String courseId) {
    final isCompleted = module.isCompleted;
    final isActive = !module.isLocked && !isCompleted;

    return GestureDetector(
      onTap: () {
        if (!module.isLocked) {
          context.push('/courses/$courseId/overview');
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
        padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 14.0)),
          border: Border.all(
            color: isActive
                ? AppColors.primary.withValues(alpha: 0.3)
                : AppColors.border,
          ),
        ),
        child: Row(
          children: [
            // Status icon
            Container(
              width: context.wp(8).clamp(30.0, 38.0),
              height: context.wp(8).clamp(30.0, 38.0),
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppColors.success.withValues(alpha: 0.12)
                    : isActive
                        ? AppColors.primary.withValues(alpha: 0.12)
                        : AppColors.textLight.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCompleted
                    ? Icons.check_rounded
                    : isActive
                        ? Icons.play_arrow_rounded
                        : Icons.lock_outline_rounded,
                color: isCompleted
                    ? AppColors.success
                    : isActive
                        ? AppColors.primary
                        : AppColors.textLight,
                size: context.wp(4.5).clamp(16.0, 20.0),
              ),
            ),
            SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    module.title,
                    style: TextStyle(
                      fontSize: context.sp(12.5).clamp(10.0, 15.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: module.isLocked
                          ? AppColors.textLight
                          : AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
                  Text(
                    '${module.completedLessons}/${module.totalLessons} lessons completed',
                    style: TextStyle(
                      fontSize: context.sp(10.5).clamp(8.0, 13.0),
                      fontFamily: 'Inter',
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),
            if (!module.isLocked)
              Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textLight,
                size: context.wp(5).clamp(18.0, 24.0),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewsPreview(BuildContext context, Course course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Student Reviews',
              style: TextStyle(
                fontSize: context.sp(14).clamp(12.0, 18.0),
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
                color: AppColors.textDark,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push('/courses/${course.id}/reviews');
              },
              child: Text(
                'View All →',
                style: TextStyle(
                  fontSize: context.sp(12).clamp(10.0, 15.0),
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
        ...course.reviews.take(2).map((review) {
          return ReviewCard(review: review);
        }),
      ],
    );
  }
}
