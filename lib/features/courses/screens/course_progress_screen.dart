import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/shared/widgets/app_back_header.dart';
import 'package:evermont_lms/features/shared/widgets/progress_indicator_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../widgets/circular_progress_guage.dart';

class CourseProgressScreen extends StatefulWidget {
  final String courseId;
  const CourseProgressScreen({super.key, required this.courseId});

  @override
  State<CourseProgressScreen> createState() => _CourseProgressScreenState();
}

class _CourseProgressScreenState extends State<CourseProgressScreen> {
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

    if (course == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    final isCompleted = course.status == CourseStatus.completed;
    final overallProgress = course.progress;
    final lessonProgress = course.lessonProgress;
    const assignmentProgress = 0.0; // Mock: no assignment tracking yet
    final totalDurationStr = '${course.totalHours}h 30m';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.wp(5).clamp(16.0, 24.0),
            vertical: context.hp(1).clamp(8.0, 16.0),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Header ──
                  const AppBackHeader(title: 'Course Progress'),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Scrollable Content ──
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── Course Summary Card ──
                          Container(
                            width: double.infinity,
                            padding:
                                EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(
                                  context.wp(3).clamp(10.0, 16.0)),
                              border: Border.all(color: AppColors.border),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    // Logo badge
                                    Container(
                                      width: context.wp(12).clamp(44.0, 56.0),
                                      height: context.wp(12).clamp(44.0, 56.0),
                                      decoration: BoxDecoration(
                                        color: AppColors.primary
                                            .withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(
                                            context.wp(2.5).clamp(8.0, 14.0)),
                                      ),
                                      child: Icon(
                                        _getCourseIcon(course.title),
                                        color: AppColors.primary,
                                        size: context.wp(6).clamp(22.0, 28.0),
                                      ),
                                    ),
                                    SizedBox(
                                        width: context.wp(3).clamp(10.0, 16.0)),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            course.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: context
                                                  .sp(15)
                                                  .clamp(13.0, 19.0),
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Poppins',
                                              color: AppColors.textDark,
                                            ),
                                          ),
                                          SizedBox(
                                              height: context
                                                  .hp(0.3)
                                                  .clamp(2.0, 4.0)),
                                          Text(
                                            '${course.totalModules} Modules',
                                            style: TextStyle(
                                              fontSize: context
                                                  .sp(11)
                                                  .clamp(9.0, 13.0),
                                              fontFamily: 'Inter',
                                              color: AppColors.textLight,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                    height: context.hp(1.5).clamp(8.0, 14.0)),
                                ProgressIndicatorBar(
                                  progress: overallProgress,
                                  trailingText:
                                      '${(overallProgress * 100).toInt()}%',
                                  activeColor: isCompleted
                                      ? AppColors.success
                                      : AppColors.primary,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: context.hp(2.5).clamp(14.0, 24.0)),

                          // ── Stats Row ──
                          Row(
                            children: [
                              Expanded(
                                child: _buildStatItem(
                                  context,
                                  '${course.totalModules}',
                                  'Total Modules',
                                  AppColors.primary,
                                ),
                              ),
                              _buildStatDivider(context),
                              Expanded(
                                child: _buildStatItem(
                                  context,
                                  totalDurationStr,
                                  'Total Duration',
                                  AppColors.teal,
                                ),
                              ),
                              _buildStatDivider(context),
                              Expanded(
                                child: _buildStatItem(
                                  context,
                                  '★ ${course.rating}',
                                  'Rating',
                                  AppColors.gold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(3).clamp(16.0, 28.0)),

                          // ── Your Progress Section ──
                          Text(
                            'Your Progress',
                            style: TextStyle(
                              fontSize: context.sp(16).clamp(14.0, 20.0),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                          // ── 3 Circular Gauges ──
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              CircularProgressGauge(
                                progress: overallProgress,
                                label: 'Overall\nProgress',
                                color: AppColors.primary,
                              ),
                              CircularProgressGauge(
                                progress: lessonProgress,
                                label: 'Lessons\nCompleted',
                                color: AppColors.teal,
                              ),
                              const CircularProgressGauge(
                                progress: assignmentProgress,
                                label: 'Assignments',
                                color: AppColors.coral,
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(4).clamp(20.0, 36.0)),

                          // ── Certificate Button ──
                          SizedBox(
                            width: double.infinity,
                            height: context.hp(6).clamp(46.0, 56.0),
                            child: ElevatedButton(
                              onPressed: isCompleted
                                  ? () {
                                      context.push(
                                          '/courses/${course.id}/completed');
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isCompleted
                                    ? AppColors.gold
                                    : AppColors.textLight
                                        .withValues(alpha: 0.3),
                                disabledBackgroundColor:
                                    AppColors.textLight.withValues(alpha: 0.15),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      context.wp(3).clamp(10.0, 14.0)),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isCompleted
                                        ? Icons.workspace_premium_rounded
                                        : Icons.lock_outline_rounded,
                                    color: isCompleted
                                        ? Colors.white
                                        : AppColors.textLight,
                                    size: context.wp(5).clamp(18.0, 24.0),
                                  ),
                                  SizedBox(
                                      width: context.wp(2).clamp(6.0, 10.0)),
                                  Text(
                                    isCompleted
                                        ? 'View Certificate'
                                        : 'View Certificate (Locked)',
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(14).clamp(12.0, 18.0),
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Poppins',
                                      color: isCompleted
                                          ? Colors.white
                                          : AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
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
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: context.sp(16).clamp(14.0, 22.0),
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
            color: color,
          ),
        ),
        SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: context.sp(10.5).clamp(8.0, 13.0),
            fontFamily: 'Inter',
            color: AppColors.textLight,
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider(BuildContext context) {
    return Container(
      width: 1,
      height: context.hp(4).clamp(28.0, 40.0),
      color: AppColors.border,
    );
  }

  IconData _getCourseIcon(String title) {
    if (title.toLowerCase().contains('flutter')) {
      return Icons.phone_android_rounded;
    }
    if (title.toLowerCase().contains('web')) return Icons.code_rounded;
    if (title.toLowerCase().contains('marketing')) {
      return Icons.campaign_rounded;
    }
    if (title.toLowerCase().contains('video')) {
      return Icons.movie_creation_rounded;
    }
    if (title.toLowerCase().contains('ui') ||
        title.toLowerCase().contains('design')) {
      return Icons.edit_rounded;
    }
    return Icons.menu_book_rounded;
  }
}
