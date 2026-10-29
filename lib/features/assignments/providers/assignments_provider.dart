import 'package:flutter/material.dart';
import '../models/assignment_models.dart';

class AssignmentsProvider extends ChangeNotifier {
  // STATE
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Assignment> _assignments = [];
  List<Assignment> get assignments => _assignments;

  Assignment? _selectedAssignment;
  Assignment? get selectedAssignment => _selectedAssignment;

  int _tabIndex = 0; // 0=All, 1=Pending, 2=Submitted, 3=Overdue
  int get tabIndex => _tabIndex;

  int _submissionType = 0; // 0=File Upload, 1=Text Submission
  int get submissionType => _submissionType;

  String? _attachedFileName;
  String? get attachedFileName => _attachedFileName;

  final TextEditingController notesController = TextEditingController();
  final TextEditingController textSubmissionController =
      TextEditingController();

  // SETTERS & TAB MANAGEMENT
  void setTabIndex(int index) {
    _tabIndex = index;
    notifyListeners();
  }

  void setSubmissionType(int type) {
    _submissionType = type;
    notifyListeners();
  }

  List<Assignment> get filteredAssignments {
    switch (_tabIndex) {
      case 0: // All
        return _assignments;
      case 1: // Pending
        return _assignments
            .where((a) => a.status == AssignmentStatus.pending)
            .toList();
      case 2: // Submitted (includes Graded)
        return _assignments
            .where((a) =>
                a.status == AssignmentStatus.submitted ||
                a.status == AssignmentStatus.graded)
            .toList();
      case 3: // Overdue
        return _assignments
            .where((a) => a.status == AssignmentStatus.overdue)
            .toList();
      default:
        return _assignments;
    }
  }

  /// Submissions filtered for the Submission Status screen
  List<Assignment> filteredSubmissions(int tabIndex) {
    final submittedList = _assignments
        .where((a) =>
            a.status == AssignmentStatus.submitted ||
            a.status == AssignmentStatus.graded)
        .toList();

    switch (tabIndex) {
      case 0: // All Submitted/Graded
        return submittedList;
      case 1: // Pending Review (Submitted but not graded)
        return submittedList
            .where((a) => a.status == AssignmentStatus.submitted)
            .toList();
      case 2: // Graded
        return submittedList
            .where((a) => a.status == AssignmentStatus.graded)
            .toList();
      default:
        return submittedList;
    }
  }

  // METHODS
  Future<void> loadAssignments() async {
    _isLoading = true;
    notifyListeners();

    // TODO(API): GET /api/assignments — replace mock data below
    await Future.delayed(const Duration(milliseconds: 800));

    _assignments = [
      Assignment(
        id: '1',
        title: 'UI/UX Design Assignment',
        courseName: 'Flutter App Development',
        courseIcon: '📱',
        dueDate: DateTime(2026, 10, 25),
        totalMarks: 100,
        status: AssignmentStatus.pending,
        description:
            'Design a clean and modern UI for a food delivery app using Figma. Include the following screens:',
        requirements: [
          'Splash Screen',
          'Login / Sign Up',
          'Home Screen',
          'Menu Screen',
          'Cart & Checkout',
        ],
        attachmentName: 'UI_Design_Guidelines.pdf',
        attachmentSizeMb: 2.4,
      ),
      Assignment(
        id: '2',
        title: 'Firebase Integration',
        courseName: 'Web Development',
        courseIcon: '🌐',
        dueDate: DateTime(2026, 10, 18),
        totalMarks: 100,
        status: AssignmentStatus.graded,
        description:
            'Integrate Firebase Auth and Firestore into the existing web project.',
        requirements: [
          'Firebase Auth setup',
          'Firestore CRUD operations',
          'Error handling & feedback',
        ],
        submittedFileUrl: 'Firebase_Integration_v1.zip',
        obtainedMarks: 85,
        submittedAt: DateTime(2026, 10, 18),
      ),
      Assignment(
        id: '3',
        title: 'Digital Marketing Plan',
        courseName: 'Digital Marketing',
        courseIcon: '📈',
        dueDate: DateTime(2026, 10, 15),
        totalMarks: 100,
        status: AssignmentStatus.graded,
        description:
            'Create a comprehensive 3-month digital marketing strategy for a tech startup.',
        requirements: [
          'Target audience analysis',
          'Social media content calendar',
          'Budget allocation & ROI targets',
        ],
        submittedFileUrl: 'Marketing_Plan_Final.pdf',
        obtainedMarks: 92,
        submittedAt: DateTime(2026, 10, 15),
      ),
      Assignment(
        id: '4',
        title: 'Portfolio Website',
        courseName: 'Web Development',
        courseIcon: '💻',
        dueDate: DateTime(2026, 10, 12),
        totalMarks: 100,
        status: AssignmentStatus.submitted,
        description:
            'Build a personal developer portfolio website using HTML, CSS, and JS.',
        requirements: [
          'Fully responsive design',
          'Projects showcase',
          'Contact form integration',
        ],
        submittedFileUrl: 'Portfolio_Website.zip',
        submittedAt: DateTime(2026, 10, 12),
      ),
      Assignment(
        id: '5',
        title: 'Video Editing Task',
        courseName: 'Video Editing',
        dueDate: DateTime(2026, 10, 10),
        courseIcon: '🎬',
        totalMarks: 100,
        status: AssignmentStatus.overdue,
        description:
            'Edit a 3-minute promotional video using provided raw footage.',
        requirements: [
          'Color grading',
          'Audio sync & background music',
          'Title cards & lower thirds',
          'Export in 1080p MP4 format',
        ],
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  void selectAssignment(String id) {
    try {
      _selectedAssignment = _assignments.firstWhere((a) => a.id == id);
    } catch (_) {
      if (_assignments.isNotEmpty) {
        _selectedAssignment = _assignments.first;
      }
    }
    _attachedFileName = null;
    notesController.clear();
    textSubmissionController.clear();
    _submissionType = 0;
    notifyListeners();
  }

  void attachFile(String fileName) {
    _attachedFileName = fileName;
    notifyListeners();
  }

  void removeFile() {
    _attachedFileName = null;
    notifyListeners();
  }

  Future<void> submitAssignment() async {
    // TODO(API): POST /api/assignments/:id/submit — attach file/text + notes
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    if (_selectedAssignment != null) {
      final idx =
          _assignments.indexWhere((a) => a.id == _selectedAssignment!.id);
      if (idx != -1) {
        _assignments[idx] = _assignments[idx].copyWith(
          status: AssignmentStatus.submitted,
          submittedFileUrl: _attachedFileName ?? 'Submission_Text.txt',
          additionalNotes: notesController.text.trim(),
          submittedAt: DateTime.now(),
        );
        _selectedAssignment = _assignments[idx];
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    notesController.dispose();
    textSubmissionController.dispose();
    super.dispose();
  }
}
