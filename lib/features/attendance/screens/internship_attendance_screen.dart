import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/attendance_provider.dart';

class InternshipAttendanceScreen extends StatelessWidget {
  const InternshipAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final summary = context.watch<AttendanceProvider>().summary;

    if (summary == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppBackHeader(title: 'Internship Attendance'),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),
                  
                  // Internship Header Info
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          summary.internshipName,
                          style: TextStyle(
                            fontSize: context.sp(15).clamp(13.0, 18.0),
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
                        Text(
                          'Jun 01 – Aug 31, 2026',
                          style: TextStyle(
                            fontSize: context.sp(11).clamp(9.0, 13.0),
                            fontFamily: 'Inter',
                            color: AppColors.textLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  // Ring Overview Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      vertical: context.hp(2.5).clamp(16.0, 24.0),
                      horizontal: context.wp(4).clamp(12.0, 18.0),
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        CircularPercentIndicator(
                          radius: context.wp(18).clamp(64.0, 84.0),
                          lineWidth: 12.0,
                          percent: summary.internshipPercentage,
                          center: Text(
                            '${(summary.internshipPercentage * 100).toInt()}%',
                            style: TextStyle(
                              fontSize: context.sp(22).clamp(18.0, 28.0),
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: AppColors.primary,
                            ),
                          ),
                          progressColor: AppColors.primary,
                          backgroundColor: AppColors.border,
                          circularStrokeCap: CircularStrokeCap.round,
                        ),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                        Text(
                          '${summary.internshipPresentDays} / ${summary.internshipTotalDays} Days',
                          style: TextStyle(
                            fontSize: context.sp(13).clamp(11.0, 15.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 18.0)),
                        const Divider(color: AppColors.border),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _subStat(context, 'Present', summary.internshipPresentDays, AppColors.success),
                            _subStat(context, 'Absent', summary.internshipTotalDays - summary.internshipPresentDays - 1, AppColors.error),
                            _subStat(context, 'Late', 1, AppColors.warning),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(3).clamp(18.0, 28.0)),

                  Text(
                    'Weekly Attendance',
                    style: TextStyle(
                      fontSize: context.sp(14).clamp(12.0, 18.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),

                  ...summary.internshipWeekly.map((week) => Container(
                        margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 12.0)),
                        padding: EdgeInsets.all(context.wp(3.5).clamp(10.0, 16.0)),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: context.wp(16).clamp(50.0, 68.0),
                              child: Text(
                                week.weekLabel,
                                style: TextStyle(
                                  fontSize: context.sp(12).clamp(10.0, 14.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Inter',
                                  color: AppColors.textDark,
                                ),
                              ),
                            ),
                            Expanded(
                              child: LinearPercentIndicator(
                                lineHeight: context.hp(0.9).clamp(6.0, 10.0),
                                percent: week.percentage / 100,
                                progressColor: AppColors.primary,
                                backgroundColor: AppColors.border,
                                barRadius: const Radius.circular(6),
                                animation: true,
                                animationDuration: 500,
                                padding: EdgeInsets.zero,
                              ),
                            ),
                            SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
                            SizedBox(
                              width: context.wp(10).clamp(32.0, 42.0),
                              child: Text(
                                '${week.percentage.toInt()}%',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontSize: context.sp(11).clamp(9.0, 13.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Inter',
                                  color: AppColors.textMedium,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _subStat(BuildContext context, String label, int value, Color color) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: TextStyle(
            fontSize: context.sp(15).clamp(13.0, 18.0),
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: context.sp(10).clamp(8.0, 12.0),
            fontFamily: 'Inter',
            color: AppColors.textLight,
          ),
        ),
      ],
    );
  }
}