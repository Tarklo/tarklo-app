import '../../models/questions/nat.dart';
import 'json_helpers.dart';

class NatDto {
  NatDto._();

  static NAT fromJson(Map<String, dynamic> json) {
    return NAT(
      id: jsonString(json['id']),
      bankId: jsonString(json['bankId']),
      question: jsonString(json['question']),
      variableIds: variableIdsFromConfig(json['variableConfig']).isNotEmpty
          ? variableIdsFromConfig(json['variableConfig'])
          : jsonStringList(json['variableIds']),
      points: jsonInt(json['points']),
      answer: jsonDouble(json['answer']),
      subject: jsonString(json['subject']).isNotEmpty ? jsonString(json['subject']) : subjectFromTags(json['tags']),
      difficulty: jsonString(json['difficulty']),
    );
  }

  static Map<String, dynamic> toJson(NAT nat, {bool forCreation = false}) {
    final isInteger = nat.answer == nat.answer.roundToDouble();
    final json = <String, dynamic>{
      'question': nat.question,
      'points': nat.points,
      'answer': isInteger ? nat.answer.toInt().toString() : nat.answer.toString(),
      'answerDataType': isInteger ? 'integer' : 'float',
      'difficulty': nat.difficulty,
      'tags': tagsFromSubject(nat.subject),
    };
    if (!forCreation) {
      json['id'] = jsonInt(nat.id, fallback: 0);
    }
    return json;
  }
}
