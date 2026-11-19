class NAT {
  String id;
  String bankId;
  String question;
  List<String> variableIds;
  int points;
  double answer;
  String subject;
  String difficulty;

  NAT({
    required this.id,
    required this.bankId,
    required this.question,
    required this.variableIds,
    required this.points,
    required this.answer,
    required this.subject,
    required this.difficulty,
  });

  NAT copyWith({
    String? id,
    String? bankId,
    String? question,
    List<String>? variableIds,
    int? points,
    double? answer,
    String? subject,
    String? difficulty,
  }) {
    return NAT(
      id: id ?? this.id,
      bankId: bankId ?? this.bankId,
      question: question ?? this.question,
      variableIds: variableIds ?? this.variableIds,
      points: points ?? this.points,
      answer: answer ?? this.answer,
      subject: subject ?? this.subject,
      difficulty: difficulty ?? this.difficulty,
    );
  }
}
