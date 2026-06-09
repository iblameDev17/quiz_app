import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/lesson_item.dart';
import '../providers/app_state_provider.dart';
import '../services/data_repository.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';

enum LessonMode { alphabet, number }

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key, required this.mode});

  final LessonMode mode;

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final _controller = PageController(viewportFraction: 0.84);
  int _page = 0;

  List<LessonItem> get _data =>
      widget.mode == LessonMode.alphabet ? DataRepository.alphabetLessons : DataRepository.numberLessons;

  Future<void> _speak(LessonItem item) async {
    final soundOn = context.read<AppStateProvider>().soundEnabled;
    if (soundOn) {
      await SoundService.instance.tap();
    }
    if (widget.mode == LessonMode.number) {
      await TtsService.instance.speak(item.label);
      return;
    }
    await TtsService.instance.speak('${item.label}. ${item.example}');
  }

  @override
  void dispose() {
    _controller.dispose();
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.mode == LessonMode.alphabet ? 'Alphabet Adventure' : 'Number Galaxy';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: _data.length,
              onPageChanged: (value) => setState(() => _page = value),
              itemBuilder: (context, index) {
                final item = _data[index];
                final active = index == _page;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 260),
                  margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 8),
                  transform: Matrix4.identity()..scale(active ? 1 : 0.94),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: index.isEven
                          ? const [Color(0xFF7B9BFF), Color(0xFF57D8C8)]
                          : const [Color(0xFFFF9EC8), Color(0xFFFFC27A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.16), blurRadius: 20, offset: const Offset(0, 10)),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(item.symbol, style: const TextStyle(fontSize: 88, color: Colors.white, fontWeight: FontWeight.w900)),
                        Text(item.word, style: const TextStyle(fontSize: 34, color: Colors.white, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 8),
                        Text(item.example, style: const TextStyle(fontSize: 18, color: Colors.white70)),
                        const SizedBox(height: 20),
                        IconButton.filled(
                          style: IconButton.styleFrom(backgroundColor: Colors.white.withOpacity(0.2)),
                          onPressed: () => _speak(item),
                          icon: const Icon(Icons.volume_up_rounded, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: (_page + 1) / _data.length,
                    minHeight: 9,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Complete'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
