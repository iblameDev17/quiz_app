import 'package:flutter/material.dart';

class AvatarPickerSheet extends StatelessWidget {
  const AvatarPickerSheet({super.key, required this.current, required this.avatars, required this.onSelect});

  final String current;
  final List<String> avatars;
  final ValueChanged<String> onSelect;

  static const Map<String, String> avatarEmoji = {
    'fox': '??',
    'panda': '??',
    'lion': '??',
    'rabbit': '??',
    'owl': '??',
    'whale': '??',
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: avatars
            .map(
              (avatar) => InkWell(
                onTap: () => onSelect(avatar),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 76,
                  height: 76,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: current == avatar
                        ? Theme.of(context).colorScheme.primary.withOpacity(0.18)
                        : Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: current == avatar ? Theme.of(context).colorScheme.primary : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Text(avatarEmoji[avatar] ?? '??', style: const TextStyle(fontSize: 34)),
                ),
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}


