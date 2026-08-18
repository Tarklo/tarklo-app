import '../../models/assignments.dart';
import 'json_helpers.dart';

class AssignmentDto {
  AssignmentDto._();

  static Assignment fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      dueDate: parseRequiredDateTime(json['dueDate']),
      createdAt: parseRequiredDateTime(json['createdAt']),
      points: json['points'],
      commentIds: (json['commentIds'] as List?)?.map((e) => e.toString()).toList(),
      mcqIds: (json['mcqIds'] as List?)?.map((e) => e.toString()).toList(),
      msqIds: (json['msqIds'] as List?)?.map((e) => e.toString()).toList(),
      natIds: (json['natIds'] as List?)?.map((e) => e.toString()).toList(),
      subjectiveIds: (json['subjectiveIds'] as List?)?.map((e) => e.toString()).toList(),
    );
  }

  static Map<String, dynamic> toJson(Assignment assignment) {
    return {
      'id': assignment.id,
      'title': assignment.title,
      'body': assignment.body,
      'dueDate': assignment.dueDate.toIso8601String(),
      'createdAt': assignment.createdAt.toIso8601String(),
      'points': assignment.points,
      'commentIds': assignment.commentIds,
      'mcqIds': assignment.mcqIds,
      'msqIds': assignment.msqIds,
      'natIds': assignment.natIds,
      'subjectiveIds': assignment.subjectiveIds,
    };
  }
}
