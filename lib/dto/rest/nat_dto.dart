import '../../models/questions/nat.dart';

class NatDto {
  NatDto._();

  static NAT fromJson(Map<String, dynamic> json) {
    return NAT(
      id: json['id'],
      bankId: json['bankId'],
      question: json['question'],
      variableIds: List<String>.from(json['variableIds'] ?? []),
      points: json['points'],
      answer: (json['answer'] as num).toDouble(),
      subject: json['subject'] ?? '',
      difficulty: json['difficulty'] ?? '',
    );
  }

  static Map<String, dynamic> toJson(NAT nat, {bool forCreation = false}) {
    final json = <String, dynamic>{
      'bankId': nat.bankId,
      'question': nat.question,
      'variableIds': nat.variableIds,
      'points': nat.points,
      'answer': nat.answer,
      'subject': nat.subject,
      'difficulty': nat.difficulty,
    };
    if (!forCreation) {
      json['id'] = nat.id;
    }
    return json;
  }
}
