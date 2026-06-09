class UserProfile {
  const UserProfile({
    required this.name,
    required this.age,
    required this.avatar,
    required this.favorite,
  });

  final String name;
  final int age;
  final String avatar;
  final String favorite;

  UserProfile copyWith({String? name, int? age, String? avatar, String? favorite}) {
    return UserProfile(
      name: name ?? this.name,
      age: age ?? this.age,
      avatar: avatar ?? this.avatar,
      favorite: favorite ?? this.favorite,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'age': age,
        'avatar': avatar,
        'favorite': favorite,
      };

  factory UserProfile.fromMap(Map<String, dynamic> map) => UserProfile(
        name: (map['name'] as String?) ?? 'Little Learner',
        age: (map['age'] as num?)?.toInt() ?? 5,
        avatar: (map['avatar'] as String?) ?? 'fox',
        favorite: (map['favorite'] as String?) ?? 'Alphabet',
      );

  static const UserProfile initial = UserProfile(
    name: 'Little Learner',
    age: 5,
    avatar: 'fox',
    favorite: 'Numbers',
  );
}
