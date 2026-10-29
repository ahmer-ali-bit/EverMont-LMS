import 'package:flutter/material.dart';
import '../models/notification_models.dart';

class NotificationsProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<AppNotification> _notifications = [];
  int _tabIndex = 0;
  int get tabIndex => _tabIndex;

  void setTabIndex(int index) {
    _tabIndex = index;
    notifyListeners();
  }

  List<AppNotification> get filteredNotifications {
    if (_tabIndex == 0) return _notifications;
    final type = [NotificationType.all, NotificationType.assignments, NotificationType.courses, NotificationType.system][_tabIndex];
    return _notifications.where((n) => n.type == type).toList();
  }

  Future<void> loadNotifications() async {
    _isLoading = true; notifyListeners();
    // TODO(API): GET /api/notifications
    await Future.delayed(const Duration(milliseconds: 800));
    _notifications = [
      AppNotification(id: '1', title: 'Assignment Due', subtitle: 'UI/UX Design Assignment due tomorrow.', timeAgo: '31 min', type: NotificationType.assignments),
      AppNotification(id: '2', title: 'New Course Available', subtitle: 'Advanced Flutter is available in your dashboard.', timeAgo: '31 min', type: NotificationType.courses),
      AppNotification(id: '3', title: 'Project Feedback', subtitle: 'Your project has received feedback from the mentor.', timeAgo: '41 min', type: NotificationType.system), // treated as system for tabs
      AppNotification(id: '4', title: 'System Update', subtitle: 'App maintenance tonight.', timeAgo: '14 hr', type: NotificationType.system),
    ];
    _isLoading = false; notifyListeners();
  }
}