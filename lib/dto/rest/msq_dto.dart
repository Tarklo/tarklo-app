import '../../models/questions/msq.dart';
import 'json_helpers.dart';

class MsqDto {
  MsqDto._();

  static MSQ fromJson(Map<String, dynamic> json) {
    return MSQ(
      id: jsonString(json['id']),
      bankId: jsonString(json['bankId']),
      question: jsonString(json['question']),
      variableIds: variableIdsFromConfig(json['variableConfig']).isNotEmpty
          ? variableIdsFromConfig(json['variableConfig'])
          : jsonStringList(json['variableIds']),
      points: jsonInt(json['points']),
      options: jsonStringList(json['options']),
      answerIndices: jsonIntList(json['answerIndices']),
      createdAt: parseDateTime(json['createdAt']),
      updatedAt: parseDateTime(json['updatedAt']),
      isActive: json['isActive'] as bool?,
      subject: jsonString(json['subject']).isNotEmpty ? jsonString(json['subject']) : subjectFromTags(json['tags']),
      difficulty: jsonString(json['difficulty']),
    );
  }

  static Map<String, dynamic> toJson(MSQ msq, {bool forCreation = false}) {
    final json = <String, dynamic>{
      'question': msq.question,
      'points': msq.points,
      'options': msq.options,
      'answerIndices': msq.answerIndices,
      'difficulty': msq.difficulty,
      'tags': tagsFromSubject(msq.subject),
      if (msq.isActive != null) 'isActive': msq.isActive,
    };
    if (!forCreation) {
      json['id'] = jsonInt(msq.id, fallback: 0);
    }
    return json;
  }
}
