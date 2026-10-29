import 'package:flutter/material.dart';
import '../models/internship_models.dart';

class InternshipProvider extends ChangeNotifier {
  // ── State ───────────────────────────────────────────────
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Internship? _internship;
  Internship? get internship => _internship;

  // ── Tab Indices ─────────────────────────────────────────
  int _taskTabIndex = 0;
  int get taskTabIndex => _taskTabIndex;

  int _myInternshipTabIndex = 0;
  int get myInternshipTabIndex => _myInternshipTabIndex;

  // ── Task Submission State ────────────────────────────────
  String? _attachedFileName;
  String? get attachedFileName => _attachedFileName;
  final TextEditingController notesController = TextEditingController();

  // ── Feedback State ───────────────────────────────────────
  final TextEditingController feedbackController = TextEditingController();

  // ── Selected Task ────────────────────────────────────────
  InternshipTask? _selectedTask;
  InternshipTask? get selectedTask => _selectedTask;

  // ── Calendar State ───────────────────────────────────────
  DateTime _calendarMonth = DateTime(2026, 7);
  DateTime get calendarMonth => _calendarMonth;

  DateTime? _selectedCalendarDay;
  DateTime? get selectedCalendarDay => _selectedCalendarDay;

  // ── Completed Internships ────────────────────────────────
  List<CompletedInternship> _completedInternships = [];
  List<CompletedInternship> get completedInternships => _completedInternships;

  // ── SETTERS ─────────────────────────────────────────────
  void setTaskTabIndex(int i) {
    _taskTabIndex = i;
    notifyListeners();
  }

  void setMyInternshipTabIndex(int i) {
    _myInternshipTabIndex = i;
    notifyListeners();
  }

  void attachFile(String name) {
    _attachedFileName = name;
    notifyListeners();
  }

  void removeFile() {
    _attachedFileName = null;
    notifyListeners();
  }

  void selectTask(InternshipTask t) {
    _selectedTask = t;
    notifyListeners();
  }

  void selectTaskById(String taskId) {
    final tasks = _internship?.tasks ?? [];
    try {
      _selectedTask = tasks.firstWhere((t) => t.id == taskId);
    } catch (_) {
      _selectedTask = tasks.isNotEmpty ? tasks.first : null;
    }
    notifyListeners();
  }

  void selectCalendarDay(DateTime day) {
    _selectedCalendarDay = day;
    notifyListeners();
  }

  void previousMonth() {
    _calendarMonth = DateTime(_calendarMonth.year, _calendarMonth.month - 1);
    notifyListeners();
  }

  void nextMonth() {
    _calendarMonth = DateTime(_calendarMonth.year, _calendarMonth.month + 1);
    notifyListeners();
  }

  // ── FILTERED TASKS ───────────────────────────────────────
  List<InternshipTask> get filteredTasks {
    final tasks = _internship?.tasks ?? [];
    switch (_taskTabIndex) {
      case 1:
        return tasks
            .where((t) =>
                t.status == InternshipTaskStatus.pending ||
                t.status == InternshipTaskStatus.inProgress)
            .toList();
      case 2:
        return tasks
            .where((t) => t.status == InternshipTaskStatus.completed)
            .toList();
      default:
        return tasks;
    }
  }

  // ── MY INTERNSHIP FILTER ─────────────────────────────────
  List<CompletedInternship> get filteredMyInternships {
    if (_myInternshipTabIndex == 0) {
      return _completedInternships.where((e) => !e.isCompleted).toList();
    }
    return _completedInternships.where((e) => e.isCompleted).toList();
  }

  // ── CALENDAR EVENTS FOR DAY ──────────────────────────────
  List<CalendarEvent> eventsForDay(DateTime day) {
    return (_internship?.calendarEvents ?? [])
        .where((e) =>
            e.date.year == day.year &&
            e.date.month == day.month &&
            e.date.day == day.day)
        .toList();
  }

  List<CalendarEvent> get upcomingEvents {
    final events = List<CalendarEvent>.from(_internship?.calendarEvents ?? []);
    events.sort((a, b) => a.date.compareTo(b.date));
    return events.take(3).toList();
  }

  // ── ACTIONS ─────────────────────────────────────────────
  void addFeedback() {
    // TODO(API): POST /api/internship/feedback
    final text = feedbackController.text.trim();
    if (text.isEmpty || _internship == null) return;

    final newFeedback = MentorFeedback(
      id: 'fb_${DateTime.now().millisecondsSinceEpoch}',
      category: 'Student Note',
      message: text,
      date: DateTime.now(),
      isPositive: true,
    );

    final updated = List<MentorFeedback>.from(_internship!.feedbackHistory)
      ..insert(0, newFeedback);

    _internship = Internship(
      id: _internship!.id,
      title: _internship!.title,
      batchName: _internship!.batchName,
      batchNumber: _internship!.batchNumber,
      duration: _internship!.duration,
      mode: _internship!.mode,
      startDate: _internship!.startDate,
      endDate: _internship!.endDate,
      progress: _internship!.progress,
      totalTasks: _internship!.totalTasks,
      pendingTasks: _internship!.pendingTasks,
      totalProjects: _internship!.totalProjects,
      ongoingProjects: _internship!.ongoingProjects,
      mentorName: _internship!.mentorName,
      certificateId: _internship!.certificateId,
      overview: _internship!.overview,
      keyTechnologies: _internship!.keyTechnologies,
      tasks: _internship!.tasks,
      projects: _internship!.projects,
      batchMembers: _internship!.batchMembers,
      schedule: _internship!.schedule,
      skills: _internship!.skills,
      achievements: _internship!.achievements,
      mentor: _internship!.mentor,
      feedbackHistory: updated,
      calendarEvents: _internship!.calendarEvents,
      overallPerformance: _internship!.overallPerformance,
      performanceLabel: _internship!.performanceLabel,
    );

    feedbackController.clear();
    notifyListeners();
  }

  Future<void> submitTask() async {
    // TODO(API): POST /api/internship/tasks/:id/submit
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _attachedFileName = null;
    notesController.clear();
    _isLoading = false;
    notifyListeners();
  }

  // ── DATA LOADING ─────────────────────────────────────────
  Future<void> loadInternship() async {
    _isLoading = true;
    notifyListeners();

    // TODO(API): GET /api/internship/current
    await Future.delayed(const Duration(milliseconds: 800));

    _internship = Internship(
      id: '1',
      title: 'Flutter App Development',
      batchName: 'Flutter App Development',
      batchNumber: 'Batch 01',
      duration: '3 Months',
      mode: 'Onsite / Remote',
      startDate: DateTime(2026, 7, 15),
      endDate: DateTime(2026, 10, 15),
      progress: 0.67,
      totalTasks: 8,
      pendingTasks: 2,
      totalProjects: 2,
      ongoingProjects: 1,
      mentorName: 'Usman Ali',
      certificateId: null,
      overview:
          'Learn Flutter from scratch and build real-world mobile applications for Android and iOS. This internship will help you gain practical experience, work on live projects and improve your portfolio.',
      keyTechnologies: ['Flutter', 'Dart', 'Firebase', 'REST API'],
      tasks: [
        InternshipTask(
          id: 't1',
          title: 'Build UI screens',
          description:
              'Design and develop the main screens of the Flutter app including login, home and profile screens.',
          dueDate: DateTime(2026, 7, 22),
          status: InternshipTaskStatus.pending,
          attachments: [
            TaskFile(id: 'f1', fileName: 'UI_guidelines.pdf', sizeMb: 1.2),
          ],
        ),
        InternshipTask(
          id: 't2',
          title: 'API Integration',
          description:
              'Integrate the REST APIs for user auth, product listing, and cart management.',
          dueDate: DateTime(2026, 7, 25),
          status: InternshipTaskStatus.pending,
        ),
        InternshipTask(
          id: 't3',
          title: 'Documentation',
          description:
              'Write technical documentation covering all implemented features.',
          dueDate: DateTime(2026, 7, 28),
          status: InternshipTaskStatus.pending,
        ),
        InternshipTask(
          id: 't4',
          title: 'Project Setup',
          description:
              'Initialize Flutter project with Firebase and folder structure.',
          dueDate: DateTime(2026, 8, 1),
          status: InternshipTaskStatus.inProgress,
        ),
        InternshipTask(
          id: 't5',
          title: 'Final Submission',
          description:
              'Submit the completed project with all required documents.',
          dueDate: DateTime(2026, 8, 10),
          status: InternshipTaskStatus.pending,
        ),
        InternshipTask(
          id: 't6',
          title: 'UI Design Review',
          description: 'Review and refine UI designs based on mentor feedback.',
          dueDate: DateTime(2026, 7, 10),
          status: InternshipTaskStatus.completed,
        ),
        InternshipTask(
          id: 't7',
          title: 'Git Workflow Setup',
          description: 'Set up branching strategy and PR templates.',
          dueDate: DateTime(2026, 7, 12),
          status: InternshipTaskStatus.completed,
        ),
        InternshipTask(
          id: 't8',
          title: 'State Management',
          description: 'Implement Provider-based state management across app.',
          dueDate: DateTime(2026, 7, 18),
          status: InternshipTaskStatus.completed,
        ),
      ],
      projects: [
        InternshipProject(
          id: 'p1',
          title: 'E-Commerce App',
          technologies: 'Flutter + Firebase',
          deadline: DateTime(2026, 8, 5),
          progress: 0.70,
          status: InternshipProjectStatus.inProgress,
        ),
        InternshipProject(
          id: 'p2',
          title: 'Portfolio Website',
          technologies: 'Flutter + API Integration',
          deadline: DateTime(2026, 8, 20),
          progress: 0.40,
          status: InternshipProjectStatus.inProgress,
        ),
      ],
      batchMembers: [
        BatchMember(id: 'bm1', name: 'Areej Khan'),
        BatchMember(id: 'bm2', name: 'Usman Ali'),
        BatchMember(id: 'bm3', name: 'Sara Ahmed'),
        BatchMember(id: 'bm4', name: 'Zain Raza'),
        BatchMember(id: 'bm5', name: 'Bilal Qureshi'),
        BatchMember(id: 'bm6', name: 'Nadia Malik'),
        BatchMember(id: 'bm7', name: 'Omar Sheikh'),
        BatchMember(id: 'bm8', name: 'Fatima Noor'),
      ],
      schedule: [
        BatchScheduleItem(weeks: 'Week 1-2', topic: 'Setup & Basics'),
        BatchScheduleItem(weeks: 'Week 3-4', topic: 'UI Development'),
        BatchScheduleItem(weeks: 'Week 5-6', topic: 'API Integration'),
        BatchScheduleItem(weeks: 'Week 7-8', topic: 'Project Work'),
        BatchScheduleItem(weeks: 'Week 9-12', topic: 'Final Submission'),
      ],
      skills: [
        SkillPerformance(skillName: 'Flutter', score: 0.90),
        SkillPerformance(skillName: 'Dart', score: 0.85),
        SkillPerformance(skillName: 'Firebase', score: 0.80),
        SkillPerformance(skillName: 'UI/UX', score: 0.88),
        SkillPerformance(skillName: 'Team Work', score: 0.92),
      ],
      achievements: [
        Achievement(
          id: 'a1',
          title: 'Consistent Performer',
          description: 'You are doing great! Keep it up.',
          iconName: 'star',
        ),
      ],
      mentor: Mentor(
        id: 'm1',
        name: 'Usman Ali',
        title: 'Senior Flutter Developer',
        rating: 4.8,
        reviewCount: 12,
      ),
      feedbackHistory: [
        MentorFeedback(
          id: 'fb1',
          category: 'Project Review',
          message:
              'Great work on the UI. Keep focusing on code optimization.',
          date: DateTime(2026, 7, 18),
          isPositive: true,
        ),
        MentorFeedback(
          id: 'fb2',
          category: 'Task Feedback',
          message:
              'API integration is well done. Minor improvements needed in error handling.',
          date: DateTime(2026, 7, 12),
          isPositive: true,
        ),
        MentorFeedback(
          id: 'fb3',
          category: 'Overall Performance',
          message:
              'Excellent progress. You are showing great dedication.',
          date: DateTime(2026, 7, 5),
          isPositive: true,
        ),
      ],
      calendarEvents: [
        CalendarEvent(
          id: 'ce1',
          title: 'Build UI screens',
          date: DateTime(2026, 7, 22),
          type: CalendarEventType.taskDue,
        ),
        CalendarEvent(
          id: 'ce2',
          title: 'API Integration',
          date: DateTime(2026, 7, 25),
          type: CalendarEventType.taskDue,
        ),
        CalendarEvent(
          id: 'ce3',
          title: 'E-Commerce Deadline',
          date: DateTime(2026, 7, 18),
          type: CalendarEventType.projectDue,
        ),
        CalendarEvent(
          id: 'ce4',
          title: 'Team Meeting',
          date: DateTime(2026, 7, 20),
          type: CalendarEventType.milestone,
        ),
        CalendarEvent(
          id: 'ce5',
          title: 'Project Setup',
          date: DateTime(2026, 7, 28),
          type: CalendarEventType.taskDue,
        ),
        CalendarEvent(
          id: 'ce6',
          title: 'Documentation',
          date: DateTime(2026, 7, 29),
          type: CalendarEventType.taskDue,
        ),
      ],
      overallPerformance: 0.85,
      performanceLabel: 'Excellent',
    );

    // TODO(API): GET /api/internship/completed
    _completedInternships = [
      CompletedInternship(
        id: 'ci1',
        title: 'Flutter App Development',
        batchName: 'Batch 01 • 3 Months',
        duration: '3 Months',
        startDate: DateTime(2026, 7, 15),
        endDate: DateTime(2026, 10, 15),
        progress: 0.67,
        isCompleted: false,
      ),
      CompletedInternship(
        id: 'ci2',
        title: 'Web Development',
        batchName: 'Batch 02 • 3 Months',
        duration: '3 Months',
        startDate: DateTime(2026, 5, 1),
        endDate: DateTime(2026, 7, 31),
        progress: 1.0,
        isCompleted: true,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    notesController.dispose();
    feedbackController.dispose();
    super.dispose();
  }
}