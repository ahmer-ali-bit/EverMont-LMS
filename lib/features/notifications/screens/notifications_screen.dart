import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/notification_models.dart';
import '../providers/notifications_provider.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationsProvider>().loadNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationsProvider>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(1).clamp(8.0, 16.0)),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Column(
                      children: [
                        const AppBackHeader(title: 'Notifications'),
                        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                        CustomTabBar(
                          tabs: const ['All', 'Assignments', 'Courses', 'System'],
                          selectedIndex: provider.tabIndex,
                          onTabChanged: provider.setTabIndex,
                        ),
                        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                        Expanded(
                          child: provider.filteredNotifications.isEmpty
                              ? _buildEmptyState(context)
                              : ListView.builder(
                                  itemCount: provider.filteredNotifications.length,
                                  itemBuilder: (ctx, index) => _NotificationItem(notification: provider.filteredNotifications[index]),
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

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.notifications_off_outlined, size: 64, color: AppColors.textLight),
          SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
          Text('No New Notifications', style: TextStyle(fontSize: context.sp(18).clamp(16.0, 24.0), fontWeight: FontWeight.bold, fontFamily: 'Poppins', color: AppColors.textDark)),
          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
          Text("You're all caught up! We'll notify you\nwhen something new arrives.", textAlign: TextAlign.center, style: TextStyle(fontSize: context.sp(13).clamp(11.0, 16.0), color: AppColors.textMedium)),
          SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: EdgeInsets.symmetric(horizontal: context.wp(8).clamp(24.0, 36.0), vertical: context.hp(1.5).clamp(12.0, 18.0))),
            onPressed: () => context.go('/home'),
            child: Text('Back to Home', style: TextStyle(fontSize: context.sp(14).clamp(12.0, 18.0), fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _NotificationItem extends StatelessWidget {
  final AppNotification notification;
  const _NotificationItem({required this.notification});

  @override
  Widget build(BuildContext context) {
    IconData icon; Color iconColor;
    if (notification.type == NotificationType.assignments) { icon = Icons.assignment_rounded; iconColor = AppColors.error; }
    else if (notification.type == NotificationType.courses) { icon = Icons.menu_book_rounded; iconColor = AppColors.primary; }
    else if (notification.type == NotificationType.projects) { icon = Icons.folder_rounded; iconColor = AppColors.warning; }
    else { icon = Icons.info_outline_rounded; iconColor = AppColors.teal; }

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: iconColor, size: 24)),
          SizedBox(width: context.wp(3).clamp(10.0, 16.0)),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(notification.title, style: TextStyle(fontSize: context.sp(14).clamp(12.0, 16.0), fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 4),
            Text(notification.subtitle, style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), color: AppColors.textMedium)),
          ])),
          Text(notification.timeAgo, style: TextStyle(fontSize: context.sp(11).clamp(9.0, 13.0), color: AppColors.textLight)),
        ],
      ),
    );
  }
}