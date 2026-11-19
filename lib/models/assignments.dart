/// CRUD row for the assignments table. Nested questions live on [AssignmentExtended].
class Assignment {
  String id;
  String title;
  String body;
  DateTime dueDate;
  DateTime createdAt;
  int points;
  List<String>? commentIds;
  List<String>? mcqIds;
  List<String>? msqIds;
  List<String>? natIds;
  List<String>? subjectiveIds;

  Assignment({
    required this.id,
    required this.title,
    required this.body,
    required this.dueDate,
    required this.createdAt,
    required this.points,
    this.commentIds,
    this.mcqIds,
    this.msqIds,
    this.natIds,
    this.subjectiveIds,
  });
}
