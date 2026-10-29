// ── Project Status & Category ──────────────────────────────
enum ProjectStatus { inProgress, completed, notStarted, upcoming }
enum ProjectCategory { all, mobileApp, webDevelopment, aiAutomation, design }

extension ProjectStatusExt on ProjectStatus {
  String get label {
    switch (this) {
      case ProjectStatus.inProgress: return 'In Progress';
      case ProjectStatus.completed: return 'Completed';
      case ProjectStatus.notStarted: return 'Not Started';
      case ProjectStatus.upcoming: return 'Upcoming';
    }
  }
}

extension ProjectCategoryExt on ProjectCategory {
  String get label {
    switch (this) {
      case ProjectCategory.all: return 'All';
      case ProjectCategory.mobileApp: return 'Mobile App';
      case ProjectCategory.webDevelopment: return 'Web Development';
      case ProjectCategory.aiAutomation: return 'AI & Automation';
      case ProjectCategory.design: return 'Design';
    }
  }
}

// ── Task ───────────────────────────────────────────────────
enum TaskStatus { pending, inProgress, completed }
enum TaskPriority { low, medium, high }

extension TaskStatusExt on TaskStatus {
  String get label {
    switch (this) {
      case TaskStatus.pending: return 'Pending';
      case TaskStatus.inProgress: return 'In Progress';
      case TaskStatus.completed: return 'Completed';
    }
  }
}

extension TaskPriorityExt on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.low: return 'Low';
      case TaskPriority.medium: return 'Medium';
      case TaskPriority.high: return 'High';
    }
  }
}

class ProjectTask {
  final String id;
  final String title;
  final TaskStatus status;
  final TaskPriority priority;
  final DateTime dueDate;
  final String description;
  final List<TaskAttachment> attachments;
  final List<TaskComment> comments;

  ProjectTask({
    required this.id,
    required this.title,
    required this.status,
    required this.priority,
    required this.dueDate,
    this.description = '',
    List<TaskAttachment>? attachments,
    List<TaskComment>? comments,
  })  : attachments = attachments ?? [],
        comments = comments ?? [];
}

class TaskAttachment {
  final String id;
  final String fileName;
  final double sizeMb;
  final DateTime uploadedAt;

  TaskAttachment({required this.id, required this.fileName, required this.sizeMb, required this.uploadedAt});
}

class TaskComment {
  final String id;
  final String authorName;
  final String text;
  final DateTime createdAt;

  TaskComment({required this.id, required this.authorName, required this.text, required this.createdAt});
}

// ── Team Member ────────────────────────────────────────────
class TeamMember {
  final String id;
  final String name;
  final String role;
  final String avatarUrl;
  final bool isLead;

  TeamMember({
    required this.id,
    required this.name,
    required this.role,
    this.avatarUrl = '',
    this.isLead = false,
  });

  String get initials {
    if (name.isEmpty) return '?';
    final parts = name.trim().split(' ');
    if (parts.length > 1) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.substring(0, name.length > 1 ? 2 : 1).toUpperCase();
  }
}

// ── Project File ───────────────────────────────────────────
enum ProjectFileType { pdf, json, image, zip, doc, figma, other }

class ProjectFile {
  final String id;
  final String fileName;
  final double sizeMb;
  final DateTime uploadedAt;
  final ProjectFileType type;
  final bool isMyFile;

  ProjectFile({required this.id, required this.fileName, required this.sizeMb, required this.uploadedAt, required this.type, this.isMyFile = false});
}

// ── Activity Timeline ──────────────────────────────────────
enum ActivityType { projectCreated, taskCompleted, taskInProgress, taskPending, milestone }

class ProjectActivity {
  final String id;
  final String title;
  final String description;
  final DateTime timestamp;
  final ActivityType type;
  final String? taskStatus;

  ProjectActivity({required this.id, required this.title, required this.description, required this.timestamp, required this.type, this.taskStatus});
}

// ── Main Project Model ─────────────────────────────────────
class Project {
  final String id;
  final String title;
  final String category;
  final ProjectCategory categoryEnum;
  final DateTime startDate;
  final DateTime dueDate;
  double progress;       // ← MUTABLE
  ProjectStatus status;  // ← MUTABLE (to auto-update to completed)
  final String description;
  final List<String> technologies;
  final List<TeamMember> teamMembers;
  final List<ProjectTask> tasks;
  final List<ProjectFile> files;
  final List<ProjectActivity> activities;
  final String? thumbnailAsset;
  final List<TaskComment> projectComments;

  Project({
    required this.id,
    required this.title,
    required this.category,
    required this.categoryEnum,
    required this.startDate,
    required this.dueDate,
    required this.progress,
    required this.status,
    this.description = '',
    this.technologies = const [],
    List<TeamMember>? teamMembers,
    List<ProjectTask>? tasks,
    List<ProjectFile>? files,
    List<ProjectActivity>? activities,
    this.thumbnailAsset,
    List<TaskComment>? projectComments,
  })  : teamMembers = teamMembers ?? [],
        tasks = tasks ?? [],
        files = files ?? [],
        activities = activities ?? [],
        projectComments = projectComments ?? [];

  int get completedTasks => tasks.where((t) => t.status == TaskStatus.completed).length;
  int get pendingTasks => tasks.where((t) => t.status == TaskStatus.pending).length;
  int get overdueTasks => tasks.where((t) => t.status != TaskStatus.completed && t.dueDate.isBefore(DateTime.now())).length;

  /// Recalculate progress dynamically
  void recalculateProgress() {
    if (tasks.isEmpty) {
      progress = 0.0;
    } else {
      progress = completedTasks / tasks.length;
    }

    // Auto-update project status based on progress
    if (progress >= 1.0) {
      status = ProjectStatus.completed;
    } else if (status == ProjectStatus.completed && progress < 1.0) {
      status = ProjectStatus.inProgress;
    }
  }
}