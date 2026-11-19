part of 'lecture_planning_bloc.dart';

@immutable
sealed class LecturePlanningState {}

final class LecturePlanningInitial extends LecturePlanningState {}

final class LecturePlanningStageOneSaved extends LecturePlanningState {
  final String topic;
  final String description;
  LecturePlanningStageOneSaved({required this.topic, required this.description});
}

final class LecturePlanningStageTwoSaved extends LecturePlanningState {
  final String topic;
  final String description;
  final String duration;
  LecturePlanningStageTwoSaved({required this.topic, required this.description, required this.duration});
}

final class LecturePlanningStageThreeSaved extends LecturePlanningState {
  final String topic;
  final String description;
  final String duration;
  final String difficulty;
  LecturePlanningStageThreeSaved({required this.topic, required this.description, required this.duration, required this.difficulty});
}

final class LecturePlanningSubmitting extends LecturePlanningState {}
final class LecturePlanningSuccess extends LecturePlanningState {
  final Map<String, dynamic> plan;
  LecturePlanningSuccess(this.plan);
}
final class LecturePlanningFailure extends LecturePlanningState {
  final String message;
  LecturePlanningFailure(this.message);
}
