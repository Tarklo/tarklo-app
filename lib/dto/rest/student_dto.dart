import '../../models/students.dart';
import 'json_helpers.dart';

class StudentDto {
  StudentDto._();

  static Student fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      rollNo: json['rollNo'],
      classIds: List<String>.from(json['classIds'] ?? []),
      createdAt: parseDateTime(json['createdAt']),
      updatedAt: parseDateTime(json['updatedAt']),
      isActive: json['isActive'],
    );
  }

  static Map<String, dynamic> toJson(Student student) {
    return {
      'id': student.id,
      'name': student.name,
      'email': student.email,
      'rollNo': student.rollNo,
      'classIds': student.classIds,
      'createdAt': student.createdAt?.toIso8601String(),
      'updatedAt': student.updatedAt?.toIso8601String(),
      'isActive': student.isActive,
    };
  }
}
