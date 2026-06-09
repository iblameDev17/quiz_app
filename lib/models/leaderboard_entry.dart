class LeaderboardEntry {
  const LeaderboardEntry({
    required this.name,
    required this.avatar,
    required this.age,
    required this.score,
    required this.timestamp,
  });

  final String name;
  final String avatar;
  final int age;
  final int score;
  final DateTime timestamp;

  Map<String, dynamic> toMap() => {
        'name': name,
        'avatar': avatar,
        'age': age,
        'score': score,
        'timestamp': timestamp.toIso8601String(),
      };

  factory LeaderboardEntry.fromMap(Map<String, dynamic> map) => LeaderboardEntry(
        name: (map['name'] as String?) ?? 'Kid',
        avatar: (map['avatar'] as String?) ?? 'fox',
        age: (map['age'] as num?)?.toInt() ?? 5,
        score: (map['score'] as num?)?.toInt() ?? 0,
        timestamp: DateTime.tryParse((map['timestamp'] as String?) ?? '') ?? DateTime.now(),
      );
}
