import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'classes_logic.dart';

enum LoadStatus { loading, loaded, error }

class StudentClassesState {
  const StudentClassesState({this.status = LoadStatus.loading, this.classes = const [], this.assignments = const [], this.sessions, this.error, this.notice});

  final LoadStatus status;
  final List<ClassSummary> classes;

  /// The student's work across every class (classwork, counts, coming up).
  final List<StudentAssignment> assignments;

  /// This week's sessions of all the student's classes; null when they couldn't be loaded.
  final List<Session>? sessions;
  final String? error;

  /// A change that didn't go through (mute, leave). Stays until dismissed.
  final String? notice;

  ClassSummary? byId(int? id) {
    if (id == null) return null;
    for (final c in classes) {
      if (c.id == id) return c;
    }
    return null;
  }

  StudentClassesState copyWith({
    LoadStatus? status,
    List<ClassSummary>? classes,
    List<StudentAssignment>? assignments,
    List<Session>? sessions,
    bool clearSessions = false,
    String? error,
    String? notice,
    bool clearNotice = false,
  }) => StudentClassesState(
    status: status ?? this.status,
    classes: classes ?? this.classes,
    assignments: assignments ?? this.assignments,
    sessions: clearSessions ? null : (sessions ?? this.sessions),
    error: error,
    notice: clearNotice ? null : (notice ?? this.notice),
  );
}

/// The student's classes, their work and this week's timetable; mute and leave.
class StudentClassesCubit extends Cubit<StudentClassesState> {
  StudentClassesCubit({TarkloApi? api, DateTime Function()? clock}) : _api = api ?? TarkloApi.instance, _clock = clock ?? DateTime.now, super(const StudentClassesState());

  final TarkloApi _api;
  final DateTime Function() _clock;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading, clearNotice: true));
    final List<ClassSummary> classes;
    final List<StudentAssignment> work;
    try {
      (classes, work) = await (_api.classes.listClasses(), _api.assignments.myAssignments()).wait;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.error, error: loadClassesError));
      return;
    }
    final sessions = await _loadSessions();
    if (isClosed) return;
    emit(StudentClassesState(status: LoadStatus.loaded, classes: classes, assignments: work, sessions: sessions));
  }

  Future<List<Session>?> _loadSessions() async {
    final now = _clock();
    final from = DateTime(now.year, now.month, now.day);
    try {
      return await _api.classes.listSessions(from: from, to: from.add(const Duration(days: 7)));
    } catch (_) {
      return null;
    }
  }

  /// Mutes or unmutes at once; puts it back and says so if the server refuses.
  Future<bool> setMuted(int classId, bool muted) async {
    final before = state.byId(classId);
    if (before == null) return false;
    _replace(before.copyWith(muted: muted));
    try {
      await _api.classes.setMuted(classId, muted);
      return true;
    } catch (_) {
      if (isClosed) return false;
      final now = state.byId(classId);
      if (now != null) _replace(now.copyWith(muted: before.muted));
      final title = classTitle(before.name, before.subject);
      emit(
        state.copyWith(
          notice: muted ? t.student.classes.errors.mute(title: title) : t.student.classes.errors.unmute(title: title),
        ),
      );
      return false;
    }
  }

  /// Leaves after the student confirmed. The class and its work go from the screen once the
  /// server agrees.
  Future<bool> leave(int classId) async {
    final k = state.byId(classId);
    if (k == null) return false;
    try {
      await _api.classes.leaveClass(classId);
    } catch (_) {
      if (!isClosed) emit(state.copyWith(notice: t.student.classes.errors.leave(title: classTitle(k.name, k.subject))));
      return false;
    }
    if (isClosed) return true;
    emit(
      state.copyWith(classes: state.classes.where((c) => c.id != classId).toList(), assignments: state.assignments.where((a) => a.classId != classId).toList(), clearNotice: true),
    );
    return true;
  }

  /// A class the student just joined, with their work as it stands now (null keeps the old list).
  void addJoined(ClassSummary k, List<StudentAssignment>? work) {
    final exists = state.byId(k.id) != null;
    emit(state.copyWith(status: LoadStatus.loaded, classes: exists ? [for (final c in state.classes) c.id == k.id ? k : c] : [...state.classes, k], assignments: work));
    _refreshSessions();
  }

  Future<void> _refreshSessions() async {
    final sessions = await _loadSessions();
    if (!isClosed && sessions != null) emit(state.copyWith(sessions: sessions));
  }

  void dismissNotice() => emit(state.copyWith(clearNotice: true));

  void _replace(ClassSummary k) => emit(state.copyWith(classes: [for (final c in state.classes) c.id == k.id ? k : c]));
}
