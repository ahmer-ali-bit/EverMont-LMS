import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/attendance_models.dart';
import '../providers/attendance_provider.dart';

class AttendanceNotificationsScreen extends StatelessWidget {
  const AttendanceNotificationsScreen({super.key});

  IconData _notifIcon(AttendanceNotifType type) {
    switch (type) {
      case AttendanceNotifType.attendance: return Icons.check_circle_rounded;
      case AttendanceNotifType.leave: return Icons.event_available_rounded;
      case AttendanceNotifType.system: return Icons.notifications_rounded;
    }
  }

  Color _notifColor(AttendanceNotifType type) {
    switch (type) {
      case AttendanceNotifType.attendance: return AppColors.success;
      case AttendanceNotifType.leave: return AppColors.primary;
      case AttendanceNotifType.system: return AppColors.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();
    final notifs = provider.filteredNotifications;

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
                  const AppBackHeader(title: 'Notifications'),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),
                  CustomTabBar(
                    tabs: const ['All', 'Attendance', 'Leave', 'System'],
                    selectedIndex: provider.notifTabIndex,
                    onTabChanged: provider.setNotifTab,
                    isFilled: false,
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  Expanded(
                    child: notifs.isEmpty
                        ? const Center(
                            child: Text(
                              'No notifications.',
                              style: TextStyle(color: AppColors.textLight),
                            ),
                          )
                        : ListView.builder(
                            itemCount: notifs.length,
                            itemBuilder: (context, index) {
                              final item = notifs[index];
                              return Container(
                                margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 12.0)),
                                padding: EdgeInsets.all(context.wp(3.5).clamp(10.0, 16.0)),
                                decoration: BoxDecoration(
                                  color: item.isRead ? AppColors.surface : AppColors.primary.withValues(alpha: 0.04),
                                  borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(_notifIcon(item.type), color: _notifColor(item.type), size: 22),
                                    SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  item.title,
                                                  style: TextStyle(
                                                    fontSize: context.sp(12).clamp(10.0, 14.0),
                                                    fontWeight: FontWeight.w600,
                                                    fontFamily: 'Poppins',
                                                    color: AppColors.textDark,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                item.timeAgo,
                                                style: TextStyle(
                                                  fontSize: context.sp(10).clamp(8.0, 12.0),
                                                  fontFamily: 'Inter',
                                                  color: AppColors.textLight,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
                                          Text(
                                            item.subtitle,
                                            style: TextStyle(
                                              fontSize: context.sp(11).clamp(9.0, 13.0),
                                              fontFamily: 'Inter',
                                              color: AppColors.textMedium,
                                            ),
                                          ),
                                        ],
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