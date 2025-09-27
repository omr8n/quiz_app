class QuestionModel {
  final String question;
  final List<String> listAnswers;
  final int correctAnswer;

  QuestionModel({
    required this.question,
    required this.listAnswers,
    required this.correctAnswer,
  });

  /// 🟢 Factory لتسهيل التحويل من JSON
  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      question: json['question'] as String,
      listAnswers: List<String>.from(json['listAnswers'] ?? []),
      correctAnswer: json['correctAnswer'] as int,
    );
  }

  /// 🟢 لتحويل الموديل إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'listAnswers': listAnswers,
      'correctAnswer': correctAnswer,
    };
  }
}
