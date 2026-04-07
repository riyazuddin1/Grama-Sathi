import 'package:flutter/foundation.dart';

import '../database/app_database.dart';

class ProgressProvider extends ChangeNotifier {
  ProgressProvider({required this.db}) {
    reload();
  }

  final AppDatabase db;

  Map<String, bool> _lessonCompleted = {};
  int _quizScore = 0;
  bool _quizCompleted = false;

  Map<String, bool> get lessonCompleted => _lessonCompleted;
  int get quizScore => _quizScore;
  bool get quizCompleted => _quizCompleted;

  Future<void> reload() async {
    _lessonCompleted = await db.getLessonCompletions();
    final quiz = await db.getQuizProgress('main');
    if (quiz != null) {
      _quizScore = quiz['score'] as int;
      _quizCompleted = quiz['completed'] as bool;
    }
    notifyListeners();
  }

  Future<void> markLessonCompleted(String lessonId, bool completed) async {
    await db.setLessonCompleted(lessonId, completed);
    await reload();
  }

  Future<void> setQuizProgress({
    required int currentIndex,
    required int score,
    required bool completed,
  }) async {
    await db.upsertQuizProgress(
      quizId: 'main',
      currentIndex: currentIndex,
      score: score,
      completed: completed,
    );
    await reload();
  }
}

