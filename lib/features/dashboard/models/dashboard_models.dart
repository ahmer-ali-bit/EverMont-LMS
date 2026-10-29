class StudentDashboard {
  final String studentName;
  final String avatarUrl;
  final double overallProgress;
  final int completedCourses;
  final int totalCourses;
  final ContinueLearning? continueLearning;
  final List<UpcomingAssignment> upcomingAssignments;

  StudentDashboard({
    required this.studentName,
    required this.avatarUrl,
    required this.overallProgress,
    required this.completedCourses,
    required this.totalCourses,
    this.continueLearning,
    this.upcomingAssignments = const [],
  });
}

class ContinueLearning {
  final String courseId;
  final String courseTitle;
  final String currentModule;
  final String currentLesson;
  final double progress;

  ContinueLearning({
    required this.courseId,
    required this.courseTitle,
    required this.currentModule,
    required this.currentLesson,
    required this.progress,
  });
}

class UpcomingAssignment {
  final String id;
  final String title;
  final String subtitle;
  final DateTime dueDate;
  final AssignmentPriority priority;

  UpcomingAssignment({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.dueDate,
    required this.priority,
  });
}

enum AssignmentPriority { high, medium, low }

class QuickNavItem {
  final String label;
  final String iconPath;

  QuickNavItem({required this.label, required this.iconPath});
}
