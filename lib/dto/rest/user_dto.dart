import '../../models/tarklo_user.dart';
import 'json_helpers.dart';
import 'student_profile_dto.dart';
import 'teacher_profile_dto.dart';

class UserDto {
  UserDto._();

  static TarkloUser fromJson(Map<String, dynamic> json, {String? photoUrl}) {
    final firstName = jsonString(json['firstName']);
    final lastName = jsonString(json['lastName']);
    final displayPictureUrl = photoUrl ?? json['displayPictureUrl']?.toString();
    final studentProfileJson = json['studentProfile'];
    final teacherProfileJson = json['teacherProfile'];

    return TarkloUser(
      id: jsonString(json['id']),
      firstName: firstName.isNotEmpty ? firstName : _firstNameFromLegacyName(json['name']),
      lastName: lastName.isNotEmpty ? lastName : _lastNameFromLegacyName(json['name']),
      email: jsonString(json['email']),
      role: json['role']?.toString(),
      phoneNumber: (json['phoneNumber'] ?? json['phone'])?.toString(),
      isActive: json['isActive'] as bool? ?? true,
      isAccountVerified: json['isAccountVerified'] as bool? ?? false,
      displayPictureUrl: displayPictureUrl,
      emailVerifiedAt: parseDateTime(json['emailVerifiedAt']),
      lastLoginAt: parseDateTime(json['lastLoginAt']),
      onboardingCompletedAt: parseDateTime(json['onboardingCompletedAt']),
      termsAccepted: json['termsAccepted'] as bool? ?? false,
      termsAcceptedAt: parseDateTime(json['termsAcceptedAt']),
      bio: json['bio']?.toString(),
      timezone: json['timezone']?.toString(),
      createdAt: parseDateTime(json['createdAt'] ?? json['created_at']),
      updatedAt: parseDateTime(json['updatedAt'] ?? json['updated_at']),
      studentProfile: studentProfileJson is Map ? StudentProfileDto.fromJson(asJsonMap(studentProfileJson)) : null,
      teacherProfile: teacherProfileJson is Map ? TeacherProfileDto.fromJson(asJsonMap(teacherProfileJson)) : null,
    );
  }

  static Map<String, dynamic> toUpdateJson(TarkloUser user) {
    return {
      'firstName': user.firstName,
      'lastName': user.lastName,
      'email': user.email,
      if (user.role != null) 'role': user.role,
      if (user.phoneNumber != null) 'phoneNumber': user.phoneNumber,
      'isActive': user.isActive,
      if (user.displayPictureUrl != null) 'displayPictureUrl': user.displayPictureUrl,
      if (user.bio != null) 'bio': user.bio,
      if (user.timezone != null) 'timezone': user.timezone,
    };
  }

  static (String, String) splitDisplayName(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) {
      return ('User', 'Account');
    }
    if (parts.length == 1) {
      return (parts.first, 'Account');
    }
    return (parts.first, parts.sublist(1).join(' '));
  }

  static String _firstNameFromLegacyName(dynamic name) {
    if (name == null) return '';
    return splitDisplayName(name.toString()).$1;
  }

  static String _lastNameFromLegacyName(dynamic name) {
    if (name == null) return '';
    return splitDisplayName(name.toString()).$2;
  }
}
