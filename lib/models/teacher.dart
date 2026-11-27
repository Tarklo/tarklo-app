import 'user.dart';

class Teacher {
  final TarkloUser user;
  final TeacherProfile profile;

  Teacher({required this.user, required this.profile});

  factory Teacher.fromUser(TarkloUser user) {
    return Teacher(user: user, profile: user.teacherProfile ?? TeacherProfile.empty(user.id));
  }

  String get id => user.id;
  String get name => user.name;
  String get email => user.email;
  String? get phone => user.phoneNumber;
  DateTime get createdAt => user.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
  DateTime get updatedAt => user.updatedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
  bool get isActive => user.isActive;
  String? get employeeId => profile.employeeId;
  List<String> get subjects => profile.subjects;
}
