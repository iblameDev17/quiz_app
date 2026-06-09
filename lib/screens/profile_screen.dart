import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/profile_provider.dart';
import '../providers/progress_provider.dart';
import '../widgets/avatar_picker_sheet.dart';
import '../widgets/gradient_scaffold.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const avatarEmoji = AvatarPickerSheet.avatarEmoji;

  Future<void> _editProfile(BuildContext context, ProfileProvider provider) async {
    final nameController = TextEditingController(text: provider.profile.name);
    final ageController = TextEditingController(text: provider.profile.age.toString());
    String favorite = provider.profile.favorite;

    await showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Profile'),
        content: StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Age'),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: favorite,
                items: const ['Alphabet', 'Numbers', 'Quiz']
                    .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(growable: false),
                onChanged: (v) => setState(() => favorite = v ?? favorite),
                decoration: const InputDecoration(labelText: 'Favorite Subject'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              await provider.updateProfile(
                name: nameController.text,
                age: int.tryParse(ageController.text) ?? 5,
                favorite: favorite,
              );
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      colors: const [Color(0xFFFFF5EF), Color(0xFFEFF7FF)],
      child: Consumer2<ProfileProvider, ProgressProvider>(
        builder: (context, profileState, progress, _) {
          final profile = profileState.profile;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Hero(
                    tag: 'avatar',
                    child: CircleAvatar(
                      radius: 44,
                      child: Text(avatarEmoji[profile.avatar] ?? '??', style: const TextStyle(fontSize: 38)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(profile.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                        Text('Age ${profile.age} • Loves ${profile.favorite}'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _editProfile(context, profileState),
                    icon: const Icon(Icons.edit_rounded),
                    label: const Text('Edit Profile'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      builder: (_) => AvatarPickerSheet(
                        current: profile.avatar,
                        avatars: profileState.availableAvatars,
                        onSelect: (avatar) {
                          profileState.selectAvatar(avatar);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    icon: const Icon(Icons.face_retouching_natural),
                    label: const Text('Choose Avatar'),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _StatRow(label: 'Stars Earned', value: '${progress.stars}'),
                      _StatRow(label: 'Total Score', value: '${progress.totalScore}'),
                      _StatRow(label: 'Quizzes Played', value: '${progress.quizPlayed}'),
                      _StatRow(label: 'Lessons Completed', value: '${progress.lessonsDone}'),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
        ],
      ),
    );
  }
}
