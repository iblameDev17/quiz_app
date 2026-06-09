import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/leaderboard_entry.dart';
import '../models/quiz_question.dart';
import '../providers/app_state_provider.dart';
import '../providers/leaderboard_provider.dart';
import '../providers/progress_provider.dart';
import '../providers/quiz_provider.dart';
import '../services/sound_service.dart';
import '../widgets/empty_state.dart';
import '../widgets/gradient_scaffold.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizDifficulty _difficulty = QuizDifficulty.easy;
  String _testName = '';
  int _testAge = 0;
  bool _resultDialogShown = false;

  Future<void> _startQuizWithStudentInfo(BuildContext context) async {
    final nameController = TextEditingController(text: _testName);
    final ageController = TextEditingController(text: _testAge > 0 ? '$_testAge' : '');
    String? error;

    final started = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => StatefulBuilder(
        builder: (dialogContext, setDialogState) {
          return AlertDialog(
            title: const Text('Before We Start'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Age'),
                ),
                if (error != null) ...[
                  const SizedBox(height: 10),
                  Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  final name = nameController.text.trim();
                  final age = int.tryParse(ageController.text.trim()) ?? 0;
                  if (name.isEmpty || age < 3 || age > 14) {
                    setDialogState(() => error = 'Please enter a valid name and age (3-14).');
                    return;
                  }
                  _testName = name;
                  _testAge = age;
                  Navigator.pop(dialogContext, true);
                },
                child: const Text('Start Test'),
              ),
            ],
          );
        },
      ),
    );

    if (started == true && mounted) {
      _resultDialogShown = false;
      context.read<QuizProvider>().start(_difficulty);
    }
  }

  Future<void> _answer(BuildContext context, String option) async {
    final quiz = context.read<QuizProvider>();
    quiz.answer(option);

    final soundOn = context.read<AppStateProvider>().soundEnabled;
    if (soundOn) {
      await (option == quiz.current.answer ? SoundService.instance.success() : SoundService.instance.tap());
    }
  }

  Future<void> _finish(BuildContext context) async {
    final quiz = context.read<QuizProvider>();
    await context.read<ProgressProvider>().addQuizResult(quiz.score);
    await context.read<LeaderboardProvider>().saveScore(
          LeaderboardEntry(
            name: _testName,
            avatar: 'fox',
            age: _testAge,
            score: quiz.score * 10 + Random().nextInt(5),
            timestamp: DateTime.now(),
          ),
        );

    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Test Finished'),
        content: Text('${_testName.isEmpty ? 'Student' : _testName}, you scored ${quiz.score}/${quiz.questions.length}.'),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<QuizProvider>().start(_difficulty);
            },
            child: const Text('Restart Test'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<QuizProvider>().reset();
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      colors: const [Color(0xFFEEF5FF), Color(0xFFFFF2F8)],
      child: Consumer<QuizProvider>(
        builder: (context, quiz, _) {
          if (!quiz.ready) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('Quiz Arena', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                const Text('Select level and challenge your brain!'),
                const SizedBox(height: 18),
                SegmentedButton<QuizDifficulty>(
                  selected: {_difficulty},
                  onSelectionChanged: (set) => setState(() => _difficulty = set.first),
                  segments: const [
                    ButtonSegment(value: QuizDifficulty.easy, label: Text('Easy')),
                    ButtonSegment(value: QuizDifficulty.medium, label: Text('Medium')),
                    ButtonSegment(value: QuizDifficulty.hard, label: Text('Hard')),
                  ],
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () => _startQuizWithStudentInfo(context),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Start Quiz'),
                ),
                const SizedBox(height: 30),
                const EmptyState(
                  title: 'No Quiz Running',
                  subtitle: 'Tap Start Quiz to begin a new game.',
                  icon: Icons.sports_esports_rounded,
                ),
              ],
            );
          }

          if (quiz.complete) {
            if (!_resultDialogShown) {
              _resultDialogShown = true;
              WidgetsBinding.instance.addPostFrameCallback((_) => _finish(context));
            }
          }

          final q = quiz.current;
          final options = [...q.options]..shuffle(Random(q.id.hashCode));

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(value: (quiz.index + 1) / quiz.questions.length, minHeight: 11),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('${quiz.index + 1}/${quiz.questions.length}', style: const TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Chip(avatar: const Icon(Icons.star_rounded, size: 18), label: Text('Score ${quiz.score}')),
                  const SizedBox(width: 8),
                  Chip(label: Text(_difficulty.name.toUpperCase())),
                ],
              ),
              const SizedBox(height: 12),
              AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 8)),
                  ],
                ),
                child: Text(q.prompt, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 14),
              ...options.map((option) {
                final selected = option == quiz.selected;
                final correct = option == q.answer;
                final color = selected
                    ? (correct ? Colors.green : Colors.red)
                    : Theme.of(context).colorScheme.surfaceVariant;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.only(bottom: 10),
                  child: FilledButton.tonal(
                    style: FilledButton.styleFrom(
                      backgroundColor: color.withOpacity(selected ? 0.2 : 0.6),
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: quiz.selected == null ? () => _answer(context, option) : null,
                    child: Row(
                      children: [
                        Expanded(child: Text(option, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17))),
                        if (selected || (quiz.selected != null && correct))
                          Icon(correct ? Icons.check_circle_rounded : Icons.cancel_rounded),
                      ],
                    ),
                  ),
                );
              }),
              if (quiz.feedback != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 8),
                  child: Text(quiz.feedback!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              FilledButton(
                onPressed: quiz.selected == null ? null : quiz.next,
                child: Text(quiz.index == quiz.questions.length - 1 ? 'Finish Quiz' : 'Next Question'),
              ),
            ],
          );
        },
      ),
    );
  }
}


