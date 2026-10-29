import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/attendance_models.dart';
import '../providers/attendance_provider.dart';

class LeaveRequestDetailsScreen extends StatelessWidget {
  const LeaveRequestDetailsScreen({super.key});

  IconData _leaveIcon(LeaveType type) {
    switch (type) {
      case LeaveType.sickLeave: return Icons.local_hospital_rounded;
      case LeaveType.personalLeave: return Icons.person_rounded;
      case LeaveType.casualLeave: return Icons.sick_rounded;
      case LeaveType.other: return Icons.info_rounded;
    }
  }

  Color _leaveIconColor(LeaveType type) {
    switch (type) {
      case LeaveType.sickLeave: return AppColors.error;
      case LeaveType.personalLeave: return AppColors.primary;
      case LeaveType.casualLeave: return AppColors.warning;
      case LeaveType.other: return AppColors.textMedium;
    }
  }

  String _formatRange(DateTime s, DateTime e) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    if (s.day == e.day && s.month == e.month) {
      return '${s.day} ${months[s.month - 1]} ${s.year}';
    }
    return '${s.day} ${months[s.month - 1]} – ${e.day} ${months[e.month - 1]} ${e.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();
    final requests = provider.filteredLeaveRequests;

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
                  const AppBackHeader(title: 'Leave Request Details'),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),
                  CustomTabBar(
                    tabs: const ['Pending', 'Approved', 'Rejected'],
                    selectedIndex: provider.leaveTabIndex,
                    onTabChanged: provider.setLeaveTab,
                    isFilled: true,
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),
                  Expanded(
                    child: requests.isEmpty
                        ? const Center(
                            child: Text(
                              'No leave requests found.',
                              style: TextStyle(color: AppColors.textLight),
                            ),
                          )
                        : ListView.builder(
                            itemCount: requests.length,
                            itemBuilder: (context, index) {
                              final req = requests[index];
                              Color statusColor = req.status == LeaveStatus.approved
                                  ? AppColors.success
                                  : req.status == LeaveStatus.rejected
                                      ? AppColors.error
                                      : AppColors.warning;

                              return Container(
                                margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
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
                                        Container(
                                          padding: EdgeInsets.all(context.wp(2).clamp(6.0, 10.0)),
                                          decoration: BoxDecoration(
                                            color: _leaveIconColor(req.type).withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(context.wp(2).clamp(6.0, 8.0)),
                                          ),
                                          child: Icon(_leaveIcon(req.type), color: _leaveIconColor(req.type), size: 20),
                                        ),
                                        SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
                                        Expanded(
                                          child: Text(
                                            req.type.label,
                                            style: TextStyle(
                                              fontSize: context.sp(13).clamp(11.0, 15.0),
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'Poppins',
                                              color: AppColors.textDark,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: statusColor.withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            req.status.name.toUpperCase(),
                                            style: TextStyle(
                                              fontSize: context.sp(9).clamp(8.0, 11.0),
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Inter',
                                              color: statusColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                                    Text(
                                      _formatRange(req.startDate, req.endDate),
                                      style: TextStyle(
                                        fontSize: context.sp(11).clamp(9.0, 13.0),
                                        fontFamily: 'Inter',
                                        color: AppColors.textMedium,
                                      ),
                                    ),
                                    SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
                                    Text(
                                      'Reason: ${req.reason}',
                                      style: TextStyle(
                                        fontSize: context.sp(11).clamp(9.0, 13.0),
                                        fontFamily: 'Inter',
                                        color: AppColors.textLight,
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