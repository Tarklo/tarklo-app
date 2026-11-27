class TarkloUser {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String? role;
  final String? phoneNumber;
  final bool isActive;
  final bool isAccountVerified;
  final String? displayPictureUrl;
  final DateTime? emailVerifiedAt;
  final DateTime? lastLoginAt;
  final DateTime? onboardingCompletedAt;
  final bool termsAccepted;
  final DateTime? termsAcceptedAt;
  final String? bio;
  final String? timezone;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final StudentProfile? studentProfile;
  final TeacherProfile? teacherProfile;

  TarkloUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.role,
    this.phoneNumber,
    this.isActive = true,
    this.isAccountVerified = false,
    this.displayPictureUrl,
    this.emailVerifiedAt,
    this.lastLoginAt,
    this.onboardingCompletedAt,
    this.termsAccepted = false,
    this.termsAcceptedAt,
    this.bio,
    this.timezone,
    this.createdAt,
    this.updatedAt,
    this.studentProfile,
    this.teacherProfile,
  });

  String get name => '$firstName $lastName'.trim();

  String? get photoUrl => displayPictureUrl;

  String? get phone => phoneNumber;

  bool get isStudent => role == 'student';

  bool get isTeacher => role == 'teacher';

  TarkloUser copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? role,
    String? phoneNumber,
    bool? isActive,
    bool? isAccountVerified,
    String? displayPictureUrl,
    DateTime? emailVerifiedAt,
    DateTime? lastLoginAt,
    DateTime? onboardingCompletedAt,
    bool? termsAccepted,
    DateTime? termsAcceptedAt,
    String? bio,
    String? timezone,
    DateTime? createdAt,
    DateTime? updatedAt,
    StudentProfile? studentProfile,
    TeacherProfile? teacherProfile,
  }) {
    return TarkloUser(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isActive: isActive ?? this.isActive,
      isAccountVerified: isAccountVerified ?? this.isAccountVerified,
      displayPictureUrl: displayPictureUrl ?? this.displayPictureUrl,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      onboardingCompletedAt: onboardingCompletedAt ?? this.onboardingCompletedAt,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      termsAcceptedAt: termsAcceptedAt ?? this.termsAcceptedAt,
      bio: bio ?? this.bio,
      timezone: timezone ?? this.timezone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      studentProfile: studentProfile ?? this.studentProfile,
      teacherProfile: teacherProfile ?? this.teacherProfile,
    );
  }
}

class StudentProfile {
  final String userId;
  final String? rollNo;
  final List<String> classIds;
  final Map<String, dynamic> extra;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  StudentProfile({
    required this.userId,
    this.rollNo,
    this.classIds = const [],
    this.extra = const {},
    this.createdAt,
    this.updatedAt,
  });

  factory StudentProfile.empty(String userId) => StudentProfile(userId: userId);
}

class TeacherProfile {
  final String userId;
  final String? employeeId;
  final List<String> subjects;
  final Map<String, dynamic> extra;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  TeacherProfile({
    required this.userId,
    this.employeeId,
    this.subjects = const [],
    this.extra = const {},
    this.createdAt,
    this.updatedAt,
  });

  factory TeacherProfile.empty(String userId) => TeacherProfile(userId: userId);
}
