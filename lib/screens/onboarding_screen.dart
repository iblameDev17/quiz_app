import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state_provider.dart';
import 'main_navigation_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const route = '/onboarding';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  final _items = const [
    ('Fun Lessons', 'Swipe through animated alphabet and number cards.'),
    ('Smart Quiz', 'Choose level and track score live with rewards.'),
    ('Kid Dashboard', 'Watch streaks, stars and badges grow daily.'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await context.read<AppStateProvider>().completeOnboarding();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MainNavigationScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: _finish, child: const Text('Skip')),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _items.length,
                  onPageChanged: (value) => setState(() => _page = value),
                  itemBuilder: (_, index) {
                    final item = _items[index];
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: index.isEven ? const [Color(0xFF7EA7FF), Color(0xFF78E4C5)] : const [Color(0xFFFF9DC9), Color(0xFFFFCB7C)],
                        ),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(index == 0 ? Icons.auto_stories : index == 1 ? Icons.extension : Icons.emoji_events, color: Colors.white, size: 82),
                            const SizedBox(height: 22),
                            Text(item.$1, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white)),
                            const SizedBox(height: 10),
                            Text(item.$2, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, color: Colors.white)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _items.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: _page == index ? 28 : 9,
                    height: 9,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: _page == index ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _page == _items.length - 1
                      ? _finish
                      : () => _controller.nextPage(duration: const Duration(milliseconds: 280), curve: Curves.easeOut),
                  child: Text(_page == _items.length - 1 ? 'Start Learning' : 'Next'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

