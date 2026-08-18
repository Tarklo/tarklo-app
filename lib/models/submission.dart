class Submission {
  String id;
  String studentId;
  String assignmentId;
  Map<String, String>? mcqAnswers;
  Map<String, List<String>>? msqAnswers;
  Map<String, int>? natAnswers;
  Map<String, String> subjectiveAnswers;

  Submission({
    required this.id,
    required this.studentId,
    required this.assignmentId,
    this.mcqAnswers,
    this.msqAnswers,
    this.natAnswers,
    required this.subjectiveAnswers,
  });
}
