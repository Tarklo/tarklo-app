import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'lecture_planning_event.dart';
part 'lecture_planning_state.dart';

class LecturePlanningBloc extends Bloc<LecturePlanningEvent, LecturePlanningState> {
  LecturePlanningBloc() : super(LecturePlanningInitial()) {
    on<StageOneSubmitted>(_onStageOneSubmitted);
    on<StageTwoSubmitted>(_onStageTwoSubmitted);
    on<StageThreeSubmitted>(_onStageThreeSubmitted);
    on<SubmitLecturePlan>(_onSubmitLecturePlan);
    on<ResetLecturePlanning>((event, emit) => emit(LecturePlanningInitial()));
  }

  // Simple in-memory aggregation of the plan as stages are submitted
  String? _topic;
  String? _description;
  String? _duration;
  String? _difficulty;

  Future<void> _onStageOneSubmitted(StageOneSubmitted event, Emitter<LecturePlanningState> emit) async {
    _topic = event.topic;
    _description = event.description;
    emit(LecturePlanningStageOneSaved(topic: _topic!, description: _description!));

    // TODO: persist stage 1 to repository/api when available
  }

  Future<void> _onStageTwoSubmitted(StageTwoSubmitted event, Emitter<LecturePlanningState> emit) async {
    _duration = event.duration;
    if (_topic == null || _description == null) {
      emit(LecturePlanningFailure('Stage one not provided'));
      return;
    }
    emit(LecturePlanningStageTwoSaved(topic: _topic!, description: _description!, duration: _duration!));

    // TODO: persist stage 2 to repository/api when available
  }

  Future<void> _onStageThreeSubmitted(StageThreeSubmitted event, Emitter<LecturePlanningState> emit) async {
    _difficulty = event.difficulty;
    if (_topic == null || _description == null || _duration == null) {
      emit(LecturePlanningFailure('Previous stages incomplete'));
      return;
    }
    emit(LecturePlanningStageThreeSaved(topic: _topic!, description: _description!, duration: _duration!, difficulty: _difficulty!));

    // TODO: persist stage 3 to repository/api when available
  }

  Future<void> _onSubmitLecturePlan(SubmitLecturePlan event, Emitter<LecturePlanningState> emit) async {
    emit(LecturePlanningSubmitting());

    // TODO: Replace the following with a repository/api call to submit the lecture plan
    // Example:
    // try {
    //   final result = await lecturePlanningRepository.submitPlan(event.plan);
    //   emit(LecturePlanningSuccess(result));
    // } catch (e) {
    //   emit(LecturePlanningFailure(e.toString()));
    // }

    // For now, simulate success
    await Future.delayed(const Duration(milliseconds: 250));
    emit(LecturePlanningSuccess(event.plan));
  }
}
