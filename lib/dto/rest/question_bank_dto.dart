import '../../models/question_bank.dart';

class QuestionBankDto {
  QuestionBankDto._();

  static QuestionBank fromJson(Map<String, dynamic> json) {
    return QuestionBank(
      id: json['id'],
      name: json['name'],
      topic: json['topic'],
      teacherId: json['teacherId'],
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  static Map<String, dynamic> toJson(QuestionBank bank) {
    return {
      'id': bank.id,
      'name': bank.name,
      'topic': bank.topic,
      'teacherId': bank.teacherId,
      'tags': bank.tags,
    };
  }
}
