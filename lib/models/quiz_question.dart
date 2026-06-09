enum QuizDifficulty { easy, medium, hard }

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.answer,
    required this.difficulty,
    required this.explanation,
  });

  final String id;
  final String prompt;
  final List<String> options;
  final String answer;
  final QuizDifficulty difficulty;
  final String explanation;
}
