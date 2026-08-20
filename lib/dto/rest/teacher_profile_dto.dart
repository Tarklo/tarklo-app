import '../../models/user.dart';
import 'json_helpers.dart';

class TeacherProfileDto {
  TeacherProfileDto._();

  static TeacherProfile fromJson(Map<String, dynamic> json) {
    return TeacherProfile(
      userId: jsonString(json['userId']),
      employeeId: json['employeeId']?.toString(),
      subjects: jsonStringList(json['subjects']),
      extra: json['extra'] is Map ? asJsonMap(json['extra']) : const {},
      createdAt: parseDateTime(json['createdAt'] ?? json['created_at']),
      updatedAt: parseDateTime(json['updatedAt'] ?? json['updated_at']),
    );
  }

  static Map<String, dynamic> toJson(TeacherProfile profile) {
    return {
      'employeeId': profile.employeeId,
      'subjects': profile.subjects,
      'extra': profile.extra,
    };
  }
}
