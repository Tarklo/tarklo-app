class MSQ {
  String id;
  String bankId;
  String question;
  List<String> variableIds;
  int points;
  List<String> options;
  List<int> answerIndices;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? isActive;
  String subject;
  String difficulty;

  MSQ({
    required this.id,
    required this.bankId,
    required this.question,
    required this.variableIds,
    required this.points,
    required this.options,
    required this.answerIndices,
    this.createdAt,
    this.updatedAt,
    this.isActive,
    required this.subject,
    required this.difficulty,
  });

  MSQ copyWith({
    String? id,
    String? bankId,
    String? question,
    List<String>? variableIds,
    int? points,
    List<String>? options,
    List<int>? answerIndices,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    String? subject,
    String? difficulty,
  }) {
    return MSQ(
      id: id ?? this.id,
      bankId: bankId ?? this.bankId,
      question: question ?? this.question,
      variableIds: variableIds ?? this.variableIds,
      points: points ?? this.points,
      options: options ?? this.options,
      answerIndices: answerIndices ?? this.answerIndices,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      subject: subject ?? this.subject,
      difficulty: difficulty ?? this.difficulty,
    );
  }
}
