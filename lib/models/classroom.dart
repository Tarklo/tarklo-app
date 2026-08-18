/// CRUD row for the classrooms table. Nested teachers/assignments live on [ClassroomExtended].
class Classroom {
  String id;
  String name;
  List<String> teacherIds;
  List<String> assignmentIds;
  int credits;
  List<String>? tags;
  String? classroomCode;
  String? classroomSubject;

  Classroom({
    required this.id,
    required this.name,
    required this.teacherIds,
    required this.assignmentIds,
    required this.credits,
    this.tags,
    this.classroomCode,
    this.classroomSubject,
  });
}
