import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../providers/progress_provider.dart';
import '../services/tts_service.dart';
import '../widgets/action_tile.dart';
import '../widgets/gradient_scaffold.dart';
import 'lesson_screen.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  @override
  void initState() {
    super.initState();
    TtsService.instance.init();
  }

  Future<void> _openLesson(BuildContext context, LessonMode mode) async {
    try {
      final done = await Navigator.of(context).push<bool>(
        MaterialPageRoute(builder: (_) => LessonScreen(mode: mode)),
      );
      if (done == true && mounted) {
        await context.read<ProgressProvider>().addLessonCompletion();
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Great job! Lesson completed +10 points')));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open this lesson on this device. Please try again.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      colors: const [Color(0xFFF5F9FF), Color(0xFFFFF8EF)],
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Practice Playground', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          const Text('Pick a learning deck and swipe through joyful cards.'),
          const SizedBox(height: 18),
          Hero(
            tag: 'alphabet_card',
            child: ActionTile(
              title: 'Alphabet Adventure',
              description: 'A to Z cards with listen button',
              icon: Icons.abc_rounded,
              gradient: AppGradients.sky,
              onTap: () => _openLesson(context, LessonMode.alphabet),
            ),
          ),
          const SizedBox(height: 14),
          Hero(
            tag: 'number_card',
            child: ActionTile(
              title: 'Number Galaxy',
              description: '1 to 10 interactive number cards',
              icon: Icons.looks_one_rounded,
              gradient: AppGradients.candy,
              onTap: () => _openLesson(context, LessonMode.number),
            ),
          ),
        ],
      ),
    );
  }
}
