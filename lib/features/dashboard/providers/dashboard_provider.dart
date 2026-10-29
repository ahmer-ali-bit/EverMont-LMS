import 'package:flutter/material.dart';
import '../models/dashboard_models.dart';

class DashboardProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  StudentDashboard? _dashboard;
  StudentDashboard? get dashboard => _dashboard;

  Future<void> loadDashboard() async {
    _isLoading = true;
    notifyListeners();

    // TODO(API): Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 800));

    _dashboard = StudentDashboard(
      studentName: 'Areej',
      avatarUrl: '',
      overallProgress: 0.68,
      completedCourses: 5,
      totalCourses: 8,
      continueLearning: ContinueLearning(
        courseId: '1',
        courseTitle: 'Flutter App Development',
        currentModule: 'Module 3 - Firebase Integration',
        currentLesson: 'Lesson 5',
        progress: 0.65,
      ),
      upcomingAssignments: [
        UpcomingAssignment(
          id: '1', // Matches UI/UX Design Assignment
          title: 'UI/UX Design Assignment',
          subtitle: 'Due 25 Oct · High Priority',
          dueDate: DateTime(2026, 10, 25),
          priority: AssignmentPriority.high,
        ),
        UpcomingAssignment(
          id: '2', // Matches Firebase Integration
          title: 'Firebase Integration',
          subtitle: 'Due 18 Oct · Medium Priority',
          dueDate: DateTime(2026, 10, 18),
          priority: AssignmentPriority.medium,
        ),
      ],
    );

    _isLoading = false;
    notifyListeners();
  }
}
