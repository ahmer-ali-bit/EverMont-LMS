import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/attendance_provider.dart';

class OverallAttendanceScreen extends StatelessWidget {
  const OverallAttendanceScreen({super.key});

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
                  AppBackHeader(
                    title: 'Overall Attendance',
                    actions: [
                      GestureDetector(
                        onTap: () => context.push('/attendance/calendar'),
                        child: Icon(Icons.calendar_month_outlined, color: AppColors.textDark, size: context.wp(6).clamp(20.0, 26.0)),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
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
                          'Overall Attendance',
                          style: TextStyle(
                            fontSize: context.sp(10).clamp(9.0, 13.0),
                            fontFamily: 'Inter',
                            color: AppColors.textLight,
                          ),
                        ),
                        Text(
                          '${summary.presentDays} / ${summary.totalDays} Days',
                          style: TextStyle(
                            fontSize: context.sp(10).clamp(9.0, 13.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            color: AppColors.textMedium,
                          ),
                        ),
                      ],
                    ),
                    progressColor: AppColors.primary,
                    backgroundColor: AppColors.border,
                    circularStrokeCap: CircularStrokeCap.round,
                    animation: true,
                    animationDuration: 800,
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _statBox(context, 'Present', summary.presentDays, Icons.check_circle_outline, AppColors.success),
                      _statBox(context, 'Absent', summary.absentDays, Icons.cancel_outlined, AppColors.error),
                      _statBox(context, 'Late', summary.lateDays, Icons.access_time, AppColors.warning),
                      _statBox(context, 'Leave', summary.leaveDays, Icons.event_busy, AppColors.gold),
                    ],
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Attendance Trend',
                      style: TextStyle(
                        fontSize: context.sp(14).clamp(12.0, 16.0),
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  SizedBox(
                    height: context.hp(20).clamp(120.0, 160.0),
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 100,
                        barGroups: summary.weeklyTrend.asMap().entries.map((e) {
                          return BarChartGroupData(
                            x: e.key,
                            barRods: [
                              BarChartRodData(
                                toY: e.value.percentage,
                                color: AppColors.primary,
                                width: context.wp(6).clamp(18.0, 28.0),
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                              ),
                            ],
                          );
                        }).toList(),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                final label = summary.weeklyTrend[value.toInt()].weekLabel;
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    label,
                                    style: TextStyle(fontSize: context.sp(9).clamp(8.0, 11.0), fontFamily: 'Inter', color: AppColors.textLight),
                                  ),
                                );
                              },
                            ),
                          ),
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: () => context.push('/attendance/report'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0))),
                      ),
                      child: Text(
                        'View Detailed Report',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 16.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _statBox(BuildContext context, String label, int value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: context.wp(6).clamp(20.0, 26.0)),
        SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
        Text(
          value.toString(),
          style: TextStyle(
            fontSize: context.sp(16).clamp(14.0, 20.0),
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
            color: AppColors.textDark,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: context.sp(10).clamp(9.0, 12.0),
            fontFamily: 'Inter',
            color: AppColors.textLight,
          ),
        ),
      ],
    );
  }
}