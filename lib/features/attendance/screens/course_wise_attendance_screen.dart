import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/attendance_provider.dart';

class CourseWiseAttendanceScreen extends StatelessWidget {
  const CourseWiseAttendanceScreen({super.key});

  IconData _getIcon(String type) {
    switch (type) {
      case 'flutter': return Icons.phone_android;
      case 'web': return Icons.web_rounded;
      case 'marketing': return Icons.campaign_rounded;
      case 'uiux': return Icons.design_services_rounded;
      case 'video': return Icons.videocam_rounded;
      default: return Icons.book;
    }
  }

  Color _getIconColor(String type) {
    switch (type) {
      case 'flutter': return AppColors.primary;
      case 'web': return AppColors.teal;
      case 'marketing': return AppColors.warning;
      case 'uiux': return AppColors.success;
      case 'video': return AppColors.gold;
      default: return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final courses = context.watch<AttendanceProvider>().summary?.courseWise ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: context.wp(5).clamp(16.0, 24.0),
            vertical: context.hp(1).clamp(8.0, 16.0),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                children: [
                  const AppBackHeader(title: 'Course-wise Attendance'),
                  SizedBox(height: context.hp(3).clamp(18.0, 28.0)),
                  ...courses.map((course) {
                    final isLow = course.percentage < 0.75;
                    return Container(
                      margin: EdgeInsets.only(bottom: context.hp(2).clamp(12.0, 20.0)),
                      padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(_getIcon(course.iconType), color: _getIconColor(course.iconType), size: context.wp(6).clamp(20.0, 28.0)),
                              SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
                              Expanded(
                                child: Text(
                                  course.courseName,
                                  style: TextStyle(
                                    fontSize: context.sp(13).clamp(11.0, 15.0),
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                    color: AppColors.textDark,
                                  ),
                                ),
                              ),
                              Text(
                                '${course.presentDays}/${course.totalDays}',
                                style: TextStyle(
                                  fontSize: context.sp(12).clamp(10.0, 14.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Inter',
                                  color: AppColors.textMedium,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
                          Row(
                            children: [
                              Expanded(
                                child: LinearPercentIndicator(
                                  lineHeight: context.hp(1).clamp(6.0, 10.0),
                                  percent: course.percentage,
                                  progressColor: isLow ? AppColors.error : AppColors.success,
                                  backgroundColor: AppColors.border,
                                  barRadius: const Radius.circular(6),
                                  animation: true,
                                  animationDuration: 600,
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                              SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
                              Text(
                                '${(course.percentage * 100).toInt()}%',
                                style: TextStyle(
                                  fontSize: context.sp(12).clamp(10.0, 14.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Inter',
                                  color: isLow ? AppColors.error : AppColors.success,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: () => context.push('/courses'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0))),
                      ),
                      child: Text(
                        'View All Courses',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 16.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: Colors.white,
                        ),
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
}