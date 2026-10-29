import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/attendance_provider.dart';

class AttendanceSummaryReportScreen extends StatelessWidget {
  const AttendanceSummaryReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final summary = context.watch<AttendanceProvider>().summary;

    if (summary == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));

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
                  const AppBackHeader(title: 'Attendance Report'),
                  SizedBox(height: context.hp(3).clamp(18.0, 28.0)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 18),
                      SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
                      Text(
                        '01 Aug 2026 – 31 Aug 2026',
                        style: TextStyle(
                          fontSize: context.sp(13).clamp(11.0, 15.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),
                  CircularPercentIndicator(
                    radius: context.wp(22).clamp(80.0, 105.0),
                    lineWidth: 14.0,
                    percent: summary.overallPercentage,
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${(summary.overallPercentage * 100).toInt()}%',
                          style: TextStyle(
                            fontSize: context.sp(28).clamp(22.0, 36.0),
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Poppins',
                            color: AppColors.primary,
                          ),
                        ),
                        Text(
                          'Total Attendance',
                          style: TextStyle(
                            fontSize: context.sp(10).clamp(9.0, 12.0),
                            fontFamily: 'Inter',
                            color: AppColors.textLight,
                          ),
                        ),
                      ],
                    ),
                    progressColor: AppColors.primary,
                    backgroundColor: AppColors.border,
                    circularStrokeCap: CircularStrokeCap.round,
                    animation: true,
                    animationDuration: 700,
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),
                  Container(
                    padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        _breakdownRow(context, 'Present', summary.presentDays, AppColors.success),
                        const Divider(color: AppColors.border),
                        _breakdownRow(context, 'Absent', summary.absentDays, AppColors.error),
                        const Divider(color: AppColors.border),
                        _breakdownRow(context, 'Leave', summary.leaveDays, AppColors.gold),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // TODO(API): GET /api/attendance/report/download
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Downloading attendance report...'),
                          backgroundColor: AppColors.primary,
                        ));
                      },
                      icon: const Icon(Icons.download_rounded, color: Colors.white),
                      label: Text(
                        'Download Report',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 16.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0))),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1.5).clamp(8.0, 12.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // TODO(API): Share report file
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Preparing report to share...'),
                          backgroundColor: AppColors.primary,
                        ));
                      },
                      icon: const Icon(Icons.share_outlined, color: AppColors.textDark),
                      label: Text(
                        'Share Report',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 16.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textDark,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0))),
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

  Widget _breakdownRow(BuildContext context, String label, int value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.circle, size: 10, color: color),
              SizedBox(width: context.wp(2.5).clamp(6.0, 10.0)),
              Text(
                label,
                style: TextStyle(
                  fontSize: context.sp(12).clamp(10.0, 14.0),
                  fontFamily: 'Inter',
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: context.sp(13).clamp(11.0, 15.0),
              fontWeight: FontWeight.w700,
              fontFamily: 'Poppins',
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}