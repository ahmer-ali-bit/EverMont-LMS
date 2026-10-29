class AppRoutes {
  // ── Module 01: Auth ──
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const roleSelection = '/role-selection';
  static const login = '/login';
  static const register = '/register';
  static const otpVerification = '/otp-verification';
  static const forgotPassword = '/forgot-password';
  static const resetPassword = '/reset-password';
  static const passwordSuccess = '/password-success';
  static const accountVerified = '/account-verified';
  static const settings = '/settings';

  // ── Module 02: Bottom Nav Tabs ──
  static const home = '/home';
  static const courses = '/courses';
  static const projects = '/projects';
  static const internship = '/internship';
  static const profile = '/profile';

  // ── Module 03: Courses & Learning ──
  static const courseSearch = '/courses/search';
  static const courseDetail = '/courses/:courseId';
  static const courseOverview = '/courses/:courseId/overview';
  static const courseModuleLessons = '/courses/:courseId/modules/:moduleId';
  static const courseLesson =
      '/courses/:courseId/modules/:moduleId/lessons/:lessonId';
  static const courseLessonCompleted =
      '/courses/:courseId/modules/:moduleId/lessons/:lessonId/completed';
  static const courseProgress = '/courses/:courseId/progress';
  static const courseReviews = '/courses/:courseId/reviews';
  static const courseCompleted = '/courses/:courseId/completed';
  static const courseResources = '/courses/resources';

  // ── Module 02: Other Full-Screen ──
  static const assignments = '/assignments';
  static const assignmentSubmit = '/assignments/:assignmentId/submit';
  static const quiz = '/quiz/:quizId';
  static const quizResult = '/quiz/:quizId/result';
  static const projectDetail = '/projects/:projectId';
  static const certificates = '/certificates';
  static const certificateDetail = '/certificates/:certId';
  static const notifications = '/notifications';

  // ── Module 04: Assignments & Quizzes ──
  static const assignmentDetail = '/assignments/:assignmentId';
  static const submissionStatus = '/assignments/submissions';
  static const quizzes = '/quizzes';
  static const quizCompleted = '/quiz/:quizId/completed';
  static const quizReview = '/quiz/:quizId/review';

  // ── Module 05: Projects ──
  static const projectSearch = '/projects/search';
  static const projectTeam = '/projects/:projectId/team';
  static const projectTasks = '/projects/:projectId/tasks';
  static const projectTaskDetail = '/projects/:projectId/tasks/:taskId';
  static const projectTaskSubmit = '/projects/:projectId/tasks/:taskId/submit';
  static const projectFiles = '/projects/:projectId/files';
  static const projectComments = '/projects/:projectId/comments';
  static const projectProgress = '/projects/:projectId/progress';
  static const projectCompleted = '/projects/:projectId/completed';
  static const projectActivity = '/projects/:projectId/activity';

  // ── Module 06: Internship ──
  static const internshipDetails = '/internship/details';
  static const internshipBatch = '/internship/batch';
  static const internshipTasks = '/internship/tasks';
  static const internshipTaskDetail = '/internship/tasks/:taskId';
  static const internshipTaskSubmit = '/internship/tasks/:taskId/submit';
  static const internshipProjects = '/internship/projects';
  static const internshipPerformance = '/internship/performance';
  static const internshipMentor = '/internship/mentor';
  static const internshipCompletion = '/internship/completion';
  static const internshipMy = '/internship/my';
  static const internshipCalendar = '/internship/calendar';
  static const internshipCertificate = '/internship/certificate';

  // ── Module 07: Profile & Settings ──
  static const profileEdit = '/profile/edit';
  static const profilePreferences = '/profile/preferences';
  static const profileAchievements = '/profile/achievements';
  static const profileSecurity = '/profile/security';
  static const profileHelp = '/profile/help';
  static const profileStats = '/profile/stats';
  static const logout = '/logout';

  // ── Module 08: Attendance ──
  static const attendance = '/attendance';
  static const attendanceOverall = '/attendance/overall';
  static const attendanceCalendar = '/attendance/calendar';
  static const attendanceDaily = '/attendance/daily';
  static const attendanceHistory = '/attendance/history';
  static const attendanceCourses = '/attendance/courses';
  static const attendanceInternship = '/attendance/internship';
  static const attendanceLeave = '/attendance/leave';
  static const attendanceLeaveRequests = '/attendance/leave/requests';
  static const attendanceNotifications = '/attendance/notifications';
  static const attendanceWarning = '/attendance/warning';
  static const attendanceReport = '/attendance/report';
}