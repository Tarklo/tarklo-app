import '../../models/extended/assignment_extended.dart';
import 'comment_dto.dart';
import 'json_helpers.dart';
import 'mcq_dto.dart';
import 'msq_dto.dart';
import 'nat_dto.dart';
import 'subjective_dto.dart';

class AssignmentExtendedDto {
  AssignmentExtendedDto._();

  static AssignmentExtended fromJson(Map<String, dynamic> json) {
    return AssignmentExtended(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      dueDate: parseRequiredDateTime(json['dueDate']),
      createdAt: parseRequiredDateTime(json['createdAt']),
      points: json['points'],
      comments: (json['comments'] as List?)?.map((e) => CommentDto.fromJson(asJsonMap(e))).toList(),
      mcqs: (json['mcqs'] as List?)?.map((e) => McqDto.fromJson(asJsonMap(e))).toList(),
      msqs: (json['msqs'] as List?)?.map((e) => MsqDto.fromJson(asJsonMap(e))).toList(),
      nats: (json['nats'] as List?)?.map((e) => NatDto.fromJson(asJsonMap(e))).toList(),
      subjectives: (json['subjectives'] as List?)?.map((e) => SubjectiveDto.fromJson(asJsonMap(e))).toList(),
    );
  }

  static Map<String, dynamic> toJson(AssignmentExtended assignment) {
    return {
      'id': assignment.id,
      'title': assignment.title,
      'body': assignment.body,
      'dueDate': assignment.dueDate.toIso8601String(),
      'createdAt': assignment.createdAt.toIso8601String(),
      'points': assignment.points,
      'comments': assignment.comments?.map(CommentDto.toJson).toList(),
      'mcqs': assignment.mcqs?.map((e) => McqDto.toJson(e)).toList(),
      'msqs': assignment.msqs?.map((e) => MsqDto.toJson(e)).toList(),
      'nats': assignment.nats?.map(NatDto.toJson).toList(),
      'subjectives': assignment.subjectives?.map(SubjectiveDto.toJson).toList(),
    };
  }
}
