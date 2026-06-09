enum LearningType { alphabet, number }

class LessonItem {
  const LessonItem({
    required this.symbol,
    required this.label,
    required this.word,
    required this.type,
    required this.example,
  });

  final String symbol;
  final String label;
  final String word;
  final LearningType type;
  final String example;
}
