class AppNotification {
  final String id;
  final String title;
  final String subtitle;
  final String timeAgo;
  final NotificationType type;
  final bool isRead;

  AppNotification({
    required this.id, required this.title, required this.subtitle,
    required this.timeAgo, required this.type, this.isRead = false,
  });
}
enum NotificationType { all, assignments, courses, projects, system }