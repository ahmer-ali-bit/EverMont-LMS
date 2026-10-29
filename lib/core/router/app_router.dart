import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'app_routes.dart';

// ═══════════════════════════════════════════════════════════
// MODULE 01 IMPORTS (AUTH)
// ═══════════════════════════════════════════════════════════
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/otp_verification_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/reset_password_screen.dart';
import '../../features/auth/screens/role_selection_screen.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/success_screen.dart';

// ═══════════════════════════════════════════════════════════
// MODULE 02 & 03 IMPORTS (STUDENT APP & COURSES)
// ═══════════════════════════════════════════════════════════
import '../../features/certificates/providers/certificates_provider.dart';
import '../../features/certificates/screens/certificate_detail_screen.dart';
import '../../features/certificates/screens/certificates_screen.dart';
import '../../features/courses/providers/courses_provider.dart';
import '../../features/courses/screens/course_completed_screen.dart';
import '../../features/courses/screens/course_detail_screen.dart';
import '../../features/courses/screens/course_list_screen.dart';
import '../../features/courses/screens/course_module_lessons_screen.dart';
import '../../features/courses/screens/course_overview_modules_screen.dart';
import '../../features/courses/screens/course_progress_screen.dart';
import '../../features/courses/screens/course_reviews_screen.dart';
import '../../features/courses/screens/course_search_filter_screen.dart';
import '../../features/courses/screens/lesson_completion_screen.dart';
import '../../features/courses/screens/lesson_screen.dart';
import '../../features/courses/screens/resources_notes_screen.dart';
import '../../features/dashboard/providers/dashboard_provider.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/internship/providers/internship_provider.dart';
import '../../features/internship/screens/internship_screen.dart';
import '../../features/notifications/providers/notifications_provider.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/profile/providers/profile_provider.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/settings/screens/setting_screen.dart';
import '../../features/shared/widgets/bottom_nav_shell.dart';

// ═══════════════════════════════════════════════════════════
// MODULE 04 IMPORTS (ASSIGNMENTS & QUIZZES)
// ═══════════════════════════════════════════════════════════
import '../../features/assignments/providers/assignments_provider.dart';
import '../../features/assignments/screens/assignment_detail_screen.dart';
import '../../features/assignments/screens/assignment_submission_secreen.dart';
import '../../features/assignments/screens/assignments_screen.dart';
import '../../features/assignments/screens/submission_status_screen.dart';
import '../../features/quiz/providers/quiz_provider.dart';
import '../../features/quiz/screens/quiz_completed_screen.dart';
import '../../features/quiz/screens/quiz_list_screen.dart';
import '../../features/quiz/screens/quiz_result_screen.dart';
import '../../features/quiz/screens/quiz_screen.dart';
import '../../features/quiz/screens/review_answers_screen.dart';

// ═══════════════════════════════════════════════════════════
// MODULE 05 IMPORTS (PROJECTS)
// ═══════════════════════════════════════════════════════════
import '../../features/projects/providers/projects_provider.dart';
import '../../features/projects/screens/projects_overview_screen.dart';
import '../../features/projects/screens/project_detail_screen.dart';
import '../../features/projects/screens/project_search_filters_screen.dart';
import '../../features/projects/screens/team_members_screen.dart';
import '../../features/projects/screens/tasks_list_screen.dart';
import '../../features/projects/screens/task_detail_screen.dart';
import '../../features/projects/screens/task_submission_screen.dart';
import '../../features/projects/screens/project_files_screen.dart';
import '../../features/projects/screens/comments_feedback_screen.dart';
import '../../features/projects/screens/project_progress_screen.dart';
import '../../features/projects/screens/project_completed_screen.dart';
import '../../features/projects/screens/project_activity_screen.dart';

// ═══════════════════════════════════════════════════════════
// MODULE 06 IMPORTS (INTERNSHIP)
// ═══════════════════════════════════════════════════════════
import '../../features/internship/screens/internship_details_screen.dart';
import '../../features/internship/screens/batch_information_screen.dart';
import '../../features/internship/screens/internship_tasks_screen.dart';
import '../../features/internship/screens/internship_task_detail_screen.dart';
import '../../features/internship/screens/internship_task_submission_screen.dart';
import '../../features/internship/screens/internship_projects_screen.dart';
import '../../features/internship/screens/performance_screen.dart';
import '../../features/internship/screens/mentor_feedback_screen.dart';
import '../../features/internship/screens/internship_completion_screen.dart';
import '../../features/internship/screens/my_internship_screen.dart';
import '../../features/internship/screens/internship_calender_screen.dart';
import '../../features/internship/screens/internship_certificate_screen.dart';

// ═══════════════════════════════════════════════════════════
// MODULE 07 — PROFILE & SETTINGS (FULL SCREEN ROUTES)
// ═══════════════════════════════════════════════════════════
import '../../features/profile/screens/edit_profile_screen.dart';
import '../../features/profile/screens/learning_preferences_screen.dart';
import '../../features/profile/screens/achievements_screen.dart';
import '../../features/profile/screens/security_privacy_screen.dart';
import '../../features/profile/screens/help_support_screen.dart';
import '../../features/profile/screens/profile_stats_screen.dart';
import '../../features/profile/screens/logout_screen.dart';

// ═══════════════════════════════════════════════════════════
// MODULE 08 — ATTENDANCE (FULL SCREEN ROUTES)
// ═══════════════════════════════════════════════════════════
import '../../features/attendance/providers/attendance_provider.dart';
import '../../features/attendance/screens/attendance_dashboard_scren.dart';
import '../../features/attendance/screens/overall_attendance_screen.dart';
import '../../features/attendance/screens/monthly_calender_screen.dart';
import '../../features/attendance/screens/daily_attendance_screen.dart';
import '../../features/attendance/screens/attendance_history_screen.dart';
import '../../features/attendance/screens/course_wise_attendance_screen.dart';
import '../../features/attendance/screens/internship_attendance_screen.dart';
import '../../features/attendance/screens/leave_request_screen.dart';
import '../../features/attendance/screens/leave_request_details_screen.dart';
import '../../features/attendance/screens/attendance_notifications_screen.dart';
import '../../features/attendance/screens/low_attendance_warning_screen.dart';
import '../../features/attendance/screens/attendance_summary_report_screen.dart';

final _attendanceProvider = AttendanceProvider();


// Navigator key for full screen overlay routes
final _rootNavigatorKey = GlobalKey<NavigatorState>();

// Shared Providers for App
final _dashboardProvider = DashboardProvider();
final _coursesProvider = CoursesProvider();
final _projectsProvider = ProjectsProvider();
final _internshipProvider = InternshipProvider();
final _profileProvider = ProfileProvider();
final _certificatesProvider = CertificatesProvider();
final _assignmentsProvider = AssignmentsProvider();
final _quizProvider = QuizProvider();
final _notificationsProvider = NotificationsProvider();

// Wrapper for Auth Screens to inject provider LOCALLY
Widget _authWrapper(Widget child) {
  return ChangeNotifierProvider(
    create: (_) => AuthProvider(),
    child: child,
  );
}

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoutes.splash,
  // initialLocation: '/home',
  routes: [
    // ═══════════════════════════════════════════════════════════
    // MODULE 01 — AUTH ROUTES
    // ═══════════════════════════════════════════════════════════
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: AppRoutes.roleSelection,
      builder: (context, state) => _authWrapper(const RoleSelectionScreen()),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => _authWrapper(const LoginScreen()),
    ),
    GoRoute(
      path: AppRoutes.register,
      builder: (context, state) => _authWrapper(const RegisterScreen()),
    ),
    GoRoute(
      path: AppRoutes.otpVerification,
      builder: (context, state) => _authWrapper(const OtpVerificationScreen()),
    ),
    GoRoute(
      path: AppRoutes.forgotPassword,
      builder: (context, state) => _authWrapper(const ForgotPasswordScreen()),
    ),
    GoRoute(
      path: AppRoutes.resetPassword,
      builder: (context, state) => _authWrapper(const ResetPasswordScreen()),
    ),
    GoRoute(
      path: AppRoutes.passwordSuccess,
      builder: (context, state) => const SuccessScreen(
        title: 'Password Updated',
        subtitle: 'Your password has been successfully changed.',
        buttonText: 'Back to Login',
        routeName: AppRoutes.login,
      ),
    ),
    GoRoute(
      path: AppRoutes.accountVerified,
      builder: (context, state) => const SuccessScreen(
        title: "You're All Set!",
        subtitle: 'Your Evermont LMS account has been successfully verified.',
        buttonText: 'Continue to Dashboard',
        routeName: '/home',
      ),
    ),

    // Redirect aliases
    GoRoute(path: '/dashboard', redirect: (context, state) => '/home'),
    GoRoute(path: '/student-dashboard', redirect: (context, state) => '/home'),
    GoRoute(path: '/main', redirect: (context, state) => '/home'),

    // ═══════════════════════════════════════════════════════════
    // MODULE 02 — STUDENT APP (BOTTOM NAV SHELL)
    // ═══════════════════════════════════════════════════════════
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: _dashboardProvider),
            ChangeNotifierProvider.value(value: _coursesProvider),
            ChangeNotifierProvider.value(value: _projectsProvider),
            ChangeNotifierProvider.value(value: _internshipProvider),
            ChangeNotifierProvider.value(value: _profileProvider),
            ChangeNotifierProvider.value(value: _certificatesProvider),
            ChangeNotifierProvider.value(value: _assignmentsProvider),
          ],
          child: BottomNavShell(navigationShell: navigationShell),
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              pageBuilder: (ctx, state) => const NoTransitionPage(
                child: DashboardScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/courses',
              pageBuilder: (ctx, state) => const NoTransitionPage(
                child: CoursesListScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/projects',
              pageBuilder: (ctx, state) => const NoTransitionPage(
                child: ProjectsOverviewScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/internship',
              pageBuilder: (ctx, state) => const NoTransitionPage(
                child: InternshipScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              pageBuilder: (ctx, state) => const NoTransitionPage(
                child: ProfileScreen(),
              ),
            ),
          ],
        ),
      ],
    ),

    // ═══════════════════════════════════════════════════════════
    // MODULE 03 — COURSES & LEARNING (FULL SCREEN ROUTES)
    // ═══════════════════════════════════════════════════════════
    GoRoute(
      path: AppRoutes.courseSearch,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _coursesProvider,
        child: const CourseSearchFilterScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseResources,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _coursesProvider,
        child: ResourcesNotesScreen(
          courseId: state.uri.queryParameters['courseId'] ?? '1',
          moduleId: state.uri.queryParameters['moduleId'] ?? 'm1',
          lessonId: state.uri.queryParameters['lessonId'] ?? 'l1_1',
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseLessonCompleted,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _coursesProvider,
        child: LessonCompletionScreen(
          courseId: state.pathParameters['courseId']!,
          moduleId: state.pathParameters['moduleId']!,
          lessonId: state.pathParameters['lessonId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseLesson,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _coursesProvider,
        child: LessonScreen(
          courseId: state.pathParameters['courseId']!,
          moduleId: state.pathParameters['moduleId']!,
          lessonId: state.pathParameters['lessonId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseModuleLessons,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: _coursesProvider),
        ],
        child: CourseModuleLessonsScreen(
          courseId: state.pathParameters['courseId']!,
          moduleId: state.pathParameters['moduleId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseOverview,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _coursesProvider,
        child: CourseOverviewModulesScreen(
          courseId: state.pathParameters['courseId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseProgress,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _coursesProvider,
        child: CourseProgressScreen(
          courseId: state.pathParameters['courseId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseReviews,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _coursesProvider,
        child: CourseReviewsScreen(
          courseId: state.pathParameters['courseId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseCompleted,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _coursesProvider,
        child: CourseCompletedScreen(
          courseId: state.pathParameters['courseId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.courseDetail,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: _coursesProvider),
          ChangeNotifierProvider.value(value: _assignmentsProvider),
        ],
        child: CourseDetailScreen(
          courseId: state.pathParameters['courseId']!,
        ),
      ),
    ),

    // ═══════════════════════════════════════════════════════════
    // MODULE 04 — ASSIGNMENTS & QUIZZES (FULL SCREEN ROUTES)
    // ═══════════════════════════════════════════════════════════

    GoRoute(
      path: AppRoutes.submissionStatus,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _assignmentsProvider,
        child: const SubmissionStatusScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.assignments,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _assignmentsProvider,
        child: const AssignmentsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.assignmentDetail,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _assignmentsProvider,
        child: AssignmentDetailScreen(
          assignmentId: state.pathParameters['assignmentId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.assignmentSubmit,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _assignmentsProvider,
        child: AssignmentSubmissionScreen(
          assignmentId: state.pathParameters['assignmentId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.quizzes,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _quizProvider,
        child: const QuizListScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.quizCompleted,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _quizProvider,
        child: QuizCompletedScreen(
          quizId: state.pathParameters['quizId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.quizResult,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _quizProvider,
        child: QuizResultScreen(
          quizId: state.pathParameters['quizId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.quizReview,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _quizProvider,
        child: ReviewAnswersScreen(
          quizId: state.pathParameters['quizId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.quiz,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _quizProvider,
        child: QuizScreen(
          quizId: state.pathParameters['quizId']!,
        ),
      ),
    ),

    // ═══════════════════════════════════════════════════════════
    // MODULE 05 — PROJECTS (FULL SCREEN ROUTES)
    // ═══════════════════════════════════════════════════════════
    
    // MUST BE BEFORE parameterized routes to avoid conflict
    GoRoute(
      path: AppRoutes.projectSearch,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: const ProjectSearchFiltersScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectTaskSubmit,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: TaskSubmissionScreen(
          projectId: state.pathParameters['projectId']!,
          taskId: state.pathParameters['taskId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectTaskDetail,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: TaskDetailScreen(
          projectId: state.pathParameters['projectId']!,
          taskId: state.pathParameters['taskId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectTasks,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: TasksListScreen(projectId: state.pathParameters['projectId']!),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectTeam,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: TeamMembersScreen(projectId: state.pathParameters['projectId']!),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectFiles,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: ProjectFilesScreen(projectId: state.pathParameters['projectId']!),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectComments,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: CommentsFeedbackScreen(projectId: state.pathParameters['projectId']!),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectProgress,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: ProjectProgressScreen(projectId: state.pathParameters['projectId']!),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectCompleted,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: ProjectCompletedScreen(projectId: state.pathParameters['projectId']!),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectActivity,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: ProjectActivityScreen(projectId: state.pathParameters['projectId']!),
      ),
    ),
    
    // Project Detail (MUST be at the bottom of the project routes)
    GoRoute(
      path: AppRoutes.projectDetail,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _projectsProvider,
        child: ProjectDetailScreen(
          projectId: state.pathParameters['projectId']!,
        ),
      ),
    ),

        // ═══════════════════════════════════════════════════════════
    // MODULE 06 — INTERNSHIP (FULL SCREEN ROUTES)
    // ═══════════════════════════════════════════════════════════
    GoRoute(
      path: AppRoutes.internshipDetails,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const InternshipDetailsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipBatch,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const BatchInformationScreen(),
      ),
    ),
    // Most specific task routes FIRST
    GoRoute(
      path: AppRoutes.internshipTaskSubmit,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: InternshipTaskSubmissionScreen(
          taskId: state.pathParameters['taskId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipTaskDetail,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: InternshipTaskDetailScreen(
          taskId: state.pathParameters['taskId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipTasks,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const InternshipTasksScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipProjects,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const InternshipProjectsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipPerformance,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const PerformanceScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipMentor,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const MentorFeedbackScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipCompletion,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const InternshipCompletionScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipMy,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const MyInternshipScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipCalendar,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const InternshipCalendarScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.internshipCertificate,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _internshipProvider,
        child: const InternshipCertificateScreen(),
      ),
    ),

    // ═══════════════════════════════════════════════════════════
    // MODULE 07 — PROFILE & SETTINGS (FULL SCREEN ROUTES)
    // ═══════════════════════════════════════════════════════════
    GoRoute(
      path: AppRoutes.profileEdit,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _profileProvider,
        child: const EditProfileScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.profilePreferences,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _profileProvider,
        child: const LearningPreferencesScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.profileAchievements,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _profileProvider,
        child: const AchievementsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.profileSecurity,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _profileProvider,
        child: const SecurityPrivacyScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.profileHelp,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => const HelpSupportScreen(),
    ),
    GoRoute(
      path: AppRoutes.profileStats,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _profileProvider,
        child: const ProfileStatsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.logout,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _profileProvider,
        child: const LogoutScreen(),
      ),
    ),

        // ═══════════════════════════════════════════════════════════
    // MODULE 08 — ATTENDANCE (FULL SCREEN ROUTES)
    // ═══════════════════════════════════════════════════════════
    GoRoute(
      path: AppRoutes.attendanceLeaveRequests,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const LeaveRequestDetailsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceLeave,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const LeaveRequestScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceOverall,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const OverallAttendanceScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceCalendar,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const MonthlyCalendarScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceDaily,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const DailyAttendanceScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceHistory,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const AttendanceHistoryScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceCourses,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const CourseWiseAttendanceScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceInternship,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const InternshipAttendanceScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceNotifications,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const AttendanceNotificationsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceWarning,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const LowAttendanceWarningScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendanceReport,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const AttendanceSummaryReportScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.attendance,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _attendanceProvider,
        child: const AttendanceDashboardScreen(),
      ),
    ),

    // ═══════════════════════════════════════════════════════════
    // OTHER MODULE ROUTES (Certificates, Notifications, etc.)
    // ═══════════════════════════════════════════════════════════
    GoRoute(
      path: AppRoutes.certificates,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _certificatesProvider,
        child: const CertificatesScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.certificateDetail,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _certificatesProvider,
        child: CertificateDetailScreen(
          certificateId: state.pathParameters['certId']!,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.notifications,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _notificationsProvider,
        child: const NotificationsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.settings,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (ctx, state) => ChangeNotifierProvider.value(
        value: _profileProvider,
        child: const SettingsScreen(),
      ),
    ),

    // Legacy route redirect
    GoRoute(
      path: '/courses/:courseId/lesson/:moduleId',
      parentNavigatorKey: _rootNavigatorKey,
      redirect: (context, state) {
        final courseId = state.pathParameters['courseId']!;
        final moduleId = state.pathParameters['moduleId']!;
        return '/courses/$courseId/modules/$moduleId';
      },
    ),
  ],
);