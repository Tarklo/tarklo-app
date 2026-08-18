import '../comments.dart';
import '../questions/mcq.dart';
import '../questions/msq.dart';
import '../questions/nat.dart';
import '../questions/subjective.dart';

/// Joined assignment from `GET /assignments?extended=true`. Not a table row.
class AssignmentExtended {
  String id;
  String title;
  String body;
  DateTime dueDate;
  DateTime createdAt;
  int points;
  List<Comments>? comments;
  List<MCQ>? mcqs;
  List<MSQ>? msqs;
  List<NAT>? nats;
  List<Subjective>? subjectives;

  AssignmentExtended({
    required this.id,
    required this.title,
    required this.body,
    required this.dueDate,
    required this.createdAt,
    required this.points,
    this.comments,
    this.mcqs,
    this.msqs,
    this.nats,
    this.subjectives,
  });
}
