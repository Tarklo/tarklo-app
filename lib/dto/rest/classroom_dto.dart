import '../../models/classroom.dart';

class ClassroomDto {
  ClassroomDto._();

  static Classroom fromJson(Map<String, dynamic> json) {
    return Classroom(
      id: json['id'],
      name: json['name'],
      teacherIds: List<String>.from(json['teacherIds'] ?? []),
      assignmentIds: List<String>.from(json['assignmentIds'] ?? []),
      credits: json['credits'],
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      classroomCode: json['classroomCode'],
      classroomSubject: json['classroomSubject'],
    );
  }

  static Map<String, dynamic> toJson(Classroom classroom) {
    return {
      'id': classroom.id,
      'name': classroom.name,
      'teacherIds': classroom.teacherIds,
      'assignmentIds': classroom.assignmentIds,
      'credits': classroom.credits,
      'tags': classroom.tags,
      'classroomCode': classroom.classroomCode,
      'classroomSubject': classroom.classroomSubject,
    };
  }
}
