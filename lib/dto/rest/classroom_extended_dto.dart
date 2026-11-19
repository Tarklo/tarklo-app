import '../../models/extended/classroom_extended.dart';
import 'assignment_dto.dart';
import 'json_helpers.dart';
import 'teacher_dto.dart';

class ClassroomExtendedDto {
  ClassroomExtendedDto._();

  static ClassroomExtended fromJson(Map<String, dynamic> json) {
    return ClassroomExtended(
      id: json['id'],
      subject: json['subject'],
      teachers: mapJsonList(json['teachers'], TeacherDto.fromJson),
      assignments: mapJsonList(json['assignments'], AssignmentDto.fromJson),
      credits: json['credits'],
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  static Map<String, dynamic> toJson(ClassroomExtended classroom) {
    return {
      'id': classroom.id,
      'subject': classroom.subject,
      'teachers': classroom.teachers.map(TeacherDto.toJson).toList(),
      'assignments': classroom.assignments.map(AssignmentDto.toJson).toList(),
      'credits': classroom.credits,
      'tags': classroom.tags,
    };
  }
}
