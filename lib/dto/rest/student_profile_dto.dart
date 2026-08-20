import '../../models/user.dart';
import 'json_helpers.dart';

class StudentProfileDto {
  StudentProfileDto._();

  static StudentProfile fromJson(Map<String, dynamic> json) {
    return StudentProfile(
      userId: jsonString(json['userId']),
      rollNo: json['rollNo']?.toString(),
      classIds: jsonStringList(json['classIds']),
      extra: json['extra'] is Map ? asJsonMap(json['extra']) : const {},
      createdAt: parseDateTime(json['createdAt'] ?? json['created_at']),
      updatedAt: parseDateTime(json['updatedAt'] ?? json['updated_at']),
    );
  }

  static Map<String, dynamic> toJson(StudentProfile profile) {
    return {
      'rollNo': profile.rollNo,
      'classIds': profile.classIds,
      'extra': profile.extra,
    };
  }
}
