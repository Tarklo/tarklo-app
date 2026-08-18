import '../../models/questions/msq.dart';
import 'json_helpers.dart';

class MsqDto {
  MsqDto._();

  static MSQ fromJson(Map<String, dynamic> json) {
    return MSQ(
      id: json['id'] ?? '',
      bankId: json['bankId'] ?? '',
      question: json['question'] ?? '',
      variableIds: List<String>.from(json['variableIds'] ?? []),
      points: json['points'] ?? 0,
      options: List<String>.from(json['options'] ?? []),
      answerIndices: List<int>.from(json['answerIndices'] ?? []),
      createdAt: parseDateTime(json['createdAt']),
      updatedAt: parseDateTime(json['updatedAt']),
      isActive: json['isActive'],
      subject: json['subject'] ?? '',
      difficulty: json['difficulty'] ?? '',
    );
  }

  static Map<String, dynamic> toJson(MSQ msq, {bool forCreation = false}) {
    final json = <String, dynamic>{
      'bankId': msq.bankId,
      'question': msq.question,
      'variableIds': msq.variableIds,
      'points': msq.points,
      'options': msq.options,
      'answerIndices': msq.answerIndices,
      'subject': msq.subject,
      'difficulty': msq.difficulty,
    };
    if (!forCreation) {
      json['id'] = msq.id;
    }
    return json;
  }
}
