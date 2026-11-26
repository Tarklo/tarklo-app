import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'load_status.dart';

const loadAssignmentError = "Couldn't load this assignment. Check your connection and try again.";

class AssignmentsState {
  const AssignmentsState({
    this.status = LoadStatus.loading,
    this.items = const [],
    this.error,
    this.notice,
    this.details = const {},
    this.detailErrors = const {},
    this.reminded = const {},
    this.notes = const {},
  });

  final LoadStatus status;
  final List<AssignmentSummary> items;
  final String? error;
  final String? notice;

  /// Opened assignments, by id.
  final Map<int, AssignmentDetail> details;
  final Map<int, String> detailErrors;

  /// Students reminded this session, per assignment (shows a bell on their chip).
  final Map<int, Set<String>> reminded;

  /// Overall notes saved this session, per assignment then student (newer than the loaded detail).
  final Map<int, Map<String, String>> notes;

  String noteFor(int assignmentId, String studentId) => notes[assignmentId]?[studentId] ?? '';

  AssignmentSummary? byId(int? id) {
    if (id == null) return null;
    for (final a in items) {
      if (a.id == id) return a;
    }
    return null;
  }

  /// Submissions waiting to be marked, across the class.
  int get toMarkTotal => items.fold(0, (n, a) => n + (a.status == AssignmentStatus.draft ? 0 : a.toMark));

  AssignmentsState copyWith({
    LoadStatus? status,
    List<AssignmentSummary>? items,
    String? error,
    String? notice,
    bool clearNotice = false,
    Map<int, AssignmentDetail>? details,
    Map<int, String>? detailErrors,
    Map<int, Set<String>>? reminded,
    Map<int, Map<String, String>>? notes,
  }) => AssignmentsState(
    status: status ?? this.status,
    items: items ?? this.items,
    error: (status ?? this.status) == LoadStatus.error ? (error ?? this.error) : null,
    notice: clearNotice ? null : (notice ?? this.notice),
    details: details ?? this.details,
    detailErrors: detailErrors ?? this.detailErrors,
    reminded: reminded ?? this.reminded,
    notes: notes ?? this.notes,
  );
}

/// One class's assignments: the grouped list, opened details, Remind, Release, Assign and Delete.
class AssignmentsCubit extends Cubit<AssignmentsState> {
  AssignmentsCubit({required this.classId, TarkloApi? api, Duration undoWindow = const Duration(seconds: 6)})
    : _api = api ?? TarkloApi.instance,
      _undo = UndoQueue(window: undoWindow),
      super(const AssignmentsState());

  final int classId;
  final TarkloApi _api;
  final UndoQueue _undo;
  final Map<int, (AssignmentSummary, int)> _removed = {};

  /// [silent] keeps what's on screen while it reloads.
  Future<void> load({bool silent = false}) async {
    if (!silent) emit(state.copyWith(status: LoadStatus.loading, clearNotice: true));
    try {
      final items = await _api.assignments.listClassAssignments(classId);
      if (!isClosed) emit(state.copyWith(status: LoadStatus.loaded, items: items.where((a) => !_undo.isPending('assignment:${a.id}')).toList()));
    } catch (_) {
      if (isClosed || silent) return;
      emit(state.copyWith(status: LoadStatus.error, error: "Couldn't load the assignments. Check your connection and try again."));
    }
  }

  /// Loads an assignment's detail unless it is already here ([force] re-reads it).
  Future<void> ensureDetail(int assignmentId, {bool force = false}) async {
    if (!force && state.details.containsKey(assignmentId)) return;
    if (state.detailErrors.containsKey(assignmentId)) {
      emit(state.copyWith(detailErrors: {...state.detailErrors}..remove(assignmentId)));
    }
    try {
      final detail = await _api.assignments.getAssignment(assignmentId);
      if (isClosed) return;
      emit(state.copyWith(details: {...state.details, assignmentId: detail}, detailErrors: {...state.detailErrors}..remove(assignmentId)));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(detailErrors: {...state.detailErrors, assignmentId: loadAssignmentError}));
    }
  }

  /// Reminds everyone who hasn't handed in. Returns how many were reminded, or null on failure.
  Future<int?> remind(int assignmentId) async {
    try {
      final count = await _api.assignments.remind(assignmentId);
      final detail = state.details[assignmentId];
      final ids = {
        ...?state.reminded[assignmentId],
        if (detail != null)
          for (final s in detail.students)
            if (s.status == SubmissionStatus.none || s.status == SubmissionStatus.missing) s.student.id,
      };
      if (!isClosed) emit(state.copyWith(reminded: {...state.reminded, assignmentId: ids}, clearNotice: true));
      return count;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(notice: "Couldn't send the reminder. Check your connection and try again."));
      return null;
    }
  }

  /// Releases every fully marked submission. Returns how many, or null on failure.
  Future<int?> release(int assignmentId) async {
    try {
      final count = await _api.assignments.release(assignmentId);
      await Future.wait([load(silent: true), ensureDetail(assignmentId, force: true)]);
      return count;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(notice: "Couldn't release the marks. Check your connection and try again."));
      return null;
    }
  }

  /// Moves a draft to assigned with [dueAt]. Returns null when it went through, else the message.
  Future<String?> assign(int assignmentId, DateTime dueAt) async {
    try {
      final detail = await _api.assignments.updateAssignment(assignmentId, AssignmentPatch(dueAt: dueAt, assign: true));
      if (!isClosed) emit(state.copyWith(details: {...state.details, assignmentId: detail}));
      await load(silent: true);
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (_) {
      return "Couldn't assign it. Check your connection and try again.";
    }
  }

  void delete(int assignmentId) {
    final index = state.items.indexWhere((a) => a.id == assignmentId);
    if (index < 0) return;
    _removed[assignmentId] = (state.items[index], index);
    emit(state.copyWith(items: [...state.items]..removeAt(index), clearNotice: true));
    _undo.schedule('assignment:$assignmentId', () async {
      try {
        await _api.assignments.deleteAssignment(assignmentId);
        _removed.remove(assignmentId);
      } catch (_) {
        _restore(assignmentId, notice: "Couldn't delete the assignment. Check your connection and try again.");
      }
    });
  }

  void undoDelete(int assignmentId) {
    if (_undo.cancel('assignment:$assignmentId')) _restore(assignmentId);
  }

  /// Saves the teacher's overall note on a student's hand-in ("" clears it). Returns null when it went
  /// through, else the message.
  Future<String?> saveNote(int assignmentId, String studentId, String note) async {
    try {
      await _api.assignments.setStudentNote(assignmentId, studentId, note.trim());
      if (!isClosed) {
        emit(
          state.copyWith(
            notes: {
              ...state.notes,
              assignmentId: {...?state.notes[assignmentId], studentId: note.trim()},
            },
          ),
        );
      }
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (_) {
      return "Couldn't save the note. Check your connection and try again.";
    }
  }

  /// After marking in the drawer: fresh counts and chips.
  Future<void> refreshAfterMarking(int assignmentId) => Future.wait([load(silent: true), ensureDetail(assignmentId, force: true)]);

  void dismissNotice() => emit(state.copyWith(clearNotice: true));

  @override
  Future<void> close() {
    _undo.flush();
    return super.close();
  }

  void _restore(int assignmentId, {String? notice}) {
    final removed = _removed.remove(assignmentId);
    if (removed == null || isClosed) return;
    final list = [...state.items]..insert(removed.$2.clamp(0, state.items.length), removed.$1);
    emit(state.copyWith(items: list, notice: notice));
  }
}
