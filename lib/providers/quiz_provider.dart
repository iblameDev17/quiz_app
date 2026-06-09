import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/quiz_question.dart';
import '../services/data_repository.dart';

class QuizProvider extends ChangeNotifier {
  List<QuizQuestion> _pool = const [];
  int _index = 0;
  int _score = 0;
  bool _complete = false;
  String? _selected;
  String? _feedback;

  List<QuizQuestion> get questions => _pool;
  int get index => _index;
  int get score => _score;
  bool get complete => _complete;
  String? get selected => _selected;
  String? get feedback => _feedback;

  QuizQuestion get current => _pool[_index];

  void start(QuizDifficulty difficulty) {
    final source = DataRepository.quizQuestions.where((q) => q.difficulty == difficulty).toList()..shuffle(Random());
    _pool = source.take(min(6, source.length)).toList();
    _index = 0;
    _score = 0;
    _complete = false;
    _selected = null;
    _feedback = null;
    notifyListeners();
  }

  bool get ready => _pool.isNotEmpty;

  void answer(String option) {
    if (_selected != null || _complete) return;

    _selected = option;
    if (option == current.answer) {
      _score += 1;
      _feedback = 'Correct!';
    } else {
      _feedback = 'Oops! ${current.explanation}';
    }
    notifyListeners();
  }

  void next() {
    if (_selected == null) return;
    if (_index < _pool.length - 1) {
      _index += 1;
      _selected = null;
      _feedback = null;
    } else {
      _complete = true;
    }
    notifyListeners();
  }

  void reset() {
    _pool = const [];
    _index = 0;
    _score = 0;
    _complete = false;
    _selected = null;
    _feedback = null;
    notifyListeners();
  }

  double get progress => ready ? (_index + (_complete ? 1 : 0)) / _pool.length : 0;
}
