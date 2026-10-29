import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class QuizItem {
  final String id;
  final String title;
  final String courseName;
  final QuizStatus status;
  final DateTime scheduledDate;
  final int totalQuestions;
  final int? score;
  final Duration duration;

  QuizItem({
    required this.id,
    required this.title,
    required this.courseName,
    required this.status,
    required this.scheduledDate,
    this.totalQuestions = 10,
    this.score,
    this.duration = const Duration(minutes: 10),
  });
}

enum QuizStatus { upcoming, available, completed }

extension QuizStatusExt on QuizStatus {
  String get label {
    switch (this) {
      case QuizStatus.upcoming:
        return 'Upcoming';
      case QuizStatus.available:
        return 'Available';
      case QuizStatus.completed:
        return 'Completed';
    }
  }

  Color get color {
    switch (this) {
      case QuizStatus.upcoming:
        return AppColors.warning;
      case QuizStatus.available:
        return AppColors.primary;
      case QuizStatus.completed:
        return AppColors.success;
    }
  }
}

class Quiz {
  final String id;
  final String title;
  final String courseName;
  final List<QuizQuestion> questions;
  final Duration timeLimit;

  Quiz({
    required this.id,
    required this.title,
    this.courseName = '',
    required this.questions,
    this.timeLimit = const Duration(minutes: 10),
  });
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class QuizResult {
  final int totalQuestions;
  final int correctAnswers;
  final int wrongAnswers;
  final double percentage;

  QuizResult({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.percentage,
  });

  String get grade {
    if (percentage >= 90) return 'A+';
    if (percentage >= 80) return 'A';
    if (percentage >= 70) return 'B';
    if (percentage >= 60) return 'C';
    return 'F';
  }
}
