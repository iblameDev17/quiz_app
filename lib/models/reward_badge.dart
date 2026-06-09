class RewardBadge {
  const RewardBadge({required this.id, required this.title, required this.description, required this.unlocked});

  final String id;
  final String title;
  final String description;
  final bool unlocked;

  RewardBadge copyWith({bool? unlocked}) {
    return RewardBadge(
      id: id,
      title: title,
      description: description,
      unlocked: unlocked ?? this.unlocked,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'unlocked': unlocked,
      };

  factory RewardBadge.fromMap(Map<String, dynamic> map) => RewardBadge(
        id: map['id'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        unlocked: (map['unlocked'] as bool?) ?? false,
      );
}
