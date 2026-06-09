import '../models/lesson_item.dart';
import '../models/quiz_question.dart';

class DataRepository {
  static const List<LessonItem> alphabetLessons = [
    LessonItem(symbol: 'A', label: 'A', word: 'Apple', type: LearningType.alphabet, example: 'A for Apple'),
    LessonItem(symbol: 'B', label: 'B', word: 'Ball', type: LearningType.alphabet, example: 'B for Ball'),
    LessonItem(symbol: 'C', label: 'C', word: 'Cat', type: LearningType.alphabet, example: 'C for Cat'),
    LessonItem(symbol: 'D', label: 'D', word: 'Dog', type: LearningType.alphabet, example: 'D for Dog'),
    LessonItem(symbol: 'E', label: 'E', word: 'Elephant', type: LearningType.alphabet, example: 'E for Elephant'),
    LessonItem(symbol: 'F', label: 'F', word: 'Fish', type: LearningType.alphabet, example: 'F for Fish'),
    LessonItem(symbol: 'G', label: 'G', word: 'Grapes', type: LearningType.alphabet, example: 'G for Grapes'),
    LessonItem(symbol: 'H', label: 'H', word: 'House', type: LearningType.alphabet, example: 'H for House'),
    LessonItem(symbol: 'I', label: 'I', word: 'Ice Cream', type: LearningType.alphabet, example: 'I for Ice Cream'),
    LessonItem(symbol: 'J', label: 'J', word: 'Juice', type: LearningType.alphabet, example: 'J for Juice'),
    LessonItem(symbol: 'K', label: 'K', word: 'Kite', type: LearningType.alphabet, example: 'K for Kite'),
    LessonItem(symbol: 'L', label: 'L', word: 'Lion', type: LearningType.alphabet, example: 'L for Lion'),
    LessonItem(symbol: 'M', label: 'M', word: 'Moon', type: LearningType.alphabet, example: 'M for Moon'),
    LessonItem(symbol: 'N', label: 'N', word: 'Nest', type: LearningType.alphabet, example: 'N for Nest'),
    LessonItem(symbol: 'O', label: 'O', word: 'Orange', type: LearningType.alphabet, example: 'O for Orange'),
    LessonItem(symbol: 'P', label: 'P', word: 'Parrot', type: LearningType.alphabet, example: 'P for Parrot'),
    LessonItem(symbol: 'Q', label: 'Q', word: 'Queen', type: LearningType.alphabet, example: 'Q for Queen'),
    LessonItem(symbol: 'R', label: 'R', word: 'Rabbit', type: LearningType.alphabet, example: 'R for Rabbit'),
    LessonItem(symbol: 'S', label: 'S', word: 'Sun', type: LearningType.alphabet, example: 'S for Sun'),
    LessonItem(symbol: 'T', label: 'T', word: 'Tiger', type: LearningType.alphabet, example: 'T for Tiger'),
    LessonItem(symbol: 'U', label: 'U', word: 'Umbrella', type: LearningType.alphabet, example: 'U for Umbrella'),
    LessonItem(symbol: 'V', label: 'V', word: 'Van', type: LearningType.alphabet, example: 'V for Van'),
    LessonItem(symbol: 'W', label: 'W', word: 'Whale', type: LearningType.alphabet, example: 'W for Whale'),
    LessonItem(symbol: 'X', label: 'X', word: 'Xylophone', type: LearningType.alphabet, example: 'X for Xylophone'),
    LessonItem(symbol: 'Y', label: 'Y', word: 'Yak', type: LearningType.alphabet, example: 'Y for Yak'),
    LessonItem(symbol: 'Z', label: 'Z', word: 'Zebra', type: LearningType.alphabet, example: 'Z for Zebra'),
  ];

  static const List<LessonItem> numberLessons = [
    LessonItem(symbol: '1', label: 'One', word: 'One Star', type: LearningType.number, example: '1 is One'),
    LessonItem(symbol: '2', label: 'Two', word: 'Two Balls', type: LearningType.number, example: '2 is Two'),
    LessonItem(symbol: '3', label: 'Three', word: 'Three Cats', type: LearningType.number, example: '3 is Three'),
    LessonItem(symbol: '4', label: 'Four', word: 'Four Cars', type: LearningType.number, example: '4 is Four'),
    LessonItem(symbol: '5', label: 'Five', word: 'Five Flowers', type: LearningType.number, example: '5 is Five'),
    LessonItem(symbol: '6', label: 'Six', word: 'Six Apples', type: LearningType.number, example: '6 is Six'),
    LessonItem(symbol: '7', label: 'Seven', word: 'Seven Ducks', type: LearningType.number, example: '7 is Seven'),
    LessonItem(symbol: '8', label: 'Eight', word: 'Eight Clouds', type: LearningType.number, example: '8 is Eight'),
    LessonItem(symbol: '9', label: 'Nine', word: 'Nine Trees', type: LearningType.number, example: '9 is Nine'),
    LessonItem(symbol: '10', label: 'Ten', word: 'Ten Stars', type: LearningType.number, example: '10 is Ten'),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(id: 'e1', prompt: 'Which letter comes after A?', options: ['B', 'D', 'C', 'E'], answer: 'B', difficulty: QuizDifficulty.easy, explanation: 'A, B, C is the sequence.'),
    QuizQuestion(id: 'e2', prompt: 'How many fingers on one hand?', options: ['3', '5', '4', '6'], answer: '5', difficulty: QuizDifficulty.easy, explanation: 'One hand has five fingers.'),
    QuizQuestion(id: 'e3', prompt: 'Find the number word for 3.', options: ['Five', 'Three', 'Seven', 'One'], answer: 'Three', difficulty: QuizDifficulty.easy, explanation: '3 means Three.'),
    QuizQuestion(id: 'e4', prompt: 'Which of these is a vowel?', options: ['B', 'C', 'A', 'T'], answer: 'A', difficulty: QuizDifficulty.easy, explanation: 'A, E, I, O, U are vowels.'),
    QuizQuestion(id: 'm1', prompt: 'What comes before 10?', options: ['8', '11', '9', '7'], answer: '9', difficulty: QuizDifficulty.medium, explanation: '9 is right before 10.'),
    QuizQuestion(id: 'm2', prompt: 'Which pair starts with the same sound?', options: ['Sun and Sand', 'Cat and Dog', 'Ball and Kite', 'Fish and Tiger'], answer: 'Sun and Sand', difficulty: QuizDifficulty.medium, explanation: 'Sun and Sand start with S sound.'),
    QuizQuestion(id: 'm3', prompt: 'Choose the correct order.', options: ['D E F', 'D F E', 'F E D', 'E D F'], answer: 'D E F', difficulty: QuizDifficulty.medium, explanation: 'Alphabet order is D E F.'),
    QuizQuestion(id: 'm4', prompt: '4 + 2 equals?', options: ['5', '6', '8', '7'], answer: '6', difficulty: QuizDifficulty.medium, explanation: '4 plus 2 equals 6.'),
    QuizQuestion(id: 'h1', prompt: 'Which word has 5 letters?', options: ['Sun', 'Tree', 'Apple', 'Cat'], answer: 'Apple', difficulty: QuizDifficulty.hard, explanation: 'Apple has five letters.'),
    QuizQuestion(id: 'h2', prompt: 'What is the missing number: 2, 4, 6, __, 10?', options: ['7', '8', '9', '11'], answer: '8', difficulty: QuizDifficulty.hard, explanation: 'It increases by 2 each time.'),
    QuizQuestion(id: 'h3', prompt: 'Which letter is 3rd from the end?', options: ['X', 'Y', 'W', 'V'], answer: 'X', difficulty: QuizDifficulty.hard, explanation: '... X, Y, Z. X is 3rd from the end.'),
    QuizQuestion(id: 'h4', prompt: 'If today score is 7 and yesterday was 5, total stars?', options: ['10', '11', '12', '13'], answer: '12', difficulty: QuizDifficulty.hard, explanation: '7 plus 5 equals 12.'),
  ];
}
