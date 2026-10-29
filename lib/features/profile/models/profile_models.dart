enum LearningCategory {
  flutterDevelopment, webDevelopment, digitalMarketing, uiUxDesign, videoEditing, other
}

extension LearningCategoryExt on LearningCategory {
  String get label {
    switch (this) {
      case LearningCategory.flutterDevelopment: return 'Flutter Development';
      case LearningCategory.webDevelopment: return 'Web Development';
      case LearningCategory.digitalMarketing: return 'Digital Marketing';
      case LearningCategory.uiUxDesign: return 'UI/UX Design';
      case LearningCategory.videoEditing: return 'Video Editing';
      case LearningCategory.other: return 'Other';
    }
  }
}

enum LearningStyle { videoLessons, liveSessions, selfStudy }

extension LearningStyleExt on LearningStyle {
  String get label {
    switch (this) {
      case LearningStyle.videoLessons: return 'Video Lessons';
      case LearningStyle.liveSessions: return 'Live Sessions';
      case LearningStyle.selfStudy: return 'Self Study';
    }
  }
}

class UserAchievement {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final DateTime earnedAt;
  final String iconType;

  UserAchievement({
    required this.id, required this.title, required this.subtitle,
    required this.category, required this.earnedAt, required this.iconType,
  });
}

class PrivacySettings {
  bool profileVisibility;
  bool showProgress;
  bool emailNotifications;

  PrivacySettings({
    this.profileVisibility = true, this.showProgress = true, this.emailNotifications = true,
  });
}

class StudentProfile {
  final String id;
  String name;
  String role;
  String email;
  String phone;
  String bio;
  String location;
  final DateTime enrolledDate;
  String? avatarUrl;
  final int totalCourses;
  final int completedCourses;
  final int inProgressCourses;
  final int totalProjects;
  final int totalCertificates;
  final double attendancePercentage;
  final double overallProgress;
  final int learningStreakDays;
  final String totalStudyTime;
  final String motivationQuote;
  final List<LearningCategory> preferredCategories;
  final LearningStyle learningStyle;
  final List<UserAchievement> achievements;
  final int totalPoints;
  final int totalBadges;
  PrivacySettings privacySettings;

  StudentProfile({
    required this.id, required this.name, required this.role, required this.email,
    required this.phone, required this.bio, required this.location, required this.enrolledDate,
    this.avatarUrl, required this.totalCourses, required this.completedCourses,
    required this.inProgressCourses, required this.totalProjects, required this.totalCertificates,
    required this.attendancePercentage, required this.overallProgress, required this.learningStreakDays,
    required this.totalStudyTime, required this.motivationQuote, required this.preferredCategories,
    required this.learningStyle, required this.achievements, required this.totalPoints,
    required this.totalBadges, required this.privacySettings,
  });
}