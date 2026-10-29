import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class Assignment {
  final String id;
  final String title;
  final String courseName;
  final String courseIcon;
  final DateTime dueDate;
  final int totalMarks;
  final AssignmentStatus status;
  final String description;
  final List<String> requirements;
  final String? attachmentName;
  final double? attachmentSizeMb;
  final String? submittedFileUrl;
  final int? obtainedMarks;
  final String? additionalNotes;
  final DateTime? submittedAt;

  Assignment({
    required this.id,
    required this.title,
    required this.courseName,
    this.courseIcon = '📘',
    required this.dueDate,
    this.totalMarks = 100,
    required this.status,
    this.description = '',
    this.requirements = const [],
    this.attachmentName,
    this.attachmentSizeMb,
    this.submittedFileUrl,
    this.obtainedMarks,
    this.additionalNotes,
    this.submittedAt,
  });

  Assignment copyWith({
    String? id,
    String? title,
    String? courseName,
    String? courseIcon,
    DateTime? dueDate,
    int? totalMarks,
    AssignmentStatus? status,
    String? description,
    List<String>? requirements,
    String? attachmentName,
    double? attachmentSizeMb,
    String? submittedFileUrl,
    int? obtainedMarks,
    String? additionalNotes,
    DateTime? submittedAt,
  }) {
    return Assignment(
      id: id ?? this.id,
      title: title ?? this.title,
      courseName: courseName ?? this.courseName,
      courseIcon: courseIcon ?? this.courseIcon,
      dueDate: dueDate ?? this.dueDate,
      totalMarks: totalMarks ?? this.totalMarks,
      status: status ?? this.status,
      description: description ?? this.description,
      requirements: requirements ?? this.requirements,
      attachmentName: attachmentName ?? this.attachmentName,
      attachmentSizeMb: attachmentSizeMb ?? this.attachmentSizeMb,
      submittedFileUrl: submittedFileUrl ?? this.submittedFileUrl,
      obtainedMarks: obtainedMarks ?? this.obtainedMarks,
      additionalNotes: additionalNotes ?? this.additionalNotes,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}

enum AssignmentStatus { pending, submitted, graded, overdue }

extension AssignmentStatusExt on AssignmentStatus {
  String get label {
    switch (this) {
      case AssignmentStatus.pending:
        return 'Pending';
      case AssignmentStatus.submitted:
        return 'Submitted';
      case AssignmentStatus.graded:
        return 'Graded';
      case AssignmentStatus.overdue:
        return 'Overdue';
    }
  }

  Color get color {
    switch (this) {
      case AssignmentStatus.pending:
        return AppColors.warning;
      case AssignmentStatus.submitted:
        return AppColors.success;
      case AssignmentStatus.graded:
        return AppColors.primary;
      case AssignmentStatus.overdue:
        return AppColors.error;
    }
  }
}
