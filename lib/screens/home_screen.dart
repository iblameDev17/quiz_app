import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../providers/app_state_provider.dart';
import '../providers/profile_provider.dart';
import '../providers/progress_provider.dart';
import '../widgets/action_tile.dart';
import '../widgets/gradient_scaffold.dart';
import '../widgets/kid_header.dart';
import '../widgets/progress_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onQuickNavigate});

  final ValueChanged<int> onQuickNavigate;

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      colors: const [Color(0xFFEAF2FF), Color(0xFFE7FFF6)],
      child: Consumer3<ProfileProvider, ProgressProvider, AppStateProvider>(
        builder: (context, profileState, progress, appState, _) {
          final profile = profileState.profile;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              KidHeader(
                title: 'Hi ${profile.name.split(' ').first}!',
                subtitle: 'Ready to unlock today\'s stars?',
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: appState.toggleSound,
                      icon: Icon(appState.soundEnabled ? Icons.volume_up_rounded : Icons.volume_off_rounded),
                    ),
                    IconButton(
                      onPressed: appState.toggleTheme,
                      icon: Icon(appState.darkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  gradient: AppGradients.violetBlue,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.16), blurRadius: 20, offset: const Offset(0, 12)),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Daily Streak', style: TextStyle(color: Colors.white70, fontSize: 14)),
                          Text('${progress.streak} days', style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)),
                          const SizedBox(height: 8),
                          Text('Total Stars: ${progress.stars}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    const Icon(Icons.local_fire_department_rounded, color: Colors.white, size: 54),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(child: ProgressCard(label: 'Quizzes', value: '${progress.quizPlayed}', icon: Icons.quiz, color: AppColors.primary)),
                  const SizedBox(width: 10),
                  Expanded(child: ProgressCard(label: 'Lessons', value: '${progress.lessonsDone}', icon: Icons.menu_book, color: AppColors.secondary)),
                ],
              ),
              const SizedBox(height: 14),
              ActionTile(
                title: 'Practice Zone',
                description: 'Letters + numbers with swipe cards',
                icon: Icons.auto_stories,
                gradient: AppGradients.sky,
                onTap: () => onQuickNavigate(1),
              ),
              const SizedBox(height: 12),
              ActionTile(
                title: 'Quiz Arena',
                description: 'Play quick levels and earn rewards',
                icon: Icons.quiz_rounded,
                gradient: AppGradients.candy,
                onTap: () => onQuickNavigate(2),
              ),
              const SizedBox(height: 18),
              Text('Badges', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: progress.badges
                    .map(
                      (badge) => Chip(
                        avatar: Icon(badge.unlocked ? Icons.workspace_premium_rounded : Icons.lock_outline, size: 18),
                        label: Text(badge.title),
                        backgroundColor: badge.unlocked
                            ? Theme.of(context).colorScheme.primary.withOpacity(0.16)
                            : Theme.of(context).colorScheme.surfaceVariant,
                      ),
                    )
                    .toList(growable: false),
              ),
            ],
          );
        },
      ),
    );
  }
}


