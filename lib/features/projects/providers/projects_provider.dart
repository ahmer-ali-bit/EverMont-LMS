import 'dart:async';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/project_models.dart';

class ProjectsProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Project> _projects = [];
  List<Project> get projects => _projects;

  Project? _selectedProject;
  Project? get selectedProject => _selectedProject;

  ProjectTask? _selectedTask;
  ProjectTask? get selectedTask => _selectedTask;

  int _dashboardTabIndex = 0;
  int get dashboardTabIndex => _dashboardTabIndex;

  int _detailTabIndex = 0;
  int get detailTabIndex => _detailTabIndex;

  int _taskTabIndex = 0;
  int get taskTabIndex => _taskTabIndex;

  int _filesTabIndex = 0;
  int get filesTabIndex => _filesTabIndex;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  ProjectStatus? _filterStatus;
  ProjectCategory _filterCategory = ProjectCategory.all;
  String _filterDueDate = 'All';
  String _sortBy = 'Newest First';

  ProjectStatus? get filterStatus => _filterStatus;
  ProjectCategory get filterCategory => _filterCategory;
  String get filterDueDate => _filterDueDate;
  String get sortBy => _sortBy;

  final TextEditingController commentController = TextEditingController();
  final TextEditingController taskCommentController = TextEditingController();
  
  String? _attachedFileName;
  String? get attachedFileName => _attachedFileName;

  void setDashboardTabIndex(int i) { _dashboardTabIndex = i; notifyListeners(); }
  void setDetailTabIndex(int i) { _detailTabIndex = i; notifyListeners(); }
  void setTaskTabIndex(int i) { _taskTabIndex = i; notifyListeners(); }
  void setFilesTabIndex(int i) { _filesTabIndex = i; notifyListeners(); }

  void setSearchQuery(String q) { _searchQuery = q; notifyListeners(); }
  void setFilterStatus(ProjectStatus? s) { _filterStatus = s; notifyListeners(); }
  void setFilterCategory(ProjectCategory c) { _filterCategory = c; notifyListeners(); }
  void setFilterDueDate(String d) { _filterDueDate = d; notifyListeners(); }
  void setSortBy(String s) { _sortBy = s; notifyListeners(); }

  void clearAllFilters() {
    _filterStatus = null;
    _filterCategory = ProjectCategory.all;
    _filterDueDate = 'All';
    _sortBy = 'Newest First';
    _searchQuery = '';
    notifyListeners();
  }

  void removeFile() { _attachedFileName = null; notifyListeners(); }

  // ── REAL FILE PICKER FOR TASK SUBMISSION ──
  Future<void> pickTaskAttachment() async {
    try {
      final List<PlatformFile> result = await FilePicker.pickFiles();
      if (result != null && result.isNotEmpty) {
        _attachedFileName = result.first.name;
        notifyListeners();
      }
    } catch (e) {
      debugPrint("File picker error: $e");
    }
  }

  // ── REAL FILE PICKER FOR PROJECT FILES ──
  Future<void> pickAndUploadProjectFile() async {
    try {
      final List<PlatformFile> result = await FilePicker.pickFiles();
      if (result != null && result.isNotEmpty && _selectedProject != null) {
        final file = result.first;
        
        ProjectFileType type = ProjectFileType.other;
        final ext = file.extension?.toLowerCase();
        if (ext == 'pdf') {
          type = ProjectFileType.pdf;
        } else if (ext == 'zip' || ext == 'rar') type = ProjectFileType.zip;
        else if (ext == 'json') type = ProjectFileType.json;
        else if (ext == 'doc' || ext == 'docx') type = ProjectFileType.doc;
        else if (ext == 'png' || ext == 'jpg' || ext == 'jpeg') type = ProjectFileType.image;
        else if (ext == 'fig') type = ProjectFileType.figma;

        double sizeMb = (file.lengthSync() ?? 0) / (1024 * 1024);

        _selectedProject!.files.insert(0, ProjectFile(
          id: 'f_${DateTime.now().millisecondsSinceEpoch}',
          fileName: file.name,
          sizeMb: double.parse(sizeMb.toStringAsFixed(2)),
          uploadedAt: DateTime.now(),
          type: type,
          isMyFile: true,
        ));
        notifyListeners();
      }
    } catch (e) {
      debugPrint("File picker error: $e");
    }
  }

  List<Project> get searchFilteredProjects {
    var result = _projects;
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result.where((p) => p.title.toLowerCase().contains(q) || p.category.toLowerCase().contains(q)).toList();
    }
    if (_filterStatus != null) result = result.where((p) => p.status == _filterStatus).toList();
    if (_filterCategory != ProjectCategory.all) result = result.where((p) => p.categoryEnum == _filterCategory).toList();
    return result;
  }

  List<Project> get filteredProjects {
    var result = searchFilteredProjects;
    switch (_dashboardTabIndex) {
      case 1: result = result.where((p) => p.status == ProjectStatus.inProgress).toList(); break;
      case 2: result = result.where((p) => p.status == ProjectStatus.completed).toList(); break;
      case 3: result = result.where((p) => p.status == ProjectStatus.upcoming || p.status == ProjectStatus.notStarted).toList(); break;
    }
    return result;
  }

  List<ProjectTask> get filteredTasks {
    final tasks = _selectedProject?.tasks ?? [];
    switch (_taskTabIndex) {
      case 1: return tasks.where((t) => t.status == TaskStatus.pending).toList();
      case 2: return tasks.where((t) => t.status == TaskStatus.inProgress).toList();
      case 3: return tasks.where((t) => t.status == TaskStatus.completed).toList();
      default: return tasks;
    }
  }

  List<ProjectFile> get filteredFiles {
    final files = _selectedProject?.files ?? [];
    if (_filesTabIndex == 1) return files.where((f) => f.isMyFile).toList();
    return files;
  }

  void selectProject(String id) {
    _selectedProject = _projects.where((p) => p.id == id).firstOrNull ?? (_projects.isNotEmpty ? _projects.first : null);
    _detailTabIndex = 0;
    _taskTabIndex = 0;
    _filesTabIndex = 0;
    notifyListeners();
  }

  void selectTask(String taskId) {
    _selectedTask = _selectedProject?.tasks.where((t) => t.id == taskId).firstOrNull;
    notifyListeners();
  }

  // ── DYNAMIC TASK ADDITION (Progress updates) ──
  void addNewTask(String title, TaskPriority priority) {
    if (_selectedProject == null || title.isEmpty) return;
    
    _selectedProject!.tasks.insert(0, ProjectTask(
      id: 't_${DateTime.now().millisecondsSinceEpoch}',
      title: title, status: TaskStatus.pending, priority: priority,
      dueDate: DateTime.now().add(const Duration(days: 7)),
      description: 'Newly created task pending for assignment.',
    ));

    _selectedProject!.activities.insert(0, ProjectActivity(
      id: 'a_${DateTime.now().millisecondsSinceEpoch}',
      title: 'Added Task: $title',
      description: 'by You',
      timestamp: DateTime.now(),
      type: ActivityType.taskPending,
    ));

    // 🔄 RECALCULATE PROGRESS
    _selectedProject!.recalculateProgress();
    notifyListeners();
  }

  void addNewMember(String name, String role) {
    if (_selectedProject == null || name.isEmpty) return;
    _selectedProject!.teamMembers.add(TeamMember(id: 'm_${DateTime.now().millisecondsSinceEpoch}', name: name, role: role));
    notifyListeners();
  }

  void addProjectComment(String text) {
    if (text.trim().isEmpty || _selectedProject == null) return;
    _selectedProject!.projectComments.add(TaskComment(id: 'c_${DateTime.now().millisecondsSinceEpoch}', authorName: 'You', text: text.trim(), createdAt: DateTime.now()));
    commentController.clear();
    notifyListeners();
  }

  void addTaskComment(String text) {
    if (text.trim().isEmpty || _selectedTask == null) return;
    _selectedTask!.comments.add(TaskComment(id: 'tc_${DateTime.now().millisecondsSinceEpoch}', authorName: 'You', text: text.trim(), createdAt: DateTime.now()));
    taskCommentController.clear();
    notifyListeners();
  }

  // ── DYNAMIC TASK COMPLETION (Progress updates) ──
  Future<void> submitTask() async {
    _isLoading = true; notifyListeners();
    await Future.delayed(const Duration(seconds: 1)); // API Simulate
    
    if (_selectedTask != null && _selectedProject != null) {
      int index = _selectedProject!.tasks.indexWhere((t) => t.id == _selectedTask!.id);
      if (index != -1) {
        _selectedProject!.tasks[index] = ProjectTask(
          id: _selectedTask!.id, title: _selectedTask!.title, 
          status: TaskStatus.completed, // MARK AS COMPLETED
          priority: _selectedTask!.priority, dueDate: _selectedTask!.dueDate,
          description: _selectedTask!.description, attachments: _selectedTask!.attachments, comments: _selectedTask!.comments,
        );
        _selectedTask = _selectedProject!.tasks[index];

        _selectedProject!.activities.insert(0, ProjectActivity(
          id: 'ac_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Task Completed: ${_selectedTask!.title}',
          description: 'by You',
          timestamp: DateTime.now(),
          type: ActivityType.taskCompleted,
        ));

        // 🔄 RECALCULATE PROGRESS
        _selectedProject!.recalculateProgress();
      }
    }
    
    _attachedFileName = null;
    _isLoading = false; notifyListeners();
  }

  Future<void> loadProjects() async {
    _isLoading = true; notifyListeners();
    await Future.delayed(const Duration(milliseconds: 600));

    _projects = [
      Project(
        id: '1', title: 'E-Commerce App', category: 'Mobile App Development', categoryEnum: ProjectCategory.mobileApp,
        startDate: DateTime(2026, 7, 15), dueDate: DateTime(2026, 8, 25), progress: 0.50, status: ProjectStatus.inProgress, // 1 of 2 completed
        description: 'Build a complete e-commerce mobile application with user authentication, product catalog, cart, and payment integration.',
        technologies: ['Flutter', 'Firebase', 'REST API', 'Payment Gateway'],
        teamMembers: [TeamMember(id: 't1', name: 'Areej Khan', role: 'Team Lead', isLead: true), TeamMember(id: 't2', name: 'Usman Ali', role: 'Developer')],
        tasks: [
          ProjectTask(id: 'task1', title: 'Design UI Screens', status: TaskStatus.completed, priority: TaskPriority.high, dueDate: DateTime(2026, 7, 18), attachments: [TaskAttachment(id: 'a1', fileName: 'firebase-setup.pdf', sizeMb: 2.4, uploadedAt: DateTime(2026, 7, 8))]),
          ProjectTask(id: 'task2', title: 'Setup Firebase', status: TaskStatus.inProgress, priority: TaskPriority.medium, dueDate: DateTime(2026, 7, 22)),
        ],
        files: [
          ProjectFile(id: 'f1', fileName: 'design-ui.fig', sizeMb: 2.4, uploadedAt: DateTime(2026, 7, 18), type: ProjectFileType.figma),
        ],
        activities: [ProjectActivity(id: 'ac1', title: 'Project Created', description: 'by Admin', timestamp: DateTime(2026, 7, 15, 10, 0), type: ActivityType.projectCreated)],
        projectComments: [TaskComment(id: 'pc1', authorName: 'Usman Ali', text: 'The UI looks great!', createdAt: DateTime(2026, 7, 21, 14, 15))],
      ),
    ];
    _projects.first.recalculateProgress(); // Set correct initial progress
    _isLoading = false; notifyListeners();
  }

  @override
  void dispose() { commentController.dispose(); taskCommentController.dispose(); super.dispose(); }
}