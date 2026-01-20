/// Model class for quiz questions
class Question {
  final String question;
  final List<String> options;
  final String answer;

  const Question({
    required this.question,
    required this.options,
    required this.answer,
  });

  /// Convert from Map (useful for existing data structure)
  factory Question.fromMap(Map<String, Object> map) {
    return Question(
      question: map['question'] as String,
      options: map['options'] as List<String>,
      answer: map['answer'] as String,
    );
  }

  /// Convert to Map (useful for serialization)
  Map<String, Object> toMap() {
    return {
      'question': question,
      'options': options,
      'answer': answer,
    };
  }
}
