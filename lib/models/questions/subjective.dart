class Subjective {
  String id;
  String bankId;
  String question;
  List<String> variableIds;
  int points;
  String? idealAnswer;
  List<String>? gradingCriteria;
  String subject;
  String difficulty;

  Subjective({
    required this.id,
    required this.bankId,
    required this.question,
    required this.variableIds,
    required this.points,
    this.idealAnswer,
    this.gradingCriteria,
    required this.subject,
    required this.difficulty,
  });

  Subjective copyWith({
    String? id,
    String? bankId,
    String? question,
    List<String>? variableIds,
    int? points,
    String? idealAnswer,
    List<String>? gradingCriteria,
    String? subject,
    String? difficulty,
  }) {
    return Subjective(
      id: id ?? this.id,
      bankId: bankId ?? this.bankId,
      question: question ?? this.question,
      variableIds: variableIds ?? this.variableIds,
      points: points ?? this.points,
      idealAnswer: idealAnswer ?? this.idealAnswer,
      gradingCriteria: gradingCriteria ?? this.gradingCriteria,
      subject: subject ?? this.subject,
      difficulty: difficulty ?? this.difficulty,
    );
  }
}
