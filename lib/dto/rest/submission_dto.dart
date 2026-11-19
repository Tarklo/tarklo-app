import '../../models/submission.dart';

class SubmissionDto {
  SubmissionDto._();

  static Submission fromJson(Map<String, dynamic> json) {
    return Submission(
      id: json['id'],
      studentId: json['studentId'],
      assignmentId: json['assignmentId'],
      mcqAnswers: json['mcqAnswers'] == null ? null : Map<String, String>.from(json['mcqAnswers']),
      msqAnswers: json['msqAnswers'] == null
          ? null
          : (json['msqAnswers'] as Map).map(
              (key, value) => MapEntry(key.toString(), List<String>.from(value as List)),
            ),
      natAnswers: json['natAnswers'] == null ? null : Map<String, int>.from(json['natAnswers']),
      subjectiveAnswers: Map<String, String>.from(json['subjectiveAnswers'] ?? {}),
    );
  }

  static Map<String, dynamic> toJson(Submission submission) {
    return {
      'id': submission.id,
      'studentId': submission.studentId,
      'assignmentId': submission.assignmentId,
      'mcqAnswers': submission.mcqAnswers,
      'msqAnswers': submission.msqAnswers,
      'natAnswers': submission.natAnswers,
      'subjectiveAnswers': submission.subjectiveAnswers,
    };
  }
}
