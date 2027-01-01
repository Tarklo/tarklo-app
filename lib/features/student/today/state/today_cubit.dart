import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../api/api.dart';
import '../../../../i18n/app_locale.dart';
import 'today_copy.dart';

/// What the student's Today shows: loading, an error with a message, or the day.
sealed class TodayState extends Equatable {
  const TodayState();

  @override
  List<Object?> get props => const [];
}

class TodayLoading extends TodayState {
  const TodayLoading();
}

class TodayError extends TodayState {
  const TodayError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class TodayLoaded extends TodayState {
  const TodayLoaded(this.today, {this.resume});

  final TodayStudent today;

  /// Where the first piece of homework picks up, once its detail has loaded (in-progress work only).
  final ResumePoint? resume;

  TodayLoaded withResume(ResumePoint? resume) => TodayLoaded(today, resume: resume);

  @override
  List<Object?> get props => [today, resume];
}

/// Loads `/me/today`, then, when the first piece of homework is in progress, that assignment's
/// detail so Continue can name the next question and say whether Doodle can help with it.
/// The page creates a fresh cubit each time it opens.
class TodayCubit extends Cubit<TodayState> {
  TodayCubit({TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const TodayLoading());

  final TarkloApi _api;

  static String get loadFailedMessage => t.student.today.errors.load;

  Future<void> load() async {
    if (state is! TodayLoaded) emit(const TodayLoading());
    final TodayStudent today;
    try {
      today = await _api.reports.meToday();
    } on ApiException catch (e) {
      if (isClosed) return;
      final code = e.statusCode;
      emit(TodayError(code == null || code >= 500 ? loadFailedMessage : e.message));
      return;
    } catch (_) {
      if (isClosed) return;
      emit(TodayError(loadFailedMessage));
      return;
    }
    if (isClosed) return;
    final previous = state;
    final first = today.homework.isEmpty ? null : today.homework.first;
    final kept = previous is TodayLoaded && first != null && previous.resume?.assignmentId == first.id ? previous.resume : null;
    emit(TodayLoaded(today, resume: kept));
    if (first != null && first.status == StudentAssignmentStatus.inProgress) await _loadResume(first.id);
  }

  /// Best effort: without the detail, Continue simply opens the work.
  Future<void> _loadResume(int assignmentId) async {
    try {
      final detail = await _api.assignments.myAssignment(assignmentId);
      if (isClosed) return;
      final s = state;
      if (s is TodayLoaded) emit(s.withResume(resumePointOf(detail)));
    } catch (_) {
      // Keep the plain Continue.
    }
  }
}
