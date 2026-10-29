// ===================================================================
// Module 03 — Course Models (Complete Data Layer)
// ===================================================================

enum CourseStatus { notStarted, inProgress, completed }

enum CourseLevel { all, beginner, intermediate, advanced }

enum CourseCategory { all, development, marketing, design }

enum CourseDuration { all, oneToFourWeeks, oneToThreeMonths, threePlusMonths }

class Course {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String thumbnailUrl;
  final CourseCategory category;
  final CourseLevel level;
  final CourseDuration duration;
  final double rating;
  final int reviewCount;
  final int totalHours;
  final int totalModules;
  final int completedModules;
  final CourseStatus status;
  final bool isBookmarked;
  final List<String> learningOutcomes;
  final List<CourseModule> modules;
  final List<CourseReview> reviews;
  final RatingBreakdown ratingBreakdown;

  Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    this.thumbnailUrl = '',
    this.category = CourseCategory.development,
    this.level = CourseLevel.beginner,
    this.duration = CourseDuration.oneToThreeMonths,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.totalHours = 0,
    this.totalModules = 0,
    this.completedModules = 0,
    this.status = CourseStatus.notStarted,
    this.isBookmarked = false,
    this.learningOutcomes = const [],
    this.modules = const [],
    this.reviews = const [],
    this.ratingBreakdown = const RatingBreakdown(),
  });

  double get progress =>
      totalModules > 0 ? completedModules / totalModules : 0.0;

  int get totalLessons => modules.fold(0, (sum, m) => sum + m.totalLessons);

  int get completedLessons =>
      modules.fold(0, (sum, m) => sum + m.completedLessons);

  double get lessonProgress =>
      totalLessons > 0 ? completedLessons / totalLessons : 0.0;

  String get levelLabel {
    switch (level) {
      case CourseLevel.all:
        return 'All';
      case CourseLevel.beginner:
        return 'Beginner';
      case CourseLevel.intermediate:
        return 'Intermediate';
      case CourseLevel.advanced:
        return 'Advanced';
    }
  }

  String get categoryLabel {
    switch (category) {
      case CourseCategory.all:
        return 'All';
      case CourseCategory.development:
        return 'Development';
      case CourseCategory.marketing:
        return 'Marketing';
      case CourseCategory.design:
        return 'Design';
    }
  }

  String get durationLabel {
    switch (duration) {
      case CourseDuration.all:
        return 'All';
      case CourseDuration.oneToFourWeeks:
        return '1-4 weeks';
      case CourseDuration.oneToThreeMonths:
        return '1-3 months';
      case CourseDuration.threePlusMonths:
        return '3+ months';
    }
  }

  String get statusLabel {
    switch (status) {
      case CourseStatus.notStarted:
        return 'Not Started';
      case CourseStatus.inProgress:
        return 'In Progress';
      case CourseStatus.completed:
        return 'Completed';
    }
  }

  Course copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? description,
    String? thumbnailUrl,
    CourseCategory? category,
    CourseLevel? level,
    CourseDuration? duration,
    double? rating,
    int? reviewCount,
    int? totalHours,
    int? totalModules,
    int? completedModules,
    CourseStatus? status,
    bool? isBookmarked,
    List<String>? learningOutcomes,
    List<CourseModule>? modules,
    List<CourseReview>? reviews,
    RatingBreakdown? ratingBreakdown,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      category: category ?? this.category,
      level: level ?? this.level,
      duration: duration ?? this.duration,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      totalHours: totalHours ?? this.totalHours,
      totalModules: totalModules ?? this.totalModules,
      completedModules: completedModules ?? this.completedModules,
      status: status ?? this.status,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      learningOutcomes: learningOutcomes ?? this.learningOutcomes,
      modules: modules ?? this.modules,
      reviews: reviews ?? this.reviews,
      ratingBreakdown: ratingBreakdown ?? this.ratingBreakdown,
    );
  }
}

class CourseModule {
  final String id;
  final String title;
  final int moduleNumber;
  final int totalLessons;
  final int completedLessons;
  final bool isLocked;
  final List<Lesson> lessons;

  CourseModule({
    required this.id,
    required this.title,
    required this.moduleNumber,
    required this.totalLessons,
    required this.completedLessons,
    this.isLocked = false,
    this.lessons = const [],
  });

  bool get isCompleted => completedLessons >= totalLessons && totalLessons > 0;

  double get progress =>
      totalLessons > 0 ? completedLessons / totalLessons : 0.0;

  CourseModule copyWith({
    String? id,
    String? title,
    int? moduleNumber,
    int? totalLessons,
    int? completedLessons,
    bool? isLocked,
    List<Lesson>? lessons,
  }) {
    return CourseModule(
      id: id ?? this.id,
      title: title ?? this.title,
      moduleNumber: moduleNumber ?? this.moduleNumber,
      totalLessons: totalLessons ?? this.totalLessons,
      completedLessons: completedLessons ?? this.completedLessons,
      isLocked: isLocked ?? this.isLocked,
      lessons: lessons ?? this.lessons,
    );
  }
}

class Lesson {
  final String id;
  final String title;
  final String videoUrl;
  final String description;
  final Duration duration;
  final bool isCompleted;
  final bool isLocked;
  final int lessonNumber;
  final String moduleId;
  final String moduleName;
  final List<LessonResource> resources;
  final List<LessonNote> notes;

  Lesson({
    required this.id,
    required this.title,
    this.videoUrl = '',
    this.description = '',
    required this.duration,
    this.isCompleted = false,
    this.isLocked = false,
    required this.lessonNumber,
    required this.moduleId,
    required this.moduleName,
    this.resources = const [],
    this.notes = const [],
  });

  String get durationLabel {
    final mins = duration.inMinutes;
    if (mins < 60) return '$mins min';
    final hrs = mins ~/ 60;
    final rem = mins % 60;
    return rem > 0 ? '${hrs}h ${rem}m' : '${hrs}h';
  }

  Lesson copyWith({
    String? id,
    String? title,
    String? videoUrl,
    String? description,
    Duration? duration,
    bool? isCompleted,
    bool? isLocked,
    int? lessonNumber,
    String? moduleId,
    String? moduleName,
    List<LessonResource>? resources,
    List<LessonNote>? notes,
  }) {
    return Lesson(
      id: id ?? this.id,
      title: title ?? this.title,
      videoUrl: videoUrl ?? this.videoUrl,
      description: description ?? this.description,
      duration: duration ?? this.duration,
      isCompleted: isCompleted ?? this.isCompleted,
      isLocked: isLocked ?? this.isLocked,
      lessonNumber: lessonNumber ?? this.lessonNumber,
      moduleId: moduleId ?? this.moduleId,
      moduleName: moduleName ?? this.moduleName,
      resources: resources ?? this.resources,
      notes: notes ?? this.notes,
    );
  }
}

class LessonResource {
  final String id;
  final String name;
  final String type; // PDF, ZIP, Link
  final String size;
  final String url;

  LessonResource({
    required this.id,
    required this.name,
    required this.type,
    this.size = '',
    this.url = '',
  });
}

class LessonNote {
  final String id;
  final String content;
  final DateTime timestamp;

  LessonNote({
    required this.id,
    required this.content,
    required this.timestamp,
  });
}

class CourseReview {
  final String id;
  final String authorName;
  final String authorAvatar;
  final int rating;
  final String comment;
  final DateTime date;

  CourseReview({
    required this.id,
    required this.authorName,
    this.authorAvatar = '',
    required this.rating,
    required this.comment,
    required this.date,
  });
}

class RatingBreakdown {
  final int fiveStar;
  final int fourStar;
  final int threeStar;
  final int twoStar;
  final int oneStar;

  const RatingBreakdown({
    this.fiveStar = 0,
    this.fourStar = 0,
    this.threeStar = 0,
    this.twoStar = 0,
    this.oneStar = 0,
  });

  int get total => fiveStar + fourStar + threeStar + twoStar + oneStar;

  double percent(int stars) {
    if (total == 0) return 0;
    switch (stars) {
      case 5:
        return fiveStar / total;
      case 4:
        return fourStar / total;
      case 3:
        return threeStar / total;
      case 2:
        return twoStar / total;
      case 1:
        return oneStar / total;
      default:
        return 0;
    }
  }

  RatingBreakdown copyWith({
    int? fiveStar,
    int? fourStar,
    int? threeStar,
    int? twoStar,
    int? oneStar,
  }) {
    return RatingBreakdown(
      fiveStar: fiveStar ?? this.fiveStar,
      fourStar: fourStar ?? this.fourStar,
      threeStar: threeStar ?? this.threeStar,
      twoStar: twoStar ?? this.twoStar,
      oneStar: oneStar ?? this.oneStar,
    );
  }
}
