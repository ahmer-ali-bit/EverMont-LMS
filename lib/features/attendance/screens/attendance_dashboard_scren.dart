import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/attendance_provider.dart';
import '../models/attendance_models.dart';

class AttendanceDashboardScreen extends StatefulWidget {
  const AttendanceDashboardScreen({super.key});

  @override
  State<AttendanceDashboardScreen> createState() => _AttendanceDashboardScreenState();
}

class _AttendanceDashboardScreenState extends State<AttendanceDashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AttendanceProvider>().loadAttendance();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();
    final summary = provider.summary;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: provider.isLoading || summary == null
            ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
            : SingleChildScrollView(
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
                        const AppBackHeader(title: 'Attendance Dashboard'),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                        Text(
                          'Hello, Areej Khan 👋',
                          style: TextStyle(
                            fontSize: context.sp(18).clamp(16.0, 24.0),
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        Text(
                          "Here's your attendance overview.",
                          style: TextStyle(
                            fontSize: context.sp(12).clamp(10.0, 14.0),
                            fontFamily: 'Inter',
                            color: AppColors.textLight,
                          ),
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 24.0)),
                        _buildOverviewCard(context, summary),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 24.0)),
                        _buildStatsRow(context, summary),
                        SizedBox(height: context.hp(3).clamp(18.0, 28.0)),
                        Text(
                          'Quick Actions',
                          style: TextStyle(
                            fontSize: context.sp(14).clamp(12.0, 18.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
                        _buildQuickActionsRow(context, provider),
                        if (summary.isLowAttendance) ...[
                          SizedBox(height: context.hp(2.5).clamp(14.0, 24.0)),
                          _buildLowAttendanceBanner(context),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildOverviewCard(BuildContext context, AttendanceSummary summary) {
    return Container(
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 16.0)),
      ),
      child: Row(
        children: [
          CircularPercentIndicator(
            radius: context.wp(14).clamp(52.0, 64.0),
            lineWidth: 10.0,
            percent: summary.overallPercentage,
            center: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${(summary.overallPercentage * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: context.sp(18).clamp(14.0, 22.0),
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Overall',
                  style: TextStyle(
                    fontSize: context.sp(9).clamp(8.0, 11.0),
                    fontFamily: 'Inter',
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
            progressColor: AppColors.surface,
            backgroundColor: Colors.white24,
            circularStrokeCap: CircularStrokeCap.round,
          ),
          SizedBox(width: context.wp(4).clamp(12.0, 18.0)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Overall Attendance',
                  style: TextStyle(
                    fontSize: context.sp(14).clamp(12.0, 16.0),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
                Text(
                  'Present Days',
                  style: TextStyle(
                    fontSize: context.sp(11).clamp(9.0, 13.0),
                    fontFamily: 'Inter',
                    color: Colors.white70,
                  ),
                ),
                Text(
                  '${summary.presentDays} / ${summary.totalDays}',
                  style: TextStyle(
                    fontSize: context.sp(14).clamp(12.0, 16.0),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                GestureDetector(
                  onTap: () => context.push('/attendance/overall'),
                  child: Text(
                    'View Details →',
                    style: TextStyle(
                      fontSize: context.sp(11).clamp(9.0, 13.0),
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      color: AppColors.gold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context, AttendanceSummary summary) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: context.hp(2).clamp(12.0, 20.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 16.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _statItem(context, 'Present', summary.presentDays, AppColors.success),
          _statItem(context, 'Absent', summary.absentDays, AppColors.error),
          _statItem(context, 'Late', summary.lateDays, AppColors.warning),
          _statItem(context, 'Leave', summary.leaveDays, AppColors.gold),
        ],
      ),
    );
  }

  Widget _statItem(BuildContext context, String label, int value, Color color) {
    return Column(
      children: [
        Icon(Icons.circle, size: context.wp(3).clamp(10.0, 14.0), color: color),
        SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
        Text(
          label,
          style: TextStyle(
            fontSize: context.sp(10).clamp(9.0, 12.0),
            fontFamily: 'Inter',
            color: AppColors.textMedium,
          ),
        ),
        Text(
          value.toString(),
          style: TextStyle(
            fontSize: context.sp(16).clamp(14.0, 20.0),
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionsRow(BuildContext context, AttendanceProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _actionButton(
          context,
          icon: Icons.check_circle_outline_rounded,
          label: 'Mark\nAttendance',
          color: AppColors.success,
          onTap: () async {
            await provider.markAttendance();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Attendance marked!'),
                backgroundColor: AppColors.success,
              ));
            }
          },
        ),
        _actionButton(
          context,
          icon: Icons.event_note_rounded,
          label: 'Apply\nLeave',
          color: AppColors.primary,
          onTap: () => context.push('/attendance/leave'),
        ),
        _actionButton(
          context,
          icon: Icons.history_rounded,
          label: 'View\nHistory',
          color: AppColors.textMedium,
          onTap: () => context.push('/attendance/history'),
        ),
      ],
    );
  }

  Widget _actionButton(BuildContext context, {required IconData icon, required String label, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: context.wp(16).clamp(56.0, 72.0),
            height: context.wp(16).clamp(56.0, 72.0),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 16.0)),
              border: Border.all(color: color.withValues(alpha: 0.2)),
            ),
            child: Icon(icon, color: color, size: context.wp(7).clamp(24.0, 32.0)),
          ),
          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: context.sp(11).clamp(9.0, 13.0),
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLowAttendanceBanner(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/attendance/warning'),
      child: Container(
        padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
          border: Border.all(color: AppColors.error.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.error, size: context.wp(8).clamp(24.0, 32.0)),
            SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Low Attendance Alert',
                    style: TextStyle(
                      fontSize: context.sp(13).clamp(11.0, 15.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.error,
                    ),
                  ),
                  Text(
                    'Tap to view details and required actions.',
                    style: TextStyle(
                      fontSize: context.sp(11).clamp(9.0, 13.0),
                      fontFamily: 'Inter',
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}