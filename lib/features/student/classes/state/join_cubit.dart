import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'classes_logic.dart';

enum JoinStep { code, looking, found, joining, joined }

class JoinState {
  const JoinState({this.step = JoinStep.code, this.code = '', this.preview, this.error, this.errorCount = 0, this.joined, this.waiting = const [], this.work});

  final JoinStep step;

  /// What's in the six boxes, normalised.
  final String code;
  final ClassPreview? preview;
  final String? error;

  /// Bumps with every error so the boxes shake again on a repeat.
  final int errorCount;
  final ClassSummary? joined;

  /// The new class's open work, soonest first.
  final List<StudentAssignment> waiting;

  /// All the student's work after joining (null when it couldn't be reloaded).
  final List<StudentAssignment>? work;

  bool get busy => step == JoinStep.looking || step == JoinStep.joining;

  JoinState copyWith({JoinStep? step, String? code, ClassPreview? preview, String? error, int? errorCount}) => JoinState(
    step: step ?? this.step,
    code: code ?? this.code,
    preview: preview ?? this.preview,
    error: error,
    errorCount: errorCount ?? this.errorCount,
    joined: joined,
    waiting: waiting,
    work: work,
  );
}

/// Join a class: six code boxes → the class found → joined, with what's waiting.
class JoinCubit extends Cubit<JoinState> {
  JoinCubit({TarkloApi? api, String? initialCode}) : _api = api ?? TarkloApi.instance, super(JoinState(code: normaliseCode(initialCode ?? '')));

  final TarkloApi _api;

  void setCode(String code) {
    final c = normaliseCode(code);
    if (c == state.code && state.error == null) return;
    emit(state.copyWith(code: c));
  }

  /// A code from a shared link: fills the boxes and looks the class up when it's complete.
  Future<void> prefill(String? code) async {
    final c = normaliseCode(code ?? '');
    if (c.isEmpty) return;
    emit(JoinState(code: c, errorCount: state.errorCount));
    if (c.length == 6) await find();
  }

  Future<void> find() async {
    if (state.busy) return;
    if (state.code.length < 6) {
      emit(state.copyWith(step: JoinStep.code, error: codeTooShort, errorCount: state.errorCount + 1));
      return;
    }
    emit(state.copyWith(step: JoinStep.looking));
    try {
      final preview = await _api.classes.lookupByCode(state.code);
      if (!isClosed) emit(state.copyWith(step: JoinStep.found, preview: preview));
    } on ApiException catch (e) {
      if (isClosed) return;
      final message = e.statusCode == 404 ? noClassForCode : e.message;
      emit(state.copyWith(step: JoinStep.code, error: message, errorCount: state.errorCount + 1));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(step: JoinStep.code, error: t.student.classes.errors.offline, errorCount: state.errorCount + 1));
    }
  }

  Future<void> join() async {
    if (state.busy || state.preview == null) return;
    emit(state.copyWith(step: JoinStep.joining));
    final ClassSummary k;
    try {
      k = await _api.classes.joinClass(state.code);
    } on ApiException catch (e) {
      if (isClosed) return;
      final message = e.statusCode == 404 ? noClassForCode : t.student.classes.errors.join(name: state.preview!.name);
      emit(state.copyWith(step: JoinStep.found, error: message, errorCount: state.errorCount + 1));
      return;
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          step: JoinStep.found,
          error: t.student.classes.errors.join(name: state.preview!.name),
          errorCount: state.errorCount + 1,
        ),
      );
      return;
    }
    List<StudentAssignment>? work;
    try {
      work = await _api.assignments.myAssignments();
    } catch (_) {
      work = null;
    }
    if (isClosed) return;
    emit(JoinState(step: JoinStep.joined, code: state.code, preview: state.preview, joined: k, waiting: work == null ? const [] : comingUp(work, k.id), work: work));
  }

  /// "Not mine" and "Join another class": back to empty boxes.
  void reset() => emit(JoinState(errorCount: state.errorCount));
}
