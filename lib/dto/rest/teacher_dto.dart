import '../../models/teacher.dart';
import 'json_helpers.dart';
import 'teacher_profile_dto.dart';
import 'user_dto.dart';

class TeacherDto {
  TeacherDto._();

  static Teacher fromJson(Map<String, dynamic> json) {
    if (json.containsKey('firstName') || json.containsKey('teacherProfile')) {
      return Teacher.fromUser(UserDto.fromJson(json));
    }

    final name = jsonString(json['name']);
    final parts = UserDto.splitDisplayName(name);
    final user = UserDto.fromJson({
      'id': json['id'],
      'firstName': parts.$1,
      'lastName': parts.$2,
      'email': json['email'],
      'role': 'teacher',
      'phoneNumber': json['phone'],
      'isActive': json['isActive'] ?? true,
      'createdAt': json['createdAt'],
      'updatedAt': json['updatedAt'],
      'teacherProfile': {
        'userId': json['id'],
        'subjects': <String>[],
        'extra': {},
      },
    });
    return Teacher.fromUser(user);
  }

  static Map<String, dynamic> toProfileJson(Teacher teacher) {
    return TeacherProfileDto.toJson(teacher.profile);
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
