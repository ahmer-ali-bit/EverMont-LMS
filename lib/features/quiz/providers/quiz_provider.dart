import 'dart:async';
import 'package:flutter/material.dart';
import '../models/quiz_models.dart';

class QuizProvider extends ChangeNotifier {
  // STATE
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<QuizItem> _quizList = [];
  List<QuizItem> get quizList => _quizList;

  Quiz? _activeQuiz;
  Quiz? get quiz => _activeQuiz;

  int _quizTabIndex = 0;
  int get quizTabIndex => _quizTabIndex;

  int _currentQuestionIndex = 0;
  int get currentQuestionIndex => _currentQuestionIndex;

  Map<int, int> _selectedAnswers = {};
  Map<int, int> get selectedAnswers => _selectedAnswers;

  QuizResult? _result;
  QuizResult? get result => _result;

  // TIMER STATE
  Timer? _timer;
  Duration _remainingTime = Duration.zero;
  Duration get remainingTime => _remainingTime;
  bool _timerExpired = false;
  bool get timerExpired => _timerExpired;

  // GETTERS
  bool get isLastQuestion =>
      _activeQuiz != null &&
      _currentQuestionIndex == _activeQuiz!.questions.length - 1;

  bool get isFirstQuestion => _currentQuestionIndex == 0;

  double get progressValue =>
      _activeQuiz != null && _activeQuiz!.questions.isNotEmpty
          ? (_currentQuestionIndex + 1) / _activeQuiz!.questions.length
          : 0;

  QuizQuestion? get currentQuestion => _activeQuiz != null &&
          _currentQuestionIndex < _activeQuiz!.questions.length
      ? _activeQuiz!.questions[_currentQuestionIndex]
      : null;

  List<QuizItem> get filteredQuizList {
    switch (_quizTabIndex) {
      case 0: // All
        return _quizList;
      case 1: // Upcoming / Available
        return _quizList
            .where((q) =>
                q.status == QuizStatus.upcoming ||
                q.status == QuizStatus.available)
            .toList();
      case 2: // Completed
        return _quizList
            .where((q) => q.status == QuizStatus.completed)
            .toList();
      default:
        return _quizList;
    }
  }

  String get formattedRemainingTime {
    final minutes =
        _remainingTime.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        _remainingTime.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hours = _remainingTime.inHours;
    if (hours > 0) {
      final h = hours.toString().padLeft(2, '0');
      return '$h:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }

  void setQuizTabIndex(int i) {
    _quizTabIndex = i;
    notifyListeners();
  }

  // METHODS
  Future<void> loadQuizList() async {
    _isLoading = true;
    notifyListeners();

    // TODO(API): GET /api/quizzes — replace mock data
    await Future.delayed(const Duration(milliseconds: 600));

    _quizList = [
      QuizItem(
        id: 'q1',
        title: 'Flutter Basics Quiz',
        courseName: 'Flutter App Development',
        status: QuizStatus.available,
        scheduledDate: DateTime(2026, 10, 22),
        totalQuestions: 10,
        duration: const Duration(minutes: 10),
      ),
      QuizItem(
        id: 'q2',
        title: 'Web Development Quiz',
        courseName: 'Web Development',
        status: QuizStatus.available,
        scheduledDate: DateTime(2026, 10, 18),
        totalQuestions: 8,
        duration: const Duration(minutes: 15),
      ),
      QuizItem(
        id: 'q3',
        title: 'Digital Marketing Quiz',
        courseName: 'Digital Marketing',
        status: QuizStatus.completed,
        scheduledDate: DateTime(2026, 10, 15),
        totalQuestions: 10,
        score: 85,
        duration: const Duration(minutes: 10),
      ),
      QuizItem(
        id: 'q4',
        title: 'UI/UX Design Quiz',
        courseName: 'Design',
        status: QuizStatus.completed,
        scheduledDate: DateTime(2026, 10, 12),
        totalQuestions: 8,
        score: 76,
        duration: const Duration(minutes: 12),
      ),
      QuizItem(
        id: 'q5',
        title: 'Final Assessment',
        courseName: 'All Courses',
        status: QuizStatus.completed,
        scheduledDate: DateTime(2026, 10, 10),
        totalQuestions: 20,
        score: 88,
        duration: const Duration(minutes: 30),
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadQuiz(String quizId) async {
    _stopTimer();
    _isLoading = true;
    _currentQuestionIndex = 0;
    _selectedAnswers = {};
    _result = null;
    _timerExpired = false; // Reset timer state
    notifyListeners();

    // TODO(API): GET /api/quizzes/:quizId — replace mock data
    await Future.delayed(const Duration(milliseconds: 800));

    _activeQuiz = Quiz(
      id: quizId,
      title: 'Flutter Basics Quiz',
      courseName: 'Flutter App Development',
      timeLimit: const Duration(minutes: 05, seconds: 00),
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'Which widget is used for layout in Flutter?',
          options: ['Column', 'Row', 'Stack', 'Container'],
          correctAnswerIndex: 0,
        ),
        QuizQuestion(
          id: 'q2',
          question: 'What does setState() do?',
          options: [
            'Updates data on server',
            'Rebuilds the widget UI',
            'Navigates to a page',
            'Saves to database',
          ],
          correctAnswerIndex: 1,
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What is the purpose of the setState() method in Flutter?',
          options: [
            'To create a new widget',
            'To update the UI when data changes',
            'To navigate to another screen',
            'To initialize the app',
          ],
          correctAnswerIndex: 1,
        ),
        QuizQuestion(
          id: 'q4',
          question: 'Which file contains the main function?',
          options: ['app.dart', 'main.dart', 'router.dart', 'pubspec.yaml'],
          correctAnswerIndex: 1,
        ),
        QuizQuestion(
          id: 'q5',
          question: 'What is a StatefulWidget?',
          options: [
            'A widget with mutable state',
            'A widget without state',
            'A network widget',
            'A database widget',
          ],
          correctAnswerIndex: 0,
        ),
        QuizQuestion(
          id: 'q6',
          question: 'Which package is used for state management?',
          options: ['dio', 'provider', 'go_router', 'shared_preferences'],
          correctAnswerIndex: 1,
        ),
        QuizQuestion(
          id: 'q7',
          question: 'What is pubspec.yaml used for?',
          options: [
            'Styling',
            'Routing',
            'Dependencies & config',
            'Database',
          ],
          correctAnswerIndex: 2,
        ),
        QuizQuestion(
          id: 'q8',
          question: 'Which widget creates a scrollable list?',
          options: ['ListView', 'Column', 'Row', 'Stack'],
          correctAnswerIndex: 0,
        ),
        QuizQuestion(
          id: 'q9',
          question: 'What is hot reload?',
          options: [
            'Restarting phone',
            'Injecting updated code without state loss',
            'Clearing cache',
            'Uninstalling app',
          ],
          correctAnswerIndex: 1,
        ),
        QuizQuestion(
          id: 'q10',
          question: 'What does hot restart do vs hot reload?',
          options: [
            'Same thing',
            'Restarts app losing state',
            'Rebuilds widget only',
            'Clears database',
          ],
          correctAnswerIndex: 1,
        ),
      ],
    );

    _remainingTime = _activeQuiz!.timeLimit;
    _isLoading = false;
    notifyListeners();

    _startTimer();
  }

  void _startTimer() {
    _stopTimer();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime.inSeconds <= 1) {
        _stopTimer();
        _remainingTime = Duration.zero;
        _timerExpired = true;
        submitQuiz(); // Auto calculate result and notify
      } else {
        _remainingTime -= const Duration(seconds: 1);
        notifyListeners();
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void selectAnswer(int optionIndex) {
    _selectedAnswers[_currentQuestionIndex] = optionIndex;
    notifyListeners();
  }

  void nextQuestion() {
    if (!isLastQuestion) {
      _currentQuestionIndex++;
      notifyListeners();
    }
  }

  void previousQuestion() {
    if (!isFirstQuestion) {
      _currentQuestionIndex--;
      notifyListeners();
    }
  }

  void submitQuiz() {
    _stopTimer();
    if (_activeQuiz == null) return;

    int correct = 0;
    for (int i = 0; i < _activeQuiz!.questions.length; i++) {
      if (_selectedAnswers[i] == _activeQuiz!.questions[i].correctAnswerIndex) {
        correct++;
      }
    }

    _result = QuizResult(
      totalQuestions: _activeQuiz!.questions.length,
      correctAnswers: correct,
      wrongAnswers: _activeQuiz!.questions.length - correct,
      percentage: (correct / _activeQuiz!.questions.length) * 100,
    );

    // TODO(API): POST /api/quizzes/:id/submit — send answers + result
    notifyListeners();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}
