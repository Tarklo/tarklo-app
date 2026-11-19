import '../teacher.dart';
import '../assignments.dart';

/// Joined classroom from an extended GET. Not a table row.
class ClassroomExtended {
  String id;
  String subject;
  List<Teacher> teachers;
  List<Assignment> assignments;
  int credits;
  List<String> tags;

  ClassroomExtended({
    required this.id,
    required this.subject,
    required this.teachers,
    required this.assignments,
    required this.credits,
    required this.tags,
  });
}
