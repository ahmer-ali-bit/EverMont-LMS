// ── Task Status ──────────────────────────────────────────
enum InternshipTaskStatus { completed, inProgress, pending }

extension InternshipTaskStatusExt on InternshipTaskStatus {
  String get label {
    switch (this) {
      case InternshipTaskStatus.completed:
        return 'Completed';
      case InternshipTaskStatus.inProgress:
        return 'In Progress';
      case InternshipTaskStatus.pending:
        return 'Pending';
    }
  }
}

// ── Internship Task ──────────────────────────────────────
class InternshipTask {
  final String id;
  final String title;
  final String description;
  final DateTime dueDate;
  final InternshipTaskStatus status;
  final List<TaskFile> attachments;

  InternshipTask({
    required this.id,
    required this.title,
    this.description = '',
    required this.dueDate,
    required this.status,
    this.attachments = const [],
  });
}

class TaskFile {
  final String id;
  final String fileName;
  final double sizeMb;

  TaskFile({required this.id, required this.fileName, required this.sizeMb});
}

// ── Batch Schedule Item ──────────────────────────────────
class BatchScheduleItem {
  final String weeks;
  final String topic;

  BatchScheduleItem({required this.weeks, required this.topic});
}

// ── Batch Member ─────────────────────────────────────────
class BatchMember {
  final String id;
  final String name;
  final String avatarUrl;

  BatchMember({required this.id, required this.name, this.avatarUrl = ''});
}

// ── Internship Project ───────────────────────────────────
enum InternshipProjectStatus { inProgress, completed, notStarted }

extension InternshipProjectStatusExt on InternshipProjectStatus {
  String get label {
    switch (this) {
      case InternshipProjectStatus.inProgress:
        return 'In Progress';
      case InternshipProjectStatus.completed:
        return 'Completed';
      case InternshipProjectStatus.notStarted:
        return 'Not Started';
    }
  }
}

class InternshipProject {
  final String id;
  final String title;
  final String technologies;
  final DateTime deadline;
  final double progress;
  final InternshipProjectStatus status;

  InternshipProject({
    required this.id,
    required this.title,
    required this.technologies,
    required this.deadline,
    required this.progress,
    required this.status,
  });
}

// ── Skill Performance ────────────────────────────────────
class SkillPerformance {
  final String skillName;
  final double score;

  SkillPerformance({required this.skillName, required this.score});
}

// ── Achievement ──────────────────────────────────────────
class Achievement {
  final String id;
  final String title;
  final String description;
  final String iconName;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
  });
}

// ── Mentor Feedback ──────────────────────────────────────
class MentorFeedback {
  final String id;
  final String category;
  final String message;
  final DateTime date;
  final bool isPositive;

  MentorFeedback({
    required this.id,
    required this.category,
    required this.message,
    required this.date,
    this.isPositive = true,
  });
}

class Mentor {
  final String id;
  final String name;
  final String title;
  final double rating;
  final int reviewCount;
  final String avatarUrl;

  Mentor({
    required this.id,
    required this.name,
    required this.title,
    required this.rating,
    required this.reviewCount,
    this.avatarUrl = '',
  });
}

// ── Calendar Event ───────────────────────────────────────
enum CalendarEventType { taskDue, projectDue, completed, milestone }

class CalendarEvent {
  final String id;
  final String title;
  final DateTime date;
  final CalendarEventType type;

  CalendarEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.type,
  });
}

// ── Completed Internship ─────────────────────────────────
class CompletedInternship {
  final String id;
  final String title;
  final String batchName;
  final String duration;
  final DateTime startDate;
  final DateTime endDate;
  final double progress;
  final bool isCompleted;

  CompletedInternship({
    required this.id,
    required this.title,
    required this.batchName,
    required this.duration,
    required this.startDate,
    required this.endDate,
    required this.progress,
    required this.isCompleted,
  });
}

// ── Main Internship Model ────────────────────────────────
class Internship {
  final String id;
  final String title;
  final String batchName;
  final String batchNumber;
  final String duration;
  final String mode;
  final DateTime startDate;
  final DateTime endDate;
  final double progress;
  final int totalTasks;
  final int pendingTasks;
  final int totalProjects;
  final int ongoingProjects;
  final String? mentorName;
  final String? certificateId;
  final String overview;
  final List<String> keyTechnologies;
  final List<InternshipTask> tasks;
  final List<InternshipProject> projects;
  final List<BatchMember> batchMembers;
  final List<BatchScheduleItem> schedule;
  final List<SkillPerformance> skills;
  final List<Achievement> achievements;
  final Mentor? mentor;
  final List<MentorFeedback> feedbackHistory;
  final List<CalendarEvent> calendarEvents;
  final double overallPerformance;
  final String performanceLabel;

  Internship({
    required this.id,
    required this.title,
    required this.batchName,
    required this.batchNumber,
    required this.duration,
    required this.mode,
    required this.startDate,
    required this.endDate,
    required this.progress,
    required this.totalTasks,
    required this.pendingTasks,
    required this.totalProjects,
    required this.ongoingProjects,
    this.mentorName,
    this.certificateId,
    this.overview = '',
    this.keyTechnologies = const [],
    this.tasks = const [],
    this.projects = const [],
    this.batchMembers = const [],
    this.schedule = const [],
    this.skills = const [],
    this.achievements = const [],
    this.mentor,
    this.feedbackHistory = const [],
    this.calendarEvents = const [],
    required this.overallPerformance,
    required this.performanceLabel,
  });
}