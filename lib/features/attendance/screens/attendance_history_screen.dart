import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../providers/attendance_provider.dart';
import '../models/attendance_models.dart';

class AttendanceHistoryScreen extends StatelessWidget {
  const AttendanceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();
    final history = provider.filteredHistory;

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
                children: [
                  const AppBackHeader(title: 'Attendance History'),
                  SizedBox(height: context.hp(3).clamp(18.0, 24.0)),
                  CustomTabBar(
                    tabs: const ['All', 'Present', 'Absent', 'Late'],
                    selectedIndex: provider.historyTabIndex,
                    onTabChanged: provider.setHistoryTab,
                    isFilled: false,
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  Expanded(
                    child: history.isEmpty
                        ? const Center(
                            child: Text(
                              'No records found.',
                              style: TextStyle(color: AppColors.textLight),
                            ),
                          )
                        : ListView.builder(
                            itemCount: history.length,
                            itemBuilder: (context, index) {
                              final record = history[index];
                              Color statusColor;
                              switch (record.status) {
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
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${record.date.day} Aug ${record.date.year}',
                                            style: TextStyle(
                                              fontSize: context.sp(12).clamp(10.0, 14.0),
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'Inter',
                                              color: AppColors.textDark,
                                            ),
                                          ),
                                          SizedBox(height: context.hp(0.5).clamp(2.0, 4.0)),
                                          Text(
                                            record.courseName,
                                            style: TextStyle(
                                              fontSize: context.sp(13).clamp(11.0, 15.0),
                                              fontFamily: 'Poppins',
                                              color: AppColors.textMedium,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      record.status.label,
                                      style: TextStyle(
                                        fontSize: context.sp(12).clamp(10.0, 14.0),
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Inter',
                                        color: statusColor,
                                      ),
                                    ),
                                  ],
                                ),
                              );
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
}