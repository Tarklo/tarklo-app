part of 'lecture_planning_bloc.dart';

@immutable
sealed class LecturePlanningEvent {}

final class StageOneSubmitted extends LecturePlanningEvent {
  final String topic;
  final String description;
  StageOneSubmitted({required this.topic, required this.description});
}

final class StageTwoSubmitted extends LecturePlanningEvent {
  final String duration; // e.g. "30 mins" or custom minutes string
  StageTwoSubmitted({required this.duration});
}

final class StageThreeSubmitted extends LecturePlanningEvent {
  final String difficulty; // e.g. "Easy", "Medium", "Hard"
  StageThreeSubmitted({required this.difficulty});
}

final class SubmitLecturePlan extends LecturePlanningEvent {
  final Map<String, dynamic> plan;
  SubmitLecturePlan({required this.plan});
}

final class ResetLecturePlanning extends LecturePlanningEvent {}
