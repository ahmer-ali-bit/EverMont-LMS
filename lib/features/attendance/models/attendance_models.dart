enum AttendanceStatus { present, absent, late, leave }

extension AttendanceStatusExt on AttendanceStatus {
  String get label {
    switch (this) {
      case AttendanceStatus.present: return 'Present';
      case AttendanceStatus.absent: return 'Absent';
      case AttendanceStatus.late: return 'Late';
      case AttendanceStatus.leave: return 'Leave';
    }
  }
}

enum LeaveStatus { pending, approved, rejected }
enum LeaveType { sickLeave, personalLeave, casualLeave, other }

extension LeaveTypeExt on LeaveType {
  String get label {
    switch (this) {
      case LeaveType.sickLeave: return 'Sick Leave';
      case LeaveType.personalLeave: return 'Personal Leave';
      case LeaveType.casualLeave: return 'Casual Leave';
      case LeaveType.other: return 'Other';
    }
  }
}

class ClassAttendance {
  final String id;
  final String courseName;
  final String timeSlot;
  final AttendanceStatus status;
  final DateTime date;

  ClassAttendance({
    required this.id,
    required this.courseName,
    required this.timeSlot,
    required this.status,
    required this.date,
  });
}

class AttendanceRecord {
  final String id;
  final DateTime date;
  final String courseName;
  final AttendanceStatus status;

  AttendanceRecord({
    required this.id,
    required this.date,
    required this.courseName,
    required this.status,
  });
}

class CourseAttendance {
  final String courseId;
  final String courseName;
  final String iconType;
  final int presentDays;
  final int totalDays;
  final double percentage;

  CourseAttendance({
    required this.courseId,
    required this.courseName,
    required this.iconType,
    required this.presentDays,
    required this.totalDays,
    required this.percentage,
  });
}

class WeeklyBarData {
  final String weekLabel;
  final double percentage;
  WeeklyBarData({required this.weekLabel, required this.percentage});
}

class LeaveRequest {
  final String id;
  final LeaveType type;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final LeaveStatus status;

  LeaveRequest({
    required this.id,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.reason,
    required this.status,
  });
}

class InternshipWeekAttendance {
  final String weekLabel;
  final double percentage;
  final int presentDays;
  final int totalDays;

  InternshipWeekAttendance({
    required this.weekLabel,
    required this.percentage,
    required this.presentDays,
    required this.totalDays,
  });
}

enum AttendanceNotifType { attendance, leave, system }

class AttendanceNotification {
  final String id;
  final String title;
  final String subtitle;
  final String timeAgo;
  final AttendanceNotifType type;
  final bool isRead;

  AttendanceNotification({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.type,
    this.isRead = false,
  });
}

class CalendarDayData {
  final DateTime date;
  final AttendanceStatus? status;
  final bool hasClass;

  CalendarDayData({
    required this.date,
    this.status,
    this.hasClass = false,
  });
}

class AttendanceSummary {
  final int totalDays;
  final int presentDays;
  final int absentDays;
  final int lateDays;
  final int leaveDays;
  final double overallPercentage;
  final bool isLowAttendance;
  final List<ClassAttendance> todayClasses;
  final List<AttendanceRecord> history;
  final List<CourseAttendance> courseWise;
  final List<WeeklyBarData> weeklyTrend;
  final List<InternshipWeekAttendance> internshipWeekly;
  final List<LeaveRequest> leaveRequests;
  final List<AttendanceNotification> notifications;
  final List<CalendarDayData> calendarData;
  final DateTime reportStartDate;
  final DateTime reportEndDate;
  final String internshipName;
  final int internshipPresentDays;
  final int internshipTotalDays;
  final double internshipPercentage;

  AttendanceSummary({
    required this.totalDays,
    required this.presentDays,
    required this.absentDays,
    required this.lateDays,
    required this.leaveDays,
    required this.overallPercentage,
    required this.isLowAttendance,
    required this.todayClasses,
    required this.history,
    required this.courseWise,
    required this.weeklyTrend,
    required this.internshipWeekly,
    required this.leaveRequests,
    required this.notifications,
    required this.calendarData,
    required this.reportStartDate,
    required this.reportEndDate,
    required this.internshipName,
    required this.internshipPresentDays,
    required this.internshipTotalDays,
    required this.internshipPercentage,
  });
}