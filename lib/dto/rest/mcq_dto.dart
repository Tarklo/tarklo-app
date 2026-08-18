import '../../models/questions/mcq.dart';
import 'json_helpers.dart';

class McqDto {
  McqDto._();

  static MCQ fromJson(Map<String, dynamic> json) {
    return MCQ(
      id: json['id'] ?? '',
      bankId: json['bankId'] ?? '',
      question: json['question'] ?? '',
      variableIds: List<String>.from(json['variableIds'] ?? []),
      points: json['points'] ?? 0,
      options: List<String>.from(json['options'] ?? []),
      answerIndex: json['answerIndex'] ?? 0,
      createdAt: parseDateTime(json['createdAt']),
      updatedAt: parseDateTime(json['updatedAt']),
      isActive: json['isActive'],
      subject: json['subject'] ?? '',
      difficulty: json['difficulty'] ?? '',
    );
  }

  static Map<String, dynamic> toJson(MCQ mcq, {bool forCreation = false}) {
    final json = <String, dynamic>{
      'bankId': mcq.bankId,
      'question': mcq.question,
      'variableIds': mcq.variableIds,
      'points': mcq.points,
      'options': mcq.options,
      'answerIndex': mcq.answerIndex,
      'subject': mcq.subject,
      'difficulty': mcq.difficulty,
    };
    if (!forCreation) {
      json['id'] = mcq.id;
    }
    return json;
  }
}
