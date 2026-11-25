import 'user.dart';

class Student {
  final TarkloUser user;
  final StudentProfile profile;

  Student({required this.user, required this.profile});

  factory Student.fromUser(TarkloUser user) {
    return Student(user: user, profile: user.studentProfile ?? StudentProfile.empty(user.id));
  }

  String get id => user.id;
  String get name => user.name;
  String get email => user.email;
  String? get rollNo => profile.rollNo;
  List<String> get classIds => profile.classIds;
  DateTime? get createdAt => user.createdAt;
  DateTime? get updatedAt => user.updatedAt;
  bool? get isActive => user.isActive;
}
