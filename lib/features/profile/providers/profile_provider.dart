import 'package:flutter/material.dart';
import '../models/profile_models.dart';

class ProfileProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  StudentProfile? _profile;
  StudentProfile? get profile => _profile;

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;

  List<LearningCategory> _selectedCategories = [];
  LearningStyle? _selectedStyle;
  List<LearningCategory> get selectedCategories => _selectedCategories;
  LearningStyle? get selectedStyle => _selectedStyle;

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    // TODO(API): PUT /api/profile/settings — save dark mode preference
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleCategory(LearningCategory cat) {
    if (_selectedCategories.contains(cat)) {
      _selectedCategories.remove(cat);
    } else {
      _selectedCategories.add(cat);
    }
    notifyListeners();
  }

  void setLearningStyle(LearningStyle style) {
    _selectedStyle = style;
    notifyListeners();
  }

  void togglePrivacy(String field) {
    if (_profile == null) return;
    switch (field) {
      case 'profileVisibility':
        _profile!.privacySettings.profileVisibility = !_profile!.privacySettings.profileVisibility;
        break;
      case 'showProgress':
        _profile!.privacySettings.showProgress = !_profile!.privacySettings.showProgress;
        break;
      case 'emailNotifications':
        _profile!.privacySettings.emailNotifications = !_profile!.privacySettings.emailNotifications;
        break;
    }
    notifyListeners();
  }

  void initEditForm() {
    if (_profile == null) return;
    nameController.text = _profile!.name;
    emailController.text = _profile!.email;
    phoneController.text = _profile!.phone;
    bioController.text = _profile!.bio;
    locationController.text = _profile!.location;
    _selectedCategories = List.from(_profile!.preferredCategories);
    _selectedStyle = _profile!.learningStyle;
  }
  
  void updateAvatar(String newPath) {
    if (_profile == null) return;
    _profile!.avatarUrl = newPath;
    notifyListeners();
  }

  Future<void> saveProfile() async {
    if (_profile == null) return;
    _isLoading = true; notifyListeners();
    // TODO(API): PUT /api/profile — send updated profile data
    await Future.delayed(const Duration(seconds: 1));
    _profile!.name = nameController.text.trim();
    _profile!.email = emailController.text.trim();
    _profile!.phone = phoneController.text.trim();
    _profile!.bio = bioController.text.trim();
    _profile!.location = locationController.text.trim();
    _isLoading = false; notifyListeners();
  }

  Future<void> savePreferences() async {
    _isLoading = true; notifyListeners();
    // TODO(API): PUT /api/profile/preferences
    await Future.delayed(const Duration(milliseconds: 600));
    if (_profile != null) {
      _profile!.preferredCategories.clear();
      _profile!.preferredCategories.addAll(_selectedCategories);
    }
    _isLoading = false; notifyListeners();
  }

  Future<bool> changePassword() async {
    _isLoading = true; notifyListeners();
    // TODO(API): POST /api/auth/change-password
    await Future.delayed(const Duration(seconds: 1));
    currentPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
    _isLoading = false; notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _isLoading = true; notifyListeners();
    // TODO(API): POST /api/auth/logout — clear token, session
    await Future.delayed(const Duration(milliseconds: 500));
    _isLoading = false; notifyListeners();
  }

  Future<void> loadProfile() async {
    _isLoading = true; notifyListeners();
    // TODO(API): GET /api/profile
    await Future.delayed(const Duration(milliseconds: 800));

    _profile = StudentProfile(
      id: '1', name: 'Areej Khan', role: 'Student', email: 'areejkhan@gmail.com',
      phone: '+92 312 3456789', bio: 'Passionate learner | Flutter Developer in progress | Always open to new opportunities.',
      location: 'Pakistan', enrolledDate: DateTime(2026, 8, 1), avatarUrl: '',
      totalCourses: 5, completedCourses: 3, inProgressCourses: 2, totalProjects: 3, totalCertificates: 2,
      attendancePercentage: 92, overallProgress: 0.68, learningStreakDays: 12, totalStudyTime: '24h 30m',
      motivationQuote: '"Small steps every day lead to big results."',
      preferredCategories: [LearningCategory.flutterDevelopment, LearningCategory.uiUxDesign],
      learningStyle: LearningStyle.videoLessons,
      achievements: [
        UserAchievement(id: 'a1', title: 'Course Completed', subtitle: 'Flutter Basics', category: 'Course Completed', earnedAt: DateTime(2026, 8, 20), iconType: 'course'),
        UserAchievement(id: 'a2', title: 'Project Submitted', subtitle: 'E-Commerce App', category: 'Project Submitted', earnedAt: DateTime(2026, 8, 15), iconType: 'project'),
        UserAchievement(id: 'a3', title: 'Quiz Champion', subtitle: 'Grade 95%', category: 'Quiz Champion', earnedAt: DateTime(2026, 8, 10), iconType: 'quiz'),
      ],
      totalPoints: 12, totalBadges: 5,
      privacySettings: PrivacySettings(profileVisibility: true, showProgress: true, emailNotifications: true),
    );
    _isLoading = false; notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    bioController.dispose();
    locationController.dispose();
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}