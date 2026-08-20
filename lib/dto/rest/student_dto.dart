import '../../models/students.dart';
import 'json_helpers.dart';
import 'student_profile_dto.dart';
import 'user_dto.dart';

class StudentDto {
  StudentDto._();

  static Student fromJson(Map<String, dynamic> json) {
    if (json.containsKey('firstName') || json.containsKey('studentProfile')) {
      return Student.fromUser(UserDto.fromJson(json));
    }

    final user = UserDto.fromJson({
      'id': json['id'],
      'firstName': UserDto.splitDisplayName(jsonString(json['name'])).$1,
      'lastName': UserDto.splitDisplayName(jsonString(json['name'])).$2,
      'email': json['email'],
      'role': 'student',
      'isActive': json['isActive'],
      'createdAt': json['createdAt'],
      'updatedAt': json['updatedAt'],
      'studentProfile': {
        'userId': json['id'],
        'rollNo': json['rollNo'],
        'classIds': json['classIds'] ?? [],
        'extra': {},
      },
    });
    return Student.fromUser(user);
  }

  static Map<String, dynamic> toProfileJson(Student student) {
    return StudentProfileDto.toJson(student.profile);
  }
}
