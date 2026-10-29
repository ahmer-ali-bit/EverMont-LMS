import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/shared/widgets/app_back_header.dart';
import 'package:evermont_lms/features/shared/widgets/progress_indicator_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CourseOverviewModulesScreen extends StatefulWidget {
  final String courseId;
  const CourseOverviewModulesScreen({super.key, required this.courseId});

  @override
  State<CourseOverviewModulesScreen> createState() =>
      _CourseOverviewModulesScreenState();
}

class _CourseOverviewModulesScreenState
    extends State<CourseOverviewModulesScreen> {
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

    final completedModules = course.completedModules;
    final totalModules = course.totalModules;
    final progressPercent = (course.progress * 100).toInt();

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
                  AppBackHeader(title: course.title),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Progress Banner ──
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(
                          context.wp(3).clamp(10.0, 16.0)),
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.15),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$completedModules of $totalModules modules completed',
                          style: TextStyle(
                            fontSize: context.sp(13).clamp(11.0, 16.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                        ProgressIndicatorBar(
                          progress: course.progress,
                          trailingText: '$progressPercent%',
                          activeColor: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Section Title ──
                  Text(
                    'Course Modules',
                    style: TextStyle(
                      fontSize: context.sp(16).clamp(14.0, 20.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                  // ── Modules List ──
                  Expanded(
                    child: ListView.builder(
                      itemCount: course.modules.length,
                      itemBuilder: (ctx, index) {
                        final module = course.modules[index];
                        return _buildModuleCard(
                            context, module, course, provider);
                      },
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

  Widget _buildModuleCard(BuildContext context, CourseModule module,
      Course course, CoursesProvider provider) {
    final isCompleted = module.isCompleted;
    final isActive = !module.isLocked && !isCompleted;
    final isLocked = module.isLocked;

    Color statusColor;
    IconData statusIcon;
    String statusText;

    if (isCompleted) {
      statusColor = AppColors.success;
      statusIcon = Icons.check_circle_rounded;
      statusText =
          '${module.completedLessons}/${module.totalLessons} lessons completed';
    } else if (isActive) {
      statusColor = AppColors.primary;
      statusIcon = Icons.play_circle_filled_rounded;
      statusText =
          '${module.completedLessons}/${module.totalLessons} lessons completed';
    } else {
      statusColor = AppColors.textLight;
      statusIcon = Icons.lock_outline_rounded;
      statusText = 'Locked';
    }

    return GestureDetector(
      onTap: () {
        if (!isLocked) {
          provider.selectModule(course.id, module.id);
          context.push('/courses/${course.id}/modules/${module.id}');
        }
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1.2).clamp(6.0, 12.0)),
        padding: EdgeInsets.all(context.wp(4).clamp(14.0, 18.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
          border: Border.all(
            color: isActive
                ? statusColor.withValues(alpha: 0.3)
                : AppColors.border,
          ),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: statusColor.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            // Module number badge
            Container(
              width: context.wp(10).clamp(36.0, 46.0),
              height: context.wp(10).clamp(36.0, 46.0),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.12),
                borderRadius:
                    BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
              ),
              child: Icon(
                statusIcon,
                color: statusColor,
                size: context.wp(5.5).clamp(20.0, 26.0),
              ),
            ),
            SizedBox(width: context.wp(3).clamp(10.0, 16.0)),

            // Module info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Module ${module.moduleNumber}: ${module.title}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(13).clamp(11.0, 16.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color:
                          isLocked ? AppColors.textLight : AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.4).clamp(2.0, 4.0)),
                  Text(
                    statusText,
                    style: TextStyle(
                      fontSize: context.sp(11).clamp(9.0, 13.0),
                      fontFamily: 'Inter',
                      color: statusColor,
                    ),
                  ),
                  if (!isLocked) ...[
                    SizedBox(height: context.hp(0.6).clamp(3.0, 6.0)),
                    ProgressIndicatorBar(
                      progress: module.progress,
                      height: context.hp(0.5).clamp(3.0, 5.0),
                      activeColor: statusColor,
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: context.wp(2).clamp(6.0, 10.0)),

            // Chevron or Lock
            Icon(
              isLocked
                  ? Icons.lock_outline_rounded
                  : Icons.chevron_right_rounded,
              color: isLocked ? AppColors.textLight : AppColors.textMedium,
              size: context.wp(5).clamp(18.0, 24.0),
            ),
          ],
        ),
      ),
    );
  }
}
