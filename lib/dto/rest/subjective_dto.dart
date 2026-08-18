import '../../models/questions/subjective.dart';
import 'json_helpers.dart';

class SubjectiveDto {
  SubjectiveDto._();

  static Subjective fromJson(Map<String, dynamic> json) {
    return Subjective(
      id: jsonString(json['id']),
      bankId: jsonString(json['bankId']),
      question: jsonString(json['question']),
      variableIds: variableIdsFromConfig(json['variableConfig']).isNotEmpty
          ? variableIdsFromConfig(json['variableConfig'])
          : jsonStringList(json['variableIds']),
      points: jsonInt(json['points']),
      idealAnswer: json['idealAnswer']?.toString(),
      gradingCriteria: gradingCriteriaFromJson(json['gradingCriteria']),
      subject: jsonString(json['subject']).isNotEmpty ? jsonString(json['subject']) : subjectFromTags(json['tags']),
      difficulty: jsonString(json['difficulty']),
    );
  }

  static Map<String, dynamic> toJson(Subjective subjective, {bool forCreation = false}) {
    final json = <String, dynamic>{
      'question': subjective.question,
      'points': subjective.points,
      'idealAnswer': subjective.idealAnswer,
      'gradingCriteria': gradingCriteriaToJson(subjective.gradingCriteria),
      'difficulty': subjective.difficulty,
      'tags': tagsFromSubject(subjective.subject),
    };
    if (!forCreation) {
      json['id'] = jsonInt(subjective.id, fallback: 0);
    }
    return json;
  }
}
