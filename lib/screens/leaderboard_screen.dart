import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/leaderboard_entry.dart';
import '../providers/leaderboard_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/gradient_scaffold.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  static const medalIcons = [Icons.workspace_premium_rounded, Icons.military_tech_rounded, Icons.emoji_events_rounded];
  static const medalColors = [Color(0xFFFFD54F), Color(0xFFC9D1D9), Color(0xFFFFB56B)];

  static const avatarEmoji = {
    'fox': '??',
    'panda': '??',
    'lion': '??',
    'rabbit': '??',
    'owl': '??',
    'whale': '??',
  };

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      colors: const [Color(0xFFEEF8FF), Color(0xFFFFF6ED)],
      child: Consumer<LeaderboardProvider>(
        builder: (context, board, _) {
          if (board.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (board.entries.isEmpty) {
            return const EmptyState(
              title: 'Leaderboard is Empty',
              subtitle: 'Play quizzes to see top learners here.',
              icon: Icons.leaderboard_rounded,
            );
          }

          final top3 = board.entries.take(3).toList();
          final rest = board.entries.skip(3).toList();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('Leaderboard', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
              const SizedBox(height: 14),
              _TopThree(top3: top3),
              const SizedBox(height: 14),
              ...rest.asMap().entries.map((entry) {
                final idx = entry.key + 4;
                final item = entry.value;
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(avatarEmoji[item.avatar] ?? '??')),
                    title: Text('${item.name} (${item.age})', style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('#$idx Rank'),
                    trailing: Text('${item.score}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

class _TopThree extends StatelessWidget {
  const _TopThree({required this.top3});

  final List<LeaderboardEntry> top3;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(3, (index) {
        if (index >= top3.length) {
          return const Expanded(child: SizedBox.shrink());
        }
        final entry = top3[index];
        final height = index == 0 ? 160.0 : 130.0;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                CircleAvatar(radius: 24, child: Text(LeaderboardScreen.avatarEmoji[entry.avatar] ?? '??')),
                const SizedBox(height: 6),
                Icon(LeaderboardScreen.medalIcons[index], color: LeaderboardScreen.medalColors[index]),
                const SizedBox(height: 4),
                Text(entry.name, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Container(
                  height: height,
                  decoration: BoxDecoration(
                    color: LeaderboardScreen.medalColors[index].withOpacity(0.3),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Text('${entry.score}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 22)),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

