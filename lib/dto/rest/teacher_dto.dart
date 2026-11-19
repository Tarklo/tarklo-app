import '../../models/teacher.dart';
import 'json_helpers.dart';

class TeacherDto {
  TeacherDto._();

  static Teacher fromJson(Map<String, dynamic> json) {
    return Teacher(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      createdAt: parseRequiredDateTime(json['createdAt']),
      updatedAt: parseRequiredDateTime(json['updatedAt']),
      isActive: json['isActive'] ?? true,
    );
  }

  static Map<String, dynamic> toJson(Teacher teacher) {
    return {
      'id': teacher.id,
      'name': teacher.name,
      'email': teacher.email,
      'phone': teacher.phone,
      'createdAt': teacher.createdAt.toIso8601String(),
      'updatedAt': teacher.updatedAt.toIso8601String(),
      'isActive': teacher.isActive,
    };
  }
}
