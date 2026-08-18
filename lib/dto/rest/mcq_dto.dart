import '../../models/questions/mcq.dart';
import 'json_helpers.dart';

class McqDto {
  McqDto._();

  static MCQ fromJson(Map<String, dynamic> json) {
    return MCQ(
      id: jsonString(json['id']),
      bankId: jsonString(json['bankId']),
      question: jsonString(json['question']),
      variableIds: variableIdsFromConfig(json['variableConfig']).isNotEmpty
          ? variableIdsFromConfig(json['variableConfig'])
          : jsonStringList(json['variableIds']),
      points: jsonInt(json['points']),
      options: jsonStringList(json['options']),
      answerIndex: jsonInt(json['answerIndex']),
      createdAt: parseDateTime(json['createdAt']),
      updatedAt: parseDateTime(json['updatedAt']),
      isActive: json['isActive'] as bool?,
      subject: jsonString(json['subject']).isNotEmpty ? jsonString(json['subject']) : subjectFromTags(json['tags']),
      difficulty: jsonString(json['difficulty']),
    );
  }

  static Map<String, dynamic> toJson(MCQ mcq, {bool forCreation = false}) {
    final json = <String, dynamic>{
      'question': mcq.question,
      'points': mcq.points,
      'options': mcq.options,
      'answerIndex': mcq.answerIndex,
      'difficulty': mcq.difficulty,
      'tags': tagsFromSubject(mcq.subject),
      if (mcq.isActive != null) 'isActive': mcq.isActive,
    };
    if (!forCreation) {
      json['id'] = jsonInt(mcq.id, fallback: 0);
    }
    return json;
  }
}
