import 'package:flutter/material.dart';
import '../models/course_models.dart';

class CoursesProvider extends ChangeNotifier {
  // ── Loading State ──
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // ── Course List ──
  List<Course> _courses = [];
  List<Course> get courses => _courses;

  // ── Selected Course ──
  Course? _selectedCourse;
  Course? get selectedCourse => _selectedCourse;

  // ── Current Lesson ──
  Lesson? _currentLesson;
  Lesson? get currentLesson => _currentLesson;

  // ── Current Module ──
  CourseModule? _currentModule;
  CourseModule? get currentModule => _currentModule;

  // ── Tab States ──
  int _courseDetailTab = 0;
  int get courseDetailTab => _courseDetailTab;

  int _lessonContentTab = 0;
  int get lessonContentTab => _lessonContentTab;

  // ── Filter States ──
  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  CourseCategory _filterCategory = CourseCategory.all;
  CourseCategory get filterCategory => _filterCategory;

  CourseLevel _filterLevel = CourseLevel.all;
  CourseLevel get filterLevel => _filterLevel;

  CourseDuration _filterDuration = CourseDuration.all;
  CourseDuration get filterDuration => _filterDuration;

  String _filterTab = 'All';
  String get filterTab => _filterTab;

  // ── Video Player Sim ──
  bool _isPlaying = false;
  bool get isPlaying => _isPlaying;

  Duration _videoPosition = Duration.zero;
  Duration get videoPosition => _videoPosition;

  bool _isMuted = false;
  bool get isMuted => _isMuted;

  bool _isFullscreen = false;
  bool get isFullscreen => _isFullscreen;

  // ═══════════════════════════════════════════════════════════
  // SETTERS
  // ═══════════════════════════════════════════════════════════

  void setCourseDetailTab(int index) {
    _courseDetailTab = index;
    notifyListeners();
  }

  void setLessonContentTab(int index) {
    _lessonContentTab = index;
    notifyListeners();
  }

  void setFilterTab(String tab) {
    _filterTab = tab;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilterCategory(CourseCategory category) {
    _filterCategory = category;
    notifyListeners();
  }

  void setFilterLevel(CourseLevel level) {
    _filterLevel = level;
    notifyListeners();
  }

  void setFilterDuration(CourseDuration duration) {
    _filterDuration = duration;
    notifyListeners();
  }

  void clearAllFilters() {
    _searchQuery = '';
    _filterCategory = CourseCategory.all;
    _filterLevel = CourseLevel.all;
    _filterDuration = CourseDuration.all;
    notifyListeners();
  }

  void togglePlayPause() {
    _isPlaying = !_isPlaying;
    notifyListeners();
  }

  void toggleMute() {
    _isMuted = !_isMuted;
    notifyListeners();
  }

  void toggleFullscreen() {
    _isFullscreen = !_isFullscreen;
    notifyListeners();
  }

  void exitFullscreen() {
    if (_isFullscreen) {
      _isFullscreen = false;
      notifyListeners();
    }
  }

  void setVideoPosition(Duration position) {
    _videoPosition = position;
    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // FILTERED COURSES
  // ═══════════════════════════════════════════════════════════

  List<Course> get filteredCourses {
    var result = _courses;

    // Status filter (for course list screen tabs)
    if (_filterTab == 'In Progress') {
      result =
          result.where((c) => c.status == CourseStatus.inProgress).toList();
    } else if (_filterTab == 'Completed') {
      result = result.where((c) => c.status == CourseStatus.completed).toList();
    }

    // Search filter
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result
          .where((c) =>
              c.title.toLowerCase().contains(q) ||
              c.subtitle.toLowerCase().contains(q) ||
              c.description.toLowerCase().contains(q))
          .toList();
    }

    // Category filter
    if (_filterCategory != CourseCategory.all) {
      result = result.where((c) => c.category == _filterCategory).toList();
    }

    // Level filter
    if (_filterLevel != CourseLevel.all) {
      result = result.where((c) => c.level == _filterLevel).toList();
    }

    // Duration filter
    if (_filterDuration != CourseDuration.all) {
      result = result.where((c) => c.duration == _filterDuration).toList();
    }

    return result;
  }

  // Separate getter for search/filter screen that applies ALL filters
  List<Course> get searchFilteredCourses {
    var result = _courses;

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result
          .where((c) =>
              c.title.toLowerCase().contains(q) ||
              c.subtitle.toLowerCase().contains(q))
          .toList();
    }

    if (_filterCategory != CourseCategory.all) {
      result = result.where((c) => c.category == _filterCategory).toList();
    }

    if (_filterLevel != CourseLevel.all) {
      result = result.where((c) => c.level == _filterLevel).toList();
    }

    if (_filterDuration != CourseDuration.all) {
      result = result.where((c) => c.duration == _filterDuration).toList();
    }

    return result;
  }

  // ═══════════════════════════════════════════════════════════
  // LOAD COURSES (MOCK DATA)
  // ═══════════════════════════════════════════════════════════

  Future<void> loadCourses() async {
    _isLoading = true;
    notifyListeners();

    // ===================================================================
    // TODO(API): GET /api/v1/courses
    // Query params: ?search=&category=&level=&duration=
    // Headers: Authorization: Bearer <token>
    // Response: { "data": [ { id, title, subtitle, ... } ] }
    // Replace simulated Future.delayed with actual Dio client call.
    // ===================================================================
    await Future.delayed(const Duration(milliseconds: 600));

    _courses = _generateMockCourses();

    _isLoading = false;
    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // SELECT COURSE
  // ═══════════════════════════════════════════════════════════

  void selectCourse(String courseId) {
    // ===================================================================
    // TODO(API): GET /api/v1/courses/:courseId
    // Response: { "data": { id, title, modules: [...], reviews: [...] } }
    // Replace with actual Dio client call.
    // ===================================================================
    try {
      _selectedCourse = _courses.firstWhere((c) => c.id == courseId);
    } catch (_) {
      _selectedCourse = _courses.isNotEmpty ? _courses.first : null;
    }
    _courseDetailTab = 0;
    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // SELECT MODULE
  // ═══════════════════════════════════════════════════════════

  void selectModule(String courseId, String moduleId) {
    // ===================================================================
    // TODO(API): GET /api/v1/courses/:courseId/modules/:moduleId
    // Response: { "data": { id, title, lessons: [...] } }
    // ===================================================================
    final course = _courses.firstWhere((c) => c.id == courseId);
    try {
      _currentModule = course.modules.firstWhere((m) => m.id == moduleId);
    } catch (_) {
      _currentModule = course.modules.isNotEmpty ? course.modules.first : null;
    }
    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // SELECT LESSON
  // ═══════════════════════════════════════════════════════════

  void selectLesson(String courseId, String moduleId, String lessonId) {
    // ===================================================================
    // TODO(API): GET /api/v1/courses/:courseId/modules/:moduleId/lessons/:lessonId
    // Response: { "data": { id, title, videoUrl, resources: [...], notes: [...] } }
    // ===================================================================
    final course = _courses.firstWhere((c) => c.id == courseId);
    final module = course.modules.firstWhere((m) => m.id == moduleId);
    try {
      _currentLesson = module.lessons.firstWhere((l) => l.id == lessonId);
    } catch (_) {
      _currentLesson = module.lessons.isNotEmpty ? module.lessons.first : null;
    }
    _lessonContentTab = 0;
    _isPlaying = false;
    _videoPosition = Duration.zero;
    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // MARK LESSON COMPLETE
  // ═══════════════════════════════════════════════════════════

  Future<void> markLessonComplete(
      String courseId, String moduleId, String lessonId) async {
    // ===================================================================
    // TODO(API): POST /api/v1/courses/:courseId/modules/:moduleId/lessons/:lessonId/complete
    // Body: {}
    // Response: { "success": true, "progress": 0.75 }
    // Replace simulated Future.delayed with actual Dio client call.
    // ===================================================================
    await Future.delayed(const Duration(milliseconds: 400));

    final courseIndex = _courses.indexWhere((c) => c.id == courseId);
    if (courseIndex == -1) return;

    final course = _courses[courseIndex];
    final moduleIndex = course.modules.indexWhere((m) => m.id == moduleId);
    if (moduleIndex == -1) return;

    final module = course.modules[moduleIndex];
    final lessonIndex = module.lessons.indexWhere((l) => l.id == lessonId);
    if (lessonIndex == -1) return;

    // Mark lesson complete
    final updatedLessons = List<Lesson>.from(module.lessons);
    updatedLessons[lessonIndex] =
        updatedLessons[lessonIndex].copyWith(isCompleted: true);

    // Unlock next lesson
    if (lessonIndex + 1 < updatedLessons.length) {
      updatedLessons[lessonIndex + 1] =
          updatedLessons[lessonIndex + 1].copyWith(isLocked: false);
    }

    final newCompletedLessons =
        updatedLessons.where((l) => l.isCompleted).length;

    // Update module
    final updatedModules = List<CourseModule>.from(course.modules);
    updatedModules[moduleIndex] = module.copyWith(
      lessons: updatedLessons,
      completedLessons: newCompletedLessons,
    );

    // Unlock next module if current is complete
    if (newCompletedLessons >= module.totalLessons &&
        moduleIndex + 1 < updatedModules.length) {
      updatedModules[moduleIndex + 1] =
          updatedModules[moduleIndex + 1].copyWith(isLocked: false);
    }

    final newCompletedModules =
        updatedModules.where((m) => m.isCompleted).length;

    // Determine new status
    CourseStatus newStatus = course.status;
    if (newCompletedModules >= course.totalModules) {
      newStatus = CourseStatus.completed;
    } else if (newCompletedModules > 0 || newCompletedLessons > 0) {
      newStatus = CourseStatus.inProgress;
    }

    _courses[courseIndex] = course.copyWith(
      modules: updatedModules,
      completedModules: newCompletedModules,
      status: newStatus,
    );

    // Update selected course & current lesson
    _selectedCourse = _courses[courseIndex];
    _currentModule = updatedModules[moduleIndex];
    _currentLesson = updatedLessons[lessonIndex];

    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // TOGGLE BOOKMARK
  // ═══════════════════════════════════════════════════════════

  Future<void> toggleBookmark(String courseId) async {
    // ===================================================================
    // TODO(API): POST /api/v1/courses/:courseId/bookmark
    // Body: { "isBookmarked": true/false }
    // Response: { "success": true }
    // ===================================================================
    await Future.delayed(const Duration(milliseconds: 200));

    final index = _courses.indexWhere((c) => c.id == courseId);
    if (index == -1) return;

    _courses[index] =
        _courses[index].copyWith(isBookmarked: !_courses[index].isBookmarked);

    if (_selectedCourse?.id == courseId) {
      _selectedCourse = _courses[index];
    }

    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // SAVE NOTE
  // ═══════════════════════════════════════════════════════════

  Future<void> saveNote(
      String courseId, String moduleId, String lessonId, String content) async {
    // ===================================================================
    // TODO(API): POST /api/v1/courses/:courseId/modules/:moduleId/lessons/:lessonId/notes
    // Body: { "content": "..." }
    // Response: { "data": { id, content, timestamp } }
    // ===================================================================
    await Future.delayed(const Duration(milliseconds: 300));

    final note = LessonNote(
      id: 'note_${DateTime.now().millisecondsSinceEpoch}',
      content: content,
      timestamp: DateTime.now(),
    );

    final courseIndex = _courses.indexWhere((c) => c.id == courseId);
    if (courseIndex == -1) return;

    final course = _courses[courseIndex];
    final moduleIndex = course.modules.indexWhere((m) => m.id == moduleId);
    if (moduleIndex == -1) return;

    final module = course.modules[moduleIndex];
    final lessonIndex = module.lessons.indexWhere((l) => l.id == lessonId);
    if (lessonIndex == -1) return;

    final updatedNotes =
        List<LessonNote>.from(module.lessons[lessonIndex].notes)..add(note);

    final updatedLessons = List<Lesson>.from(module.lessons);
    updatedLessons[lessonIndex] =
        updatedLessons[lessonIndex].copyWith(notes: updatedNotes);

    final updatedModules = List<CourseModule>.from(course.modules);
    updatedModules[moduleIndex] = module.copyWith(lessons: updatedLessons);

    _courses[courseIndex] = course.copyWith(modules: updatedModules);
    _selectedCourse = _courses[courseIndex];
    _currentModule = updatedModules[moduleIndex];
    _currentLesson = updatedLessons[lessonIndex];

    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // ADD REVIEW
  // ═══════════════════════════════════════════════════════════

  Future<void> addReview(String courseId, int rating, String comment) async {
    // ===================================================================
    // TODO(API): POST /api/v1/courses/:courseId/reviews
    // Body: { "rating": 5, "comment": "..." }
    // Response: { "data": { id, authorName, rating, comment, date } }
    // ===================================================================
    await Future.delayed(const Duration(milliseconds: 300));

    final review = CourseReview(
      id: 'rev_${DateTime.now().millisecondsSinceEpoch}',
      authorName: 'You',
      rating: rating,
      comment: comment,
      date: DateTime.now(),
    );

    final index = _courses.indexWhere((c) => c.id == courseId);
    if (index == -1) return;

    final course = _courses[index];
    final updatedReviews = List<CourseReview>.from(course.reviews)
      ..insert(0, review);

    // Recalculate rating breakdown
    final breakdown = course.ratingBreakdown;
    RatingBreakdown newBreakdown;
    switch (rating) {
      case 5:
        newBreakdown = breakdown.copyWith(fiveStar: breakdown.fiveStar + 1);
        break;
      case 4:
        newBreakdown = breakdown.copyWith(fourStar: breakdown.fourStar + 1);
        break;
      case 3:
        newBreakdown = breakdown.copyWith(threeStar: breakdown.threeStar + 1);
        break;
      case 2:
        newBreakdown = breakdown.copyWith(twoStar: breakdown.twoStar + 1);
        break;
      case 1:
        newBreakdown = breakdown.copyWith(oneStar: breakdown.oneStar + 1);
        break;
      default:
        newBreakdown = breakdown;
    }

    // Recalculate average
    double totalStars = 0;
    for (final r in updatedReviews) {
      totalStars += r.rating;
    }
    final newAvg =
        updatedReviews.isNotEmpty ? totalStars / updatedReviews.length : 0.0;

    _courses[index] = course.copyWith(
      reviews: updatedReviews,
      ratingBreakdown: newBreakdown,
      rating: double.parse(newAvg.toStringAsFixed(1)),
      reviewCount: updatedReviews.length,
    );

    if (_selectedCourse?.id == courseId) {
      _selectedCourse = _courses[index];
    }

    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════
  // GET NEXT LESSON
  // ═══════════════════════════════════════════════════════════

  Lesson? getNextLesson(String courseId, String moduleId, String lessonId) {
    final course = _courses.firstWhere((c) => c.id == courseId);
    final module = course.modules.firstWhere((m) => m.id == moduleId);
    final lessonIndex = module.lessons.indexWhere((l) => l.id == lessonId);

    if (lessonIndex + 1 < module.lessons.length) {
      final next = module.lessons[lessonIndex + 1];
      if (!next.isLocked) return next;
    }

    // Check next module's first lesson
    final moduleIndex = course.modules.indexWhere((m) => m.id == moduleId);
    if (moduleIndex + 1 < course.modules.length) {
      final nextModule = course.modules[moduleIndex + 1];
      if (!nextModule.isLocked && nextModule.lessons.isNotEmpty) {
        return nextModule.lessons.first;
      }
    }

    return null;
  }

  // ═══════════════════════════════════════════════════════════
  // MOCK DATA GENERATOR
  // ═══════════════════════════════════════════════════════════

  List<Course> _generateMockCourses() {
    return [
      _buildFlutterCourse(),
      _buildMarketingCourse(),
      _buildWebDevCourse(),
      _buildUIUXCourse(),
      _buildVideoEditingCourse(),
    ];
  }

  Course _buildFlutterCourse() {
    final modules = [
      CourseModule(
        id: 'm1',
        title: 'Introduction to Flutter',
        moduleNumber: 1,
        totalLessons: 2,
        completedLessons: 2,
        lessons: [
          Lesson(
            id: 'l1_1',
            title: 'What is Flutter?',
            moduleId: 'm1',
            moduleName: 'Introduction to Flutter',
            lessonNumber: 1,
            duration: const Duration(minutes: 30),
            isCompleted: true,
            description: 'Overview of Flutter framework and its advantages.',
            resources: [
              LessonResource(
                  id: 'r1',
                  name: 'Flutter Overview PDF',
                  type: 'PDF',
                  size: '1.2 MB'),
            ],
            notes: [
              LessonNote(
                  id: 'n1',
                  content: 'Flutter uses Dart language.',
                  timestamp: DateTime.now().subtract(const Duration(days: 5))),
            ],
          ),
          Lesson(
            id: 'l1_2',
            title: 'Setting Up Environment',
            moduleId: 'm1',
            moduleName: 'Introduction to Flutter',
            lessonNumber: 2,
            duration: const Duration(minutes: 45),
            isCompleted: true,
            description: 'Install Flutter SDK, Android Studio, and VS Code.',
          ),
        ],
      ),
      CourseModule(
        id: 'm2',
        title: 'Dart Basics',
        moduleNumber: 2,
        totalLessons: 2,
        completedLessons: 0,
        isLocked: false,
        lessons: [
          Lesson(
            id: 'l2_1',
            title: 'Dart Basics',
            moduleId: 'm2',
            moduleName: 'Dart Basics',
            lessonNumber: 1,
            duration: const Duration(minutes: 45),
            isCompleted: false,
            description: 'Learn Dart syntax, variables, and control flow.',
            resources: [
              LessonResource(
                  id: 'r2',
                  name: 'Dart Cheat Sheet',
                  type: 'PDF',
                  size: '800 KB'),
              LessonResource(
                  id: 'r3',
                  name: 'Dart Practice Files',
                  type: 'ZIP',
                  size: '2.1 MB'),
            ],
          ),
          Lesson(
            id: 'l2_2',
            title: 'Variables & Data Types',
            moduleId: 'm2',
            moduleName: 'Dart Basics',
            lessonNumber: 2,
            duration: const Duration(minutes: 42),
            isCompleted: false,
            isLocked: true,
            description:
                'Understanding var, final, const, and data types in Dart.',
          ),
        ],
      ),
      CourseModule(
        id: 'm3',
        title: 'Flutter Widgets',
        moduleNumber: 3,
        totalLessons: 2,
        completedLessons: 0,
        isLocked: true,
        lessons: [
          Lesson(
            id: 'l3_1',
            title: 'Stateless Widgets',
            moduleId: 'm3',
            moduleName: 'Flutter Widgets',
            lessonNumber: 1,
            duration: const Duration(minutes: 38),
            isCompleted: false,
            isLocked: true,
            description: 'Build UI with StatelessWidget.',
          ),
          Lesson(
            id: 'l3_2',
            title: 'Stateful Widgets',
            moduleId: 'm3',
            moduleName: 'Flutter Widgets',
            lessonNumber: 2,
            duration: const Duration(minutes: 50),
            isCompleted: false,
            isLocked: true,
            description: 'Manage state with StatefulWidget.',
          ),
        ],
      ),
      CourseModule(
        id: 'm4',
        title: 'Layout & Navigation',
        moduleNumber: 4,
        totalLessons: 2,
        completedLessons: 0,
        isLocked: true,
        lessons: [
          Lesson(
            id: 'l4_1',
            title: 'Row, Column & Stack',
            moduleId: 'm4',
            moduleName: 'Layout & Navigation',
            lessonNumber: 1,
            duration: const Duration(minutes: 35),
            isCompleted: false,
            isLocked: true,
            description: 'Master Flutter layout widgets.',
          ),
          Lesson(
            id: 'l4_2',
            title: 'Navigator & Routes',
            moduleId: 'm4',
            moduleName: 'Layout & Navigation',
            lessonNumber: 2,
            duration: const Duration(minutes: 40),
            isCompleted: false,
            isLocked: true,
            description: 'Navigate between screens.',
          ),
        ],
      ),
      CourseModule(
        id: 'm5',
        title: 'State Management',
        moduleNumber: 5,
        totalLessons: 2,
        completedLessons: 0,
        isLocked: true,
        lessons: [
          Lesson(
            id: 'l5_1',
            title: 'Provider Pattern',
            moduleId: 'm5',
            moduleName: 'State Management',
            lessonNumber: 1,
            duration: const Duration(minutes: 55),
            isCompleted: false,
            isLocked: true,
            description: 'Learn Provider for state management.',
          ),
          Lesson(
            id: 'l5_2',
            title: 'Riverpod Basics',
            moduleId: 'm5',
            moduleName: 'State Management',
            lessonNumber: 2,
            duration: const Duration(minutes: 48),
            isCompleted: false,
            isLocked: true,
            description: 'Introduction to Riverpod.',
          ),
        ],
      ),
      CourseModule(
        id: 'm6',
        title: 'Firebase Integration',
        moduleNumber: 6,
        totalLessons: 2,
        completedLessons: 0,
        isLocked: true,
        lessons: [
          Lesson(
            id: 'l6_1',
            title: 'Firebase Auth',
            moduleId: 'm6',
            moduleName: 'Firebase Integration',
            lessonNumber: 1,
            duration: const Duration(minutes: 42),
            isCompleted: false,
            isLocked: true,
            description: 'Add Firebase Authentication.',
          ),
          Lesson(
            id: 'l6_2',
            title: 'Firestore CRUD',
            moduleId: 'm6',
            moduleName: 'Firebase Integration',
            lessonNumber: 2,
            duration: const Duration(minutes: 50),
            isCompleted: false,
            isLocked: true,
            description: 'Read and write data with Firestore.',
          ),
        ],
      ),
    ];

    return Course(
      id: '1',
      title: 'Flutter App Development',
      subtitle: 'Build real apps with Flutter & Dart',
      description:
          'Master Flutter from scratch. Build beautiful, natively compiled applications for mobile, web, and desktop from a single codebase. This comprehensive course covers everything from Dart basics to Firebase integration.',
      category: CourseCategory.development,
      level: CourseLevel.beginner,
      duration: CourseDuration.oneToThreeMonths,
      rating: 4.8,
      reviewCount: 124,
      totalHours: 24,
      totalModules: 6,
      completedModules: 1,
      status: CourseStatus.inProgress,
      isBookmarked: true,
      learningOutcomes: [
        'Flutter fundamentals & Dart programming',
        'UI/UX design with Flutter widgets',
        'State management with Provider & Riverpod',
        'Firebase authentication & Firestore',
        'Deploy apps to Play Store & App Store',
      ],
      modules: modules,
      reviews: [
        CourseReview(
          id: 'rev1',
          authorName: 'Ayesha Khan',
          rating: 5,
          comment:
              'Amazing course! The instructor explains everything so clearly. I built my first app within 2 weeks.',
          date: DateTime.now().subtract(const Duration(days: 3)),
        ),
        CourseReview(
          id: 'rev2',
          authorName: 'Usman Ali',
          rating: 4,
          comment:
              'Great content and well-structured modules. Would love more advanced topics.',
          date: DateTime.now().subtract(const Duration(days: 7)),
        ),
        CourseReview(
          id: 'rev3',
          authorName: 'Fatima Noor',
          rating: 5,
          comment:
              'Best Flutter course I have taken. The projects are very practical.',
          date: DateTime.now().subtract(const Duration(days: 14)),
        ),
      ],
      ratingBreakdown: const RatingBreakdown(
        fiveStar: 97,
        fourStar: 19,
        threeStar: 6,
        twoStar: 1,
        oneStar: 1,
      ),
    );
  }

  Course _buildMarketingCourse() {
    return Course(
      id: '2',
      title: 'Digital Marketing Mastery',
      subtitle: 'Learn digital marketing strategies',
      description:
          'Complete digital marketing course covering SEO, social media, email marketing, PPC advertising, and analytics.',
      category: CourseCategory.marketing,
      level: CourseLevel.intermediate,
      duration: CourseDuration.oneToThreeMonths,
      rating: 4.5,
      reviewCount: 89,
      totalHours: 18,
      totalModules: 5,
      completedModules: 0,
      status: CourseStatus.notStarted,
      learningOutcomes: [
        'SEO & content marketing strategies',
        'Social media advertising',
        'Email marketing automation',
        'Google Analytics mastery',
      ],
      modules: [
        CourseModule(
          id: 'mk1',
          title: 'SEO Fundamentals',
          moduleNumber: 1,
          totalLessons: 2,
          completedLessons: 0,
          lessons: [
            Lesson(
                id: 'mkl1_1',
                title: 'Keyword Research',
                moduleId: 'mk1',
                moduleName: 'SEO Fundamentals',
                lessonNumber: 1,
                duration: const Duration(minutes: 35),
                description: 'Find the right keywords.'),
            Lesson(
                id: 'mkl1_2',
                title: 'On-Page SEO',
                moduleId: 'mk1',
                moduleName: 'SEO Fundamentals',
                lessonNumber: 2,
                duration: const Duration(minutes: 40),
                isLocked: true,
                description: 'Optimize your pages.'),
          ],
        ),
        CourseModule(
          id: 'mk2',
          title: 'Social Media Marketing',
          moduleNumber: 2,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'mkl2_1',
                title: 'Instagram Growth',
                moduleId: 'mk2',
                moduleName: 'Social Media Marketing',
                lessonNumber: 1,
                duration: const Duration(minutes: 30),
                isLocked: true,
                description: 'Grow on Instagram.'),
            Lesson(
                id: 'mkl2_2',
                title: 'Facebook Ads',
                moduleId: 'mk2',
                moduleName: 'Social Media Marketing',
                lessonNumber: 2,
                duration: const Duration(minutes: 45),
                isLocked: true,
                description: 'Run Facebook campaigns.'),
          ],
        ),
        CourseModule(
          id: 'mk3',
          title: 'Email Marketing',
          moduleNumber: 3,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'mkl3_1',
                title: 'Building Lists',
                moduleId: 'mk3',
                moduleName: 'Email Marketing',
                lessonNumber: 1,
                duration: const Duration(minutes: 28),
                isLocked: true,
                description: 'Build email lists.'),
            Lesson(
                id: 'mkl3_2',
                title: 'Automation Flows',
                moduleId: 'mk3',
                moduleName: 'Email Marketing',
                lessonNumber: 2,
                duration: const Duration(minutes: 38),
                isLocked: true,
                description: 'Automate emails.'),
          ],
        ),
        CourseModule(
          id: 'mk4',
          title: 'PPC Advertising',
          moduleNumber: 4,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'mkl4_1',
                title: 'Google Ads Basics',
                moduleId: 'mk4',
                moduleName: 'PPC Advertising',
                lessonNumber: 1,
                duration: const Duration(minutes: 42),
                isLocked: true,
                description: 'Intro to Google Ads.'),
            Lesson(
                id: 'mkl4_2',
                title: 'Campaign Optimization',
                moduleId: 'mk4',
                moduleName: 'PPC Advertising',
                lessonNumber: 2,
                duration: const Duration(minutes: 36),
                isLocked: true,
                description: 'Optimize campaigns.'),
          ],
        ),
        CourseModule(
          id: 'mk5',
          title: 'Analytics & Reporting',
          moduleNumber: 5,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'mkl5_1',
                title: 'Google Analytics',
                moduleId: 'mk5',
                moduleName: 'Analytics & Reporting',
                lessonNumber: 1,
                duration: const Duration(minutes: 40),
                isLocked: true,
                description: 'Track your data.'),
            Lesson(
                id: 'mkl5_2',
                title: 'ROI Reporting',
                moduleId: 'mk5',
                moduleName: 'Analytics & Reporting',
                lessonNumber: 2,
                duration: const Duration(minutes: 32),
                isLocked: true,
                description: 'Measure ROI.'),
          ],
        ),
      ],
      reviews: [
        CourseReview(
            id: 'rev4',
            authorName: 'Ali Raza',
            rating: 5,
            comment: 'Very practical marketing strategies.',
            date: DateTime.now().subtract(const Duration(days: 5))),
      ],
      ratingBreakdown: const RatingBreakdown(
          fiveStar: 60, fourStar: 20, threeStar: 6, twoStar: 2, oneStar: 1),
    );
  }

  Course _buildWebDevCourse() {
    return Course(
      id: '3',
      title: 'Full-Stack Web Development',
      subtitle: 'Master HTML, CSS, JS & React',
      description:
          'Build modern web applications from scratch. Learn frontend and backend development with React, Node.js, and MongoDB.',
      category: CourseCategory.development,
      level: CourseLevel.intermediate,
      duration: CourseDuration.threePlusMonths,
      rating: 4.6,
      reviewCount: 203,
      totalHours: 40,
      totalModules: 6,
      completedModules: 0,
      status: CourseStatus.notStarted,
      learningOutcomes: [
        'HTML5, CSS3 & JavaScript ES6+',
        'React.js component architecture',
        'Node.js & Express backend',
        'MongoDB database design',
      ],
      modules: [
        CourseModule(
          id: 'wd1',
          title: 'HTML & CSS',
          moduleNumber: 1,
          totalLessons: 2,
          completedLessons: 0,
          lessons: [
            Lesson(
                id: 'wdl1_1',
                title: 'HTML Structure',
                moduleId: 'wd1',
                moduleName: 'HTML & CSS',
                lessonNumber: 1,
                duration: const Duration(minutes: 35),
                description: 'HTML basics.'),
            Lesson(
                id: 'wdl1_2',
                title: 'CSS Flexbox & Grid',
                moduleId: 'wd1',
                moduleName: 'HTML & CSS',
                lessonNumber: 2,
                duration: const Duration(minutes: 45),
                isLocked: true,
                description: 'Modern CSS layouts.'),
          ],
        ),
        CourseModule(
          id: 'wd2',
          title: 'JavaScript Essentials',
          moduleNumber: 2,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'wdl2_1',
                title: 'JS Fundamentals',
                moduleId: 'wd2',
                moduleName: 'JavaScript Essentials',
                lessonNumber: 1,
                duration: const Duration(minutes: 50),
                isLocked: true,
                description: 'Core JS.'),
            Lesson(
                id: 'wdl2_2',
                title: 'Async JavaScript',
                moduleId: 'wd2',
                moduleName: 'JavaScript Essentials',
                lessonNumber: 2,
                duration: const Duration(minutes: 42),
                isLocked: true,
                description: 'Promises & async/await.'),
          ],
        ),
        CourseModule(
          id: 'wd3',
          title: 'React Basics',
          moduleNumber: 3,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'wdl3_1',
                title: 'Components & JSX',
                moduleId: 'wd3',
                moduleName: 'React Basics',
                lessonNumber: 1,
                duration: const Duration(minutes: 40),
                isLocked: true,
                description: 'React components.'),
            Lesson(
                id: 'wdl3_2',
                title: 'Hooks & State',
                moduleId: 'wd3',
                moduleName: 'React Basics',
                lessonNumber: 2,
                duration: const Duration(minutes: 48),
                isLocked: true,
                description: 'React hooks.'),
          ],
        ),
        CourseModule(
          id: 'wd4',
          title: 'Node.js Backend',
          moduleNumber: 4,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'wdl4_1',
                title: 'Express Setup',
                moduleId: 'wd4',
                moduleName: 'Node.js Backend',
                lessonNumber: 1,
                duration: const Duration(minutes: 38),
                isLocked: true,
                description: 'Setup Express.'),
            Lesson(
                id: 'wdl4_2',
                title: 'REST API Design',
                moduleId: 'wd4',
                moduleName: 'Node.js Backend',
                lessonNumber: 2,
                duration: const Duration(minutes: 44),
                isLocked: true,
                description: 'Build REST APIs.'),
          ],
        ),
        CourseModule(
          id: 'wd5',
          title: 'MongoDB',
          moduleNumber: 5,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'wdl5_1',
                title: 'MongoDB Basics',
                moduleId: 'wd5',
                moduleName: 'MongoDB',
                lessonNumber: 1,
                duration: const Duration(minutes: 36),
                isLocked: true,
                description: 'MongoDB intro.'),
            Lesson(
                id: 'wdl5_2',
                title: 'Mongoose ODM',
                moduleId: 'wd5',
                moduleName: 'MongoDB',
                lessonNumber: 2,
                duration: const Duration(minutes: 40),
                isLocked: true,
                description: 'Mongoose models.'),
          ],
        ),
        CourseModule(
          id: 'wd6',
          title: 'Deployment',
          moduleNumber: 6,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'wdl6_1',
                title: 'Deploy to Vercel',
                moduleId: 'wd6',
                moduleName: 'Deployment',
                lessonNumber: 1,
                duration: const Duration(minutes: 25),
                isLocked: true,
                description: 'Deploy frontend.'),
            Lesson(
                id: 'wdl6_2',
                title: 'Deploy to Railway',
                moduleId: 'wd6',
                moduleName: 'Deployment',
                lessonNumber: 2,
                duration: const Duration(minutes: 30),
                isLocked: true,
                description: 'Deploy backend.'),
          ],
        ),
      ],
      reviews: [
        CourseReview(
            id: 'rev5',
            authorName: 'Hassan Tariq',
            rating: 5,
            comment: 'Comprehensive web dev course!',
            date: DateTime.now().subtract(const Duration(days: 2))),
      ],
      ratingBreakdown: const RatingBreakdown(
          fiveStar: 150, fourStar: 35, threeStar: 12, twoStar: 4, oneStar: 2),
    );
  }

  Course _buildUIUXCourse() {
    return Course(
      id: '4',
      title: 'UI/UX Design Fundamentals',
      subtitle: 'Design beautiful user interfaces',
      description:
          'Learn user interface and user experience design principles. Master Figma, wireframing, prototyping, and design systems.',
      category: CourseCategory.design,
      level: CourseLevel.beginner,
      duration: CourseDuration.oneToFourWeeks,
      rating: 4.7,
      reviewCount: 67,
      totalHours: 12,
      totalModules: 4,
      completedModules: 0,
      status: CourseStatus.notStarted,
      learningOutcomes: [
        'UI/UX design principles',
        'Figma from scratch',
        'Wireframing & prototyping',
        'Design systems & components',
      ],
      modules: [
        CourseModule(
          id: 'ux1',
          title: 'Design Principles',
          moduleNumber: 1,
          totalLessons: 2,
          completedLessons: 0,
          lessons: [
            Lesson(
                id: 'uxl1_1',
                title: 'Color Theory',
                moduleId: 'ux1',
                moduleName: 'Design Principles',
                lessonNumber: 1,
                duration: const Duration(minutes: 30),
                description: 'Learn color theory.'),
            Lesson(
                id: 'uxl1_2',
                title: 'Typography',
                moduleId: 'ux1',
                moduleName: 'Design Principles',
                lessonNumber: 2,
                duration: const Duration(minutes: 28),
                isLocked: true,
                description: 'Typography basics.'),
          ],
        ),
        CourseModule(
          id: 'ux2',
          title: 'Figma Basics',
          moduleNumber: 2,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'uxl2_1',
                title: 'Figma Interface',
                moduleId: 'ux2',
                moduleName: 'Figma Basics',
                lessonNumber: 1,
                duration: const Duration(minutes: 35),
                isLocked: true,
                description: 'Figma UI tour.'),
            Lesson(
                id: 'uxl2_2',
                title: 'Components',
                moduleId: 'ux2',
                moduleName: 'Figma Basics',
                lessonNumber: 2,
                duration: const Duration(minutes: 40),
                isLocked: true,
                description: 'Create components.'),
          ],
        ),
        CourseModule(
          id: 'ux3',
          title: 'Wireframing',
          moduleNumber: 3,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'uxl3_1',
                title: 'Low-Fi Wireframes',
                moduleId: 'ux3',
                moduleName: 'Wireframing',
                lessonNumber: 1,
                duration: const Duration(minutes: 32),
                isLocked: true,
                description: 'Sketch wireframes.'),
            Lesson(
                id: 'uxl3_2',
                title: 'Hi-Fi Prototypes',
                moduleId: 'ux3',
                moduleName: 'Wireframing',
                lessonNumber: 2,
                duration: const Duration(minutes: 45),
                isLocked: true,
                description: 'Build prototypes.'),
          ],
        ),
        CourseModule(
          id: 'ux4',
          title: 'Design Systems',
          moduleNumber: 4,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'uxl4_1',
                title: 'Building a System',
                moduleId: 'ux4',
                moduleName: 'Design Systems',
                lessonNumber: 1,
                duration: const Duration(minutes: 38),
                isLocked: true,
                description: 'Create a design system.'),
            Lesson(
                id: 'uxl4_2',
                title: 'Handoff to Dev',
                moduleId: 'ux4',
                moduleName: 'Design Systems',
                lessonNumber: 2,
                duration: const Duration(minutes: 30),
                isLocked: true,
                description: 'Developer handoff.'),
          ],
        ),
      ],
      reviews: [
        CourseReview(
            id: 'rev6',
            authorName: 'Sara Ahmed',
            rating: 5,
            comment: 'Loved the Figma tutorials!',
            date: DateTime.now().subtract(const Duration(days: 10))),
      ],
      ratingBreakdown: const RatingBreakdown(
          fiveStar: 48, fourStar: 14, threeStar: 3, twoStar: 1, oneStar: 1),
    );
  }

  Course _buildVideoEditingCourse() {
    return Course(
      id: '5',
      title: 'Video Editing Pro',
      subtitle: 'Edit videos like a professional',
      description:
          'Master video editing with Adobe Premiere Pro and DaVinci Resolve. Learn color grading, transitions, audio mixing, and motion graphics.',
      category: CourseCategory.design,
      level: CourseLevel.advanced,
      duration: CourseDuration.oneToThreeMonths,
      rating: 4.4,
      reviewCount: 45,
      totalHours: 20,
      totalModules: 4,
      completedModules: 0,
      status: CourseStatus.notStarted,
      learningOutcomes: [
        'Adobe Premiere Pro workflow',
        'Color grading with DaVinci',
        'Audio mixing & sound design',
        'Motion graphics basics',
      ],
      modules: [
        CourseModule(
          id: 've1',
          title: 'Premiere Pro Setup',
          moduleNumber: 1,
          totalLessons: 2,
          completedLessons: 0,
          lessons: [
            Lesson(
                id: 'vel1_1',
                title: 'Interface Tour',
                moduleId: 've1',
                moduleName: 'Premiere Pro Setup',
                lessonNumber: 1,
                duration: const Duration(minutes: 25),
                description: 'Premiere Pro UI.'),
            Lesson(
                id: 'vel1_2',
                title: 'Importing Media',
                moduleId: 've1',
                moduleName: 'Premiere Pro Setup',
                lessonNumber: 2,
                duration: const Duration(minutes: 20),
                isLocked: true,
                description: 'Import & organize.'),
          ],
        ),
        CourseModule(
          id: 've2',
          title: 'Editing Techniques',
          moduleNumber: 2,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'vel2_1',
                title: 'Cut & Trim',
                moduleId: 've2',
                moduleName: 'Editing Techniques',
                lessonNumber: 1,
                duration: const Duration(minutes: 35),
                isLocked: true,
                description: 'Basic cuts.'),
            Lesson(
                id: 'vel2_2',
                title: 'Transitions',
                moduleId: 've2',
                moduleName: 'Editing Techniques',
                lessonNumber: 2,
                duration: const Duration(minutes: 30),
                isLocked: true,
                description: 'Add transitions.'),
          ],
        ),
        CourseModule(
          id: 've3',
          title: 'Color Grading',
          moduleNumber: 3,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'vel3_1',
                title: 'Lumetri Color',
                moduleId: 've3',
                moduleName: 'Color Grading',
                lessonNumber: 1,
                duration: const Duration(minutes: 40),
                isLocked: true,
                description: 'Color correction.'),
            Lesson(
                id: 'vel3_2',
                title: 'DaVinci Resolve',
                moduleId: 've3',
                moduleName: 'Color Grading',
                lessonNumber: 2,
                duration: const Duration(minutes: 45),
                isLocked: true,
                description: 'DaVinci grading.'),
          ],
        ),
        CourseModule(
          id: 've4',
          title: 'Export & Delivery',
          moduleNumber: 4,
          totalLessons: 2,
          completedLessons: 0,
          isLocked: true,
          lessons: [
            Lesson(
                id: 'vel4_1',
                title: 'Export Settings',
                moduleId: 've4',
                moduleName: 'Export & Delivery',
                lessonNumber: 1,
                duration: const Duration(minutes: 22),
                isLocked: true,
                description: 'Best export settings.'),
            Lesson(
                id: 'vel4_2',
                title: 'YouTube Optimization',
                moduleId: 've4',
                moduleName: 'Export & Delivery',
                lessonNumber: 2,
                duration: const Duration(minutes: 28),
                isLocked: true,
                description: 'Optimize for YouTube.'),
          ],
        ),
      ],
      reviews: [
        CourseReview(
            id: 'rev7',
            authorName: 'Bilal Sheikh',
            rating: 4,
            comment: 'Good course for beginners in video editing.',
            date: DateTime.now().subtract(const Duration(days: 8))),
      ],
      ratingBreakdown: const RatingBreakdown(
          fiveStar: 28, fourStar: 12, threeStar: 3, twoStar: 1, oneStar: 1),
    );
  }
}
