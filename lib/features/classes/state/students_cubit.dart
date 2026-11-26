import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'classes_logic.dart';
import 'load_status.dart';

class StudentsState {
  const StudentsState({this.status = LoadStatus.loading, this.students = const [], this.query = '', this.error, this.notice});

  final LoadStatus status;

  /// By roll number.
  final List<ClassStudent> students;
  final String query;
  final String? error;
  final String? notice;

  List<ClassStudent> get visible => filterStudents(students, query);

  StudentsState copyWith({LoadStatus? status, List<ClassStudent>? students, String? query, String? error, String? notice, bool clearNotice = false}) => StudentsState(
    status: status ?? this.status,
    students: students ?? this.students,
    query: query ?? this.query,
    error: (status ?? this.status) == LoadStatus.error ? (error ?? this.error) : null,
    notice: clearNotice ? null : (notice ?? this.notice),
  );
}

/// One class's students: the table, search, and Remove from class (with Undo).
class StudentsCubit extends Cubit<StudentsState> {
  StudentsCubit({required this.classId, TarkloApi? api, this.onRemoved, Duration undoWindow = const Duration(seconds: 6)})
    : _api = api ?? TarkloApi.instance,
      _undo = UndoQueue(window: undoWindow),
      super(const StudentsState());

  final int classId;
  final TarkloApi _api;
  final UndoQueue _undo;

  /// Called once a removal has reached the server (to refresh the class's counts).
  final void Function()? onRemoved;
  final Map<String, (ClassStudent, int)> _removed = {};

  Future<void> load({bool silent = false}) async {
    if (!silent) emit(state.copyWith(status: LoadStatus.loading, clearNotice: true));
    try {
      final students = await _api.classes.listStudents(classId);
      if (!isClosed) emit(state.copyWith(status: LoadStatus.loaded, students: students.where((s) => !_undo.isPending(s.student.id)).toList()));
    } catch (_) {
      if (isClosed || silent) return;
      emit(state.copyWith(status: LoadStatus.error, error: "Couldn't load the students. Check your connection and try again."));
    }
  }

  void search(String query) => emit(state.copyWith(query: query));

  void remove(String studentId) {
    final index = state.students.indexWhere((s) => s.student.id == studentId);
    if (index < 0) return;
    _removed[studentId] = (state.students[index], index);
    emit(state.copyWith(students: [...state.students]..removeAt(index), clearNotice: true));
    _undo.schedule(studentId, () async {
      try {
        await _api.classes.removeStudent(classId, studentId);
        _removed.remove(studentId);
        onRemoved?.call();
      } catch (_) {
        _restore(studentId, notice: "Couldn't remove the student. Check your connection and try again.");
      }
    });
  }

  void undoRemove(String studentId) {
    if (_undo.cancel(studentId)) _restore(studentId);
  }

  void dismissNotice() => emit(state.copyWith(clearNotice: true));

  @override
  Future<void> close() {
    _undo.flush();
    return super.close();
  }

  void _restore(String studentId, {String? notice}) {
    final removed = _removed.remove(studentId);
    if (removed == null || isClosed) return;
    final list = [...state.students]..insert(removed.$2.clamp(0, state.students.length), removed.$1);
    emit(state.copyWith(students: list, notice: notice));
  }
}
