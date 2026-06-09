import 'package:flutter/foundation.dart';

import '../models/reward_badge.dart';
import '../services/local_storage_service.dart';

class ProgressProvider extends ChangeNotifier {
  static const _scoreKey = 'total_score';
  static const _quizzesKey = 'quiz_played';
  static const _lessonsKey = 'lessons_done';
  static const _streakKey = 'streak';
  static const _streakDateKey = 'streak_day';

  int _totalScore = 0;
  int _quizPlayed = 0;
  int _lessonsDone = 0;
  int _streak = 1;

  int get totalScore => _totalScore;
  int get quizPlayed => _quizPlayed;
  int get lessonsDone => _lessonsDone;
  int get streak => _streak;

  List<RewardBadge> _badges = const [
    RewardBadge(id: 'starter', title: 'Starter Star', description: 'Complete 1 lesson', unlocked: false),
    RewardBadge(id: 'quiz_hero', title: 'Quiz Hero', description: 'Play 5 quizzes', unlocked: false),
    RewardBadge(id: 'streak_3', title: '3 Day Streak', description: 'Learn for 3 days in a row', unlocked: false),
  ];

  List<RewardBadge> get badges => _badges;

  Future<void> init() async {
    _totalScore = await LocalStorageService.instance.getInt(_scoreKey);
    _quizPlayed = await LocalStorageService.instance.getInt(_quizzesKey);
    _lessonsDone = await LocalStorageService.instance.getInt(_lessonsKey);
    _streak = await LocalStorageService.instance.getInt(_streakKey, fallback: 1);
    _updateBadges();
    notifyListeners();
  }

  Future<void> addLessonCompletion() async {
    _lessonsDone += 1;
    _totalScore += 10;
    await LocalStorageService.instance.saveInt(_lessonsKey, _lessonsDone);
    await LocalStorageService.instance.saveInt(_scoreKey, _totalScore);
    await _updateStreak();
    _updateBadges();
    notifyListeners();
  }

  Future<void> addQuizResult(int score) async {
    _quizPlayed += 1;
    _totalScore += score * 5;
    await LocalStorageService.instance.saveInt(_quizzesKey, _quizPlayed);
    await LocalStorageService.instance.saveInt(_scoreKey, _totalScore);
    await _updateStreak();
    _updateBadges();
    notifyListeners();
  }

  int get stars => (_totalScore / 10).floor();

  Future<void> _updateStreak() async {
    final today = DateTime.now();
    final raw = await LocalStorageService.instance.getMap(_streakDateKey);
    final saved = raw?['date'] as String?;

    if (saved == null) {
      await LocalStorageService.instance.saveMap(_streakDateKey, {'date': today.toIso8601String()});
      await LocalStorageService.instance.saveInt(_streakKey, _streak);
      return;
    }

    final previous = DateTime.tryParse(saved);
    if (previous == null) return;

    final diff = DateTime(today.year, today.month, today.day)
        .difference(DateTime(previous.year, previous.month, previous.day))
        .inDays;

    if (diff == 1) {
      _streak += 1;
    } else if (diff > 1) {
      _streak = 1;
    }

    await LocalStorageService.instance.saveMap(_streakDateKey, {'date': today.toIso8601String()});
    await LocalStorageService.instance.saveInt(_streakKey, _streak);
  }

  void _updateBadges() {
    _badges = _badges
        .map(
          (badge) => switch (badge.id) {
            'starter' => badge.copyWith(unlocked: _lessonsDone >= 1),
            'quiz_hero' => badge.copyWith(unlocked: _quizPlayed >= 5),
            'streak_3' => badge.copyWith(unlocked: _streak >= 3),
            _ => badge,
          },
        )
        .toList(growable: false);
  }
}
