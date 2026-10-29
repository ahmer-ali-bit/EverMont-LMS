import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/progress_indicator_bar.dart';
import '../../shared/widgets/section_header.dart';
import '../models/dashboard_models.dart';
import '../providers/dashboard_provider.dart';
import '../../courses/providers/courses_provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().loadDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DashboardProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : provider.dashboard == null
                ? const Center(child: Text('Failed to load'))
                : SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(5).clamp(16.0, 24.0),
                      vertical: context.hp(1).clamp(8.0, 16.0),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: _buildContent(context, provider.dashboard!),
                      ),
                    ),
                  ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, StudentDashboard data) {
    final sp = context.sp;
    final hp = context.hp;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        _buildGreeting(context, data),
        SizedBox(height: hp(2).clamp(12.0, 20.0)),

        // Overall Progress
        _buildProgressCard(context, data),
        SizedBox(height: hp(2.5).clamp(14.0, 24.0)),

        // Continue Learning
        if (data.continueLearning != null) ...[
          Text(
            'Continue Learning',
            style: TextStyle(
              fontSize: sp(14).clamp(12.0, 18.0),
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: hp(1).clamp(6.0, 12.0)),
          _buildContinueLearning(context, data.continueLearning!),
          SizedBox(height: hp(2.5).clamp(14.0, 24.0)),
        ],

        // Quick Nav
        _buildQuickNav(context),
        SizedBox(height: hp(2.5).clamp(14.0, 24.0)),

        // Upcoming Assignments
        SectionHeader(
          title: 'Upcoming Assignments',
          actionText: 'View All',
          onAction: () => context.push('/assignments'),
        ),
        SizedBox(height: hp(1).clamp(6.0, 12.0)),
        ...data.upcomingAssignments.map(
          (a) => _buildAssignmentItem(context, a),
        ),
        SizedBox(height: hp(2).clamp(12.0, 20.0)),
      ],
    );
  }

  Widget _buildGreeting(BuildContext context, StudentDashboard data) {
    return Row(
      children: [
        CircleAvatar(
          radius: context.wp(5.5).clamp(20.0, 28.0),
          backgroundColor: AppColors.primary.withValues(alpha: 0.15),
          child: Icon(
            Icons.person,
            size: context.wp(6).clamp(22.0, 30.0),
            color: AppColors.primary,
          ),
        ),
        SizedBox(width: context.wp(3).clamp(8.0, 16.0)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning, ${data.studentName} 👋',
                style: TextStyle(
                  fontSize: context.sp(16).clamp(14.0, 22.0),
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: AppColors.textDark,
                ),
              ),
              Text(
                'Keep going! You\'re doing great.',
                style: TextStyle(
                  fontSize: context.sp(12).clamp(10.0, 15.0),
                  fontFamily: 'Inter',
                  color: AppColors.textLight,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => context.push('/notifications'),
          child: Icon(
            Icons.notifications_outlined,
            size: context.wp(6).clamp(22.0, 28.0),
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard(BuildContext context, StudentDashboard data) {
    final progressPercent = (data.overallProgress * 100).toInt();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 16.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overall Progress',
            style: TextStyle(
              fontSize: context.sp(12).clamp(10.0, 15.0),
              fontFamily: 'Inter',
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          SizedBox(height: context.hp(0.5).clamp(4.0, 8.0)),
          Text(
            '$progressPercent%',
            style: TextStyle(
              fontSize: context.sp(28).clamp(24.0, 36.0),
              fontWeight: FontWeight.w700,
              fontFamily: 'Poppins',
              color: Colors.white,
            ),
          ),
          SizedBox(height: context.hp(1).clamp(6.0, 12.0)),
          ProgressIndicatorBar(
            progress: data.overallProgress,
            activeColor: Colors.white,
            backgroundColor: Colors.white.withValues(alpha: 0.25),
            height: context.hp(1).clamp(6.0, 10.0),
          ),
          SizedBox(height: context.hp(0.5).clamp(4.0, 6.0)),
          Text(
            '${data.completedCourses} of ${data.totalCourses} courses completed',
            style: TextStyle(
              fontSize: context.sp(11).clamp(9.0, 14.0),
              fontFamily: 'Inter',
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueLearning(BuildContext context, ContinueLearning data) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 16.0)),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.12)),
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
              Container(
                padding: EdgeInsets.all(context.wp(2).clamp(6.0, 10.0)),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius:
                      BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  color: AppColors.primary,
                  size: context.wp(5).clamp(18.0, 24.0),
                ),
              ),
              SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.courseTitle,
                      style: TextStyle(
                        fontSize: context.sp(13).clamp(11.0, 16.0),
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      '${data.currentModule} · ${data.currentLesson}',
                      style: TextStyle(
                        fontSize: context.sp(11).clamp(9.0, 13.0),
                        fontFamily: 'Inter',
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
          GestureDetector(
            onTap: () {
              final coursesProvider = context.read<CoursesProvider>();
              if (coursesProvider.courses.isNotEmpty) {
                coursesProvider.selectCourse(data.courseId);
              }
              context.push('/courses/${data.courseId}');
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.wp(4).clamp(12.0, 20.0),
                vertical: context.hp(1).clamp(6.0, 10.0),
              ),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius:
                    BorderRadius.circular(context.wp(5).clamp(16.0, 24.0)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 15.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: context.wp(1).clamp(4.0, 8.0)),
                  Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: context.wp(4).clamp(14.0, 20.0),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

   Widget _buildQuickNav(BuildContext context) {
    final items = [
      {
        'icon': Icons.menu_book,
        'label': 'My Courses',
        'onTap': () => context.go('/courses'),
      },
      {
        'icon': Icons.assignment_outlined,
        'label': 'Assignments',
        'onTap': () => context.push('/assignments'),
      },
      {
        'icon': Icons.quiz_outlined,
        'label': 'Quizzes',
        'onTap': () => context.push('/quizzes'),
      },
      {
        'icon': Icons.workspace_premium,
        'label': 'Certificates',
        'onTap': () => context.push('/certificates'),
      },
      {
        'icon': Icons.check_circle_outline,
        'label': 'Attendance',
        'onTap': () => context.push('/attendance'),
      },
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: items.map((item) {
          return Padding(
            padding: EdgeInsets.only(right: context.wp(3).clamp(8.0, 16.0)),
            child: GestureDetector(
              onTap: item['onTap'] as VoidCallback,
              child: SizedBox(
                width: context.wp(17).clamp(56.0, 76.0),
                child: Column(
                  children: [
                    Container(
                      width: context.wp(14).clamp(50.0, 68.0),
                      height: context.wp(14).clamp(50.0, 68.0),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 16.0)),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        color: AppColors.primary,
                        size: context.wp(6).clamp(22.0, 30.0),
                      ),
                    ),
                    SizedBox(height: context.hp(0.5).clamp(4.0, 8.0)),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: context.sp(10).clamp(8.0, 13.0),
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: AppColors.textMedium,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAssignmentItem(
      BuildContext context, UpcomingAssignment assignment) {
    final color = assignment.priority == AssignmentPriority.high
        ? AppColors.error
        : assignment.priority == AssignmentPriority.medium
            ? AppColors.warning
            : AppColors.success;

    return GestureDetector(
      onTap: () {
        // Navigate to assignments list (or detail if id is available)
        // If UpcomingAssignment has an `id` field, use:
        // context.push('/assignments/${assignment.id}');
        context.push('/assignments');
      },
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
        padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 18.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: context.wp(9).clamp(32.0, 42.0),
              height: context.wp(9).clamp(32.0, 42.0),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius:
                    BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
              ),
              child: Icon(
                Icons.assignment_outlined,
                color: color,
                size: context.wp(5).clamp(18.0, 24.0),
              ),
            ),
            SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    assignment.title,
                    style: TextStyle(
                      fontSize: context.sp(13).clamp(11.0, 16.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    assignment.subtitle,
                    style: TextStyle(
                      fontSize: context.sp(11).clamp(9.0, 13.0),
                      fontFamily: 'Inter',
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Oct ${assignment.dueDate.day}',
                  style: TextStyle(
                    fontSize: context.sp(12).clamp(10.0, 14.0),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                    color: AppColors.textMedium,
                  ),
                ),
                SizedBox(height: context.hp(0.2).clamp(1.0, 3.0)),
                Icon(
                  Icons.chevron_right_rounded,
                  size: context.wp(5).clamp(18.0, 22.0),
                  color: AppColors.textLight,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
