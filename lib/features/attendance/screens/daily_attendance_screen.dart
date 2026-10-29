import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/attendance_provider.dart';
import '../models/attendance_models.dart';

class DailyAttendanceScreen extends StatelessWidget {
  const DailyAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();
    final classes = provider.summary?.todayClasses ?? [];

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
                  const AppBackHeader(title: 'Daily Attendance'),
                  SizedBox(height: context.hp(3).clamp(18.0, 28.0)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 20),
                      SizedBox(width: context.wp(2).clamp(6.0, 12.0)),
                      Text(
                        '15 August 2026', // Mock fixed date per design
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 16.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(3).clamp(18.0, 28.0)),
                  Text(
                    "Today's Classes",
                    style: TextStyle(
                      fontSize: context.sp(14).clamp(12.0, 16.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  ...classes.map((c) => _buildClassCard(context, c)),
                  SizedBox(height: context.hp(3).clamp(20.0, 32.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: provider.isMarkingAttendance ? null : () async {
                        await provider.markAttendance();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                            content: Text('Attendance marked for today!'),
                            backgroundColor: AppColors.success,
                          ));
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0))),
                      ),
                      child: provider.isMarkingAttendance
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              'Mark Attendance',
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

  Widget _buildClassCard(BuildContext context, ClassAttendance c) {
    Color statusColor;
    switch (c.status) {
      case AttendanceStatus.present: statusColor = AppColors.success; break;
      case AttendanceStatus.absent: statusColor = AppColors.error; break;
      case AttendanceStatus.late: statusColor = AppColors.warning; break;
      case AttendanceStatus.leave: statusColor = AppColors.gold; break;
    }

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
      padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(context.wp(3).clamp(8.0, 12.0)),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
            ),
            child: const Icon(Icons.menu_book, color: AppColors.primary),
          ),
          SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.courseName,
                  style: TextStyle(
                    fontSize: context.sp(13).clamp(11.0, 15.0),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  c.timeSlot,
                  style: TextStyle(
                    fontSize: context.sp(11).clamp(9.0, 13.0),
                    fontFamily: 'Inter',
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: context.wp(2.5).clamp(8.0, 12.0), vertical: context.hp(0.5).clamp(4.0, 6.0)),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(context.wp(1.5).clamp(4.0, 8.0)),
              border: Border.all(color: statusColor),
            ),
            child: Text(
              c.status.label,
              style: TextStyle(
                fontSize: context.sp(10).clamp(8.0, 12.0),
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}