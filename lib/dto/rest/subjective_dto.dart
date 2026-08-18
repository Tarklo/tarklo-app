import '../../models/questions/subjective.dart';

class SubjectiveDto {
  SubjectiveDto._();

  static Subjective fromJson(Map<String, dynamic> json) {
    return Subjective(
      id: json['id'],
      bankId: json['bankId'],
      question: json['question'],
      variableIds: List<String>.from(json['variableIds'] ?? []),
      points: json['points'],
      idealAnswer: json['idealAnswer'],
      gradingCriteria: List<String>.from(json['gradingCriteria'] ?? []),
      subject: json['subject'] ?? '',
      difficulty: json['difficulty'] ?? '',
    );
  }

  static Map<String, dynamic> toJson(Subjective subjective, {bool forCreation = false}) {
    final json = <String, dynamic>{
      'bankId': subjective.bankId,
      'question': subjective.question,
      'variableIds': subjective.variableIds,
      'points': subjective.points,
      'idealAnswer': subjective.idealAnswer,
      'gradingCriteria': subjective.gradingCriteria,
      'subject': subjective.subject,
      'difficulty': subjective.difficulty,
    };
    if (!forCreation) {
      json['id'] = subjective.id;
    }
    return json;
  }
}
