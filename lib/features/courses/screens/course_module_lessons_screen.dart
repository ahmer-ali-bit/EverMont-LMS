import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/shared/widgets/app_back_header.dart';
import 'package:evermont_lms/features/shared/widgets/progress_indicator_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CourseModuleLessonsScreen extends StatefulWidget {
  final String courseId;
  final String moduleId;

  const CourseModuleLessonsScreen({
    super.key,
    required this.courseId,
    required this.moduleId,
  });

  @override
  State<CourseModuleLessonsScreen> createState() =>
      _CourseModuleLessonsScreenState();
}

class _CourseModuleLessonsScreenState extends State<CourseModuleLessonsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<CoursesProvider>();
      if (provider.courses.isEmpty) {
        await provider.loadCourses();
      }
      provider.selectModule(widget.courseId, widget.moduleId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();
    final module = provider.currentModule;
    final course = provider.selectedCourse;

    if (module == null || course == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    final completedCount = module.completedLessons;
    final totalCount = module.totalLessons;

    // Collect all resources from all lessons in this module
    final allResources = <LessonResource>[];
    for (final lesson in module.lessons) {
      allResources.addAll(lesson.resources);
    }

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
                  AppBackHeader(title: module.title),
                  SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),

                  // ── Subtitle ──
                  Text(
                    '$completedCount of $totalCount lessons completed',
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 15.0),
                      fontFamily: 'Inter',
                      color: AppColors.textMedium,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                  // ── Module Progress ──
                  ProgressIndicatorBar(
                    progress: module.progress,
                    trailingText: '${(module.progress * 100).toInt()}%',
                    activeColor: module.isCompleted
                        ? AppColors.success
                        : AppColors.primary,
                  ),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Lessons List ──
                  Expanded(
                    child: ListView(
                      children: [
                        Text(
                          'Lessons',
                          style: TextStyle(
                            fontSize: context.sp(15).clamp(13.0, 19.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                        ...module.lessons.map((lesson) {
                          return _buildLessonTile(
                              context, lesson, course, module, provider);
                        }),

                        // ── Resources Section ──
                        if (allResources.isNotEmpty) ...[
                          SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                          Text(
                            'Resources',
                            style: TextStyle(
                              fontSize: context.sp(15).clamp(13.0, 19.0),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                          ...allResources.map((resource) {
                            return _buildResourceTile(context, resource);
                          }),
                        ],

                        // ── Need Help Card ──
                        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                        _buildHelpCard(context),
                        SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                      ],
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

  Widget _buildLessonTile(
    BuildContext context,
    Lesson lesson,
    Course course,
    CourseModule module,
    CoursesProvider provider,
  ) {
    final isCompleted = lesson.isCompleted;
    final isLocked = lesson.isLocked;
    final isActive = !isLocked && !isCompleted;

    Color iconColor;
    IconData iconData;
    Color bgColor;

    if (isCompleted) {
      iconColor = AppColors.success;
      iconData = Icons.check_circle_rounded;
      bgColor = AppColors.success.withValues(alpha: 0.1);
    } else if (isActive) {
      iconColor = AppColors.primary;
      iconData = Icons.play_circle_filled_rounded;
      bgColor = AppColors.primary.withValues(alpha: 0.1);
    } else {
      iconColor = AppColors.textLight;
      iconData = Icons.lock_outline_rounded;
      bgColor = AppColors.textLight.withValues(alpha: 0.08);
    }

    return GestureDetector(
      onTap: () {
        if (!isLocked) {
          provider.selectLesson(course.id, module.id, lesson.id);
          context.push(
            '/courses/${course.id}/modules/${module.id}/lessons/${lesson.id}',
          );
        }
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
        padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 14.0)),
          border: Border.all(
            color: isActive
                ? AppColors.primary.withValues(alpha: 0.25)
                : AppColors.border,
          ),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: context.wp(10).clamp(36.0, 44.0),
              height: context.wp(10).clamp(36.0, 44.0),
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                iconData,
                color: iconColor,
                size: context.wp(5.5).clamp(20.0, 26.0),
              ),
            ),
            SizedBox(width: context.wp(3).clamp(10.0, 14.0)),

            // Lesson Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lesson ${lesson.lessonNumber}: ${lesson.title}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(12.5).clamp(10.0, 15.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color:
                          isLocked ? AppColors.textLight : AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
                  Row(
                    children: [
                      Icon(
                        Icons.videocam_rounded,
                        size: context.wp(3.5).clamp(12.0, 16.0),
                        color: AppColors.textLight,
                      ),
                      SizedBox(width: context.wp(1).clamp(3.0, 6.0)),
                      Text(
                        'Video • ${lesson.durationLabel}',
                        style: TextStyle(
                          fontSize: context.sp(10.5).clamp(8.0, 13.0),
                          fontFamily: 'Inter',
                          color: AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Trailing
            if (isLocked)
              Icon(
                Icons.lock_outline_rounded,
                color: AppColors.textLight,
                size: context.wp(4.5).clamp(16.0, 20.0),
              )
            else
              Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMedium,
                size: context.wp(5).clamp(18.0, 24.0),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceTile(BuildContext context, LessonResource resource) {
    IconData iconData;
    Color iconColor;

    switch (resource.type) {
      case 'PDF':
        iconData = Icons.picture_as_pdf_rounded;
        iconColor = Colors.red.shade600;
        break;
      case 'ZIP':
        iconData = Icons.folder_zip_rounded;
        iconColor = Colors.orange.shade700;
        break;
      default:
        iconData = Icons.link_rounded;
        iconColor = Colors.blue.shade600;
    }

    return GestureDetector(
      onTap: () {
        context.push(
          '/courses/resources?name=${Uri.encodeComponent(resource.name)}',
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(0.8).clamp(4.0, 8.0)),
        padding: EdgeInsets.all(context.wp(3).clamp(10.0, 14.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(
              iconData,
              color: iconColor,
              size: context.wp(5).clamp(18.0, 24.0),
            ),
            SizedBox(width: context.wp(2.5).clamp(8.0, 12.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resource.name,
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 15.0),
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      color: AppColors.textDark,
                    ),
                  ),
                  if (resource.size.isNotEmpty)
                    Text(
                      resource.size,
                      style: TextStyle(
                        fontSize: context.sp(10).clamp(8.0, 12.0),
                        fontFamily: 'Inter',
                        color: AppColors.textLight,
                      ),
                    ),
                ],
              ),
            ),
            Icon(
              Icons.download_rounded,
              color: AppColors.primary,
              size: context.wp(4.5).clamp(16.0, 20.0),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
      decoration: BoxDecoration(
        color: AppColors.teal.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
        border: Border.all(
          color: AppColors.teal.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: context.wp(10).clamp(36.0, 44.0),
            height: context.wp(10).clamp(36.0, 44.0),
            decoration: BoxDecoration(
              color: AppColors.teal.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              color: AppColors.teal,
              size: context.wp(5).clamp(18.0, 24.0),
            ),
          ),
          SizedBox(width: context.wp(3).clamp(10.0, 14.0)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need Help?',
                  style: TextStyle(
                    fontSize: context.sp(13).clamp(11.0, 16.0),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  'Ask your instructor',
                  style: TextStyle(
                    fontSize: context.sp(11).clamp(9.0, 13.0),
                    fontFamily: 'Inter',
                    color: AppColors.textMedium,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppColors.teal,
            size: context.wp(3.5).clamp(12.0, 16.0),
          ),
        ],
      ),
    );
  }
}
