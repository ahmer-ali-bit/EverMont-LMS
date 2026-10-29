import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../models/attendance_models.dart';

class AttendanceProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AttendanceSummary? _summary;
  AttendanceSummary? get summary => _summary;

  int _historyTabIndex = 0;
  int get historyTabIndex => _historyTabIndex;

  int _leaveTabIndex = 0;
  int get leaveTabIndex => _leaveTabIndex;

  int _notifTabIndex = 0;
  int get notifTabIndex => _notifTabIndex;

  DateTime _calendarMonth = DateTime(2026, 8);
  DateTime get calendarMonth => _calendarMonth;

  DateTime? _selectedDay;
  DateTime? get selectedDay => _selectedDay;

  LeaveType? _selectedLeaveType;
  LeaveType? get selectedLeaveType => _selectedLeaveType;

  DateTime? _leaveStartDate;
  DateTime? get leaveStartDate => _leaveStartDate;

  DateTime? _leaveEndDate;
  DateTime? get leaveEndDate => _leaveEndDate;

  final TextEditingController leaveReasonController = TextEditingController();

  bool _isMarkingAttendance = false;
  bool get isMarkingAttendance => _isMarkingAttendance;

  void setHistoryTab(int i) { _historyTabIndex = i; notifyListeners(); }
  void setLeaveTab(int i) { _leaveTabIndex = i; notifyListeners(); }
  void setNotifTab(int i) { _notifTabIndex = i; notifyListeners(); }
  void selectDay(DateTime d) { _selectedDay = d; notifyListeners(); }
  void setLeaveType(LeaveType? t) { _selectedLeaveType = t; notifyListeners(); }

  void previousMonth() {
    _calendarMonth = DateTime(_calendarMonth.year, _calendarMonth.month - 1);
    notifyListeners();
  }

  void nextMonth() {
    _calendarMonth = DateTime(_calendarMonth.year, _calendarMonth.month + 1);
    notifyListeners();
  }

  Future<void> pickLeaveStartDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _leaveStartDate ?? DateTime.now(),
      firstDate: DateTime(2026, 1),
      lastDate: DateTime(2027, 12),
      builder: (ctx, child) => Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      _leaveStartDate = picked;
      if (_leaveEndDate != null && _leaveEndDate!.isBefore(picked)) {
        _leaveEndDate = picked;
      }
      notifyListeners();
    }
  }

  Future<void> pickLeaveEndDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _leaveEndDate ?? (_leaveStartDate ?? DateTime.now()),
      firstDate: _leaveStartDate ?? DateTime(2026, 1),
      lastDate: DateTime(2027, 12),
      builder: (ctx, child) => Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) { _leaveEndDate = picked; notifyListeners(); }
  }

  List<AttendanceRecord> get filteredHistory {
    final all = _summary?.history ?? [];
    switch (_historyTabIndex) {
      case 1: return all.where((r) => r.status == AttendanceStatus.present).toList();
      case 2: return all.where((r) => r.status == AttendanceStatus.absent).toList();
      case 3: return all.where((r) => r.status == AttendanceStatus.late).toList();
      default: return all;
    }
  }

  List<LeaveRequest> get filteredLeaveRequests {
    final all = _summary?.leaveRequests ?? [];
    switch (_leaveTabIndex) {
      case 1: return all.where((r) => r.status == LeaveStatus.approved).toList();
      case 2: return all.where((r) => r.status == LeaveStatus.rejected).toList();
      default: return all.where((r) => r.status == LeaveStatus.pending).toList();
    }
  }

  List<AttendanceNotification> get filteredNotifications {
    final all = _summary?.notifications ?? [];
    switch (_notifTabIndex) {
      case 1: return all.where((n) => n.type == AttendanceNotifType.attendance).toList();
      case 2: return all.where((n) => n.type == AttendanceNotifType.leave).toList();
      case 3: return all.where((n) => n.type == AttendanceNotifType.system).toList();
      default: return all;
    }
  }

  AttendanceStatus? statusForDay(DateTime day) {
    return _summary?.calendarData
        .where((d) => d.date.year == day.year && d.date.month == day.month && d.date.day == day.day)
        .firstOrNull?.status;
  }

  Future<void> markAttendance() async {
    // TODO(API): POST /api/attendance/mark
    _isMarkingAttendance = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isMarkingAttendance = false;
    notifyListeners();
  }

  Future<void> submitLeaveRequest() async {
    // TODO(API): POST /api/attendance/leave-request
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _selectedLeaveType = null;
    _leaveStartDate = null;
    _leaveEndDate = null;
    leaveReasonController.clear();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadAttendance() async {
    _isLoading = true;
    notifyListeners();

    // TODO(API): GET /api/attendance/summary
    await Future.delayed(const Duration(milliseconds: 800));

    _summary = AttendanceSummary(
      totalDays: 50,
      presentDays: 46,
      absentDays: 3,
      lateDays: 1,
      leaveDays: 0,
      overallPercentage: 0.92,
      isLowAttendance: false,
      reportStartDate: DateTime(2026, 8, 1),
      reportEndDate: DateTime(2026, 8, 31),
      todayClasses: [
        ClassAttendance(id: 'c1', courseName: 'Flutter App Development', timeSlot: '9:00 AM - 11:00 AM', status: AttendanceStatus.present, date: DateTime(2026, 8, 15)),
        ClassAttendance(id: 'c2', courseName: 'Web Development', timeSlot: '11:30 AM - 1:30 PM', status: AttendanceStatus.present, date: DateTime(2026, 8, 15)),
        ClassAttendance(id: 'c3', courseName: 'Digital Marketing', timeSlot: '2:00 PM - 6:00 PM', status: AttendanceStatus.absent, date: DateTime(2026, 8, 15)),
        ClassAttendance(id: 'c4', courseName: 'UI/UX Design', timeSlot: '4:30 PM - 6:00 PM', status: AttendanceStatus.present, date: DateTime(2026, 8, 15)),
      ],
      history: [
        AttendanceRecord(id: 'h1', date: DateTime(2026, 8, 15), courseName: 'Flutter App Development', status: AttendanceStatus.present),
        AttendanceRecord(id: 'h2', date: DateTime(2026, 8, 14), courseName: 'Web Development', status: AttendanceStatus.present),
        AttendanceRecord(id: 'h3', date: DateTime(2026, 8, 13), courseName: 'Digital Marketing', status: AttendanceStatus.absent),
        AttendanceRecord(id: 'h4', date: DateTime(2026, 8, 12), courseName: 'UI/UX Design', status: AttendanceStatus.present),
      ],
      courseWise: [
        CourseAttendance(courseId: '1', courseName: 'Flutter App Development', iconType: 'flutter', presentDays: 19, totalDays: 20, percentage: 0.95),
        CourseAttendance(courseId: '2', courseName: 'Web Development', iconType: 'web', presentDays: 18, totalDays: 20, percentage: 0.90),
        CourseAttendance(courseId: '3', courseName: 'Digital Marketing', iconType: 'marketing', presentDays: 17, totalDays: 20, percentage: 0.85),
        CourseAttendance(courseId: '4', courseName: 'UI/UX Design', iconType: 'uiux', presentDays: 20, totalDays: 20, percentage: 1.00),
        CourseAttendance(courseId: '5', courseName: 'Video Editing', iconType: 'video', presentDays: 15, totalDays: 17, percentage: 0.88),
      ],
      weeklyTrend: [
        WeeklyBarData(weekLabel: 'Week 1', percentage: 100),
        WeeklyBarData(weekLabel: 'Week 2', percentage: 88),
        WeeklyBarData(weekLabel: 'Week 3', percentage: 92),
        WeeklyBarData(weekLabel: 'Week 4', percentage: 80),
        WeeklyBarData(weekLabel: 'Week 5', percentage: 100),
      ],
      internshipName: 'E-Commerce App',
      internshipPresentDays: 22,
      internshipTotalDays: 25,
      internshipPercentage: 0.88,
      internshipWeekly: [
        InternshipWeekAttendance(weekLabel: 'Week 1', percentage: 100, presentDays: 5, totalDays: 5),
        InternshipWeekAttendance(weekLabel: 'Week 2', percentage: 88, presentDays: 4, totalDays: 5),
        InternshipWeekAttendance(weekLabel: 'Week 3', percentage: 92, presentDays: 5, totalDays: 5),
        InternshipWeekAttendance(weekLabel: 'Week 4', percentage: 80, presentDays: 4, totalDays: 5),
        InternshipWeekAttendance(weekLabel: 'Week 5', percentage: 100, presentDays: 5, totalDays: 5),
      ],
      leaveRequests: [
        LeaveRequest(id: 'l1', type: LeaveType.sickLeave, startDate: DateTime(2026, 8, 19), endDate: DateTime(2026, 8, 19), reason: 'Fever', status: LeaveStatus.pending),
        LeaveRequest(id: 'l2', type: LeaveType.personalLeave, startDate: DateTime(2026, 8, 25), endDate: DateTime(2026, 8, 26), reason: 'Family Event', status: LeaveStatus.pending),
        LeaveRequest(id: 'l3', type: LeaveType.casualLeave, startDate: DateTime(2026, 8, 28), endDate: DateTime(2026, 8, 28), reason: 'Medical Checkup', status: LeaveStatus.pending),
      ],
      notifications: [
        AttendanceNotification(id: 'n1', title: 'You were marked present', subtitle: 'Flutter App Development', timeAgo: 'Today', type: AttendanceNotifType.attendance),
        AttendanceNotification(id: 'n2', title: 'Low attendance alert', subtitle: 'Your attendance is below 75%', timeAgo: 'Today', type: AttendanceNotifType.attendance),
        AttendanceNotification(id: 'n3', title: 'Leave request approved', subtitle: 'Your leave request has been approved', timeAgo: '1 day', type: AttendanceNotifType.leave),
      ],
      calendarData: [
        CalendarDayData(date: DateTime(2026, 8, 15), status: AttendanceStatus.present, hasClass: true),
        CalendarDayData(date: DateTime(2026, 8, 18), status: AttendanceStatus.present, hasClass: true),
        CalendarDayData(date: DateTime(2026, 8, 19), status: AttendanceStatus.leave, hasClass: true),
        CalendarDayData(date: DateTime(2026, 8, 21), status: AttendanceStatus.absent, hasClass: true),
      ],
    );
    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    leaveReasonController.dispose();
    super.dispose();
  }
}