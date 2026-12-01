import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'load_status.dart';

String get loadClassesError => t.classes.errors.loadClasses;

class ClassesState {
  const ClassesState({this.status = LoadStatus.loading, this.classes = const [], this.error, this.notice});

  final LoadStatus status;
  final List<ClassSummary> classes;

  /// Why the list didn't load.
  final String? error;

  /// An inline message after a change that didn't go through.
  final String? notice;

  ClassSummary? byId(int? id) {
    if (id == null) return null;
    for (final c in classes) {
      if (c.id == id) return c;
    }
    return null;
  }

  ClassesState copyWith({LoadStatus? status, List<ClassSummary>? classes, String? error, String? notice, bool clearNotice = false}) => ClassesState(
    status: status ?? this.status,
    classes: classes ?? this.classes,
    error: (status ?? this.status) == LoadStatus.error ? (error ?? this.error) : null,
    notice: clearNotice ? null : (notice ?? this.notice),
  );
}

/// The teacher's classes: the card row, the chosen class header, new/edit/archive/delete and join codes.
class ClassesCubit extends Cubit<ClassesState> {
  ClassesCubit({TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const ClassesState());

  final TarkloApi _api;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading, clearNotice: true));
    try {
      final classes = await _api.classes.listClasses();
      if (!isClosed) emit(state.copyWith(status: LoadStatus.loaded, classes: classes));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.error, error: loadClassesError));
    }
  }

  /// Re-reads one class's counts (after marking, removing a student…). Quiet on failure.
  Future<void> refreshClass(int classId) async {
    try {
      final fresh = await _api.classes.getClass(classId);
      _replace(fresh);
    } catch (_) {}
  }

  /// Throws [ApiException] so the form can show the message under its field.
  Future<ClassSummary> createClass({required String name, String? subject, List<String>? tags}) async {
    final created = await _api.classes.createClass(name: name, subject: subject, tags: tags);
    if (!isClosed) emit(state.copyWith(status: LoadStatus.loaded, classes: [...state.classes, created], clearNotice: true));
    return created;
  }

  /// Throws [ApiException].
  Future<ClassSummary> updateClass(int classId, ClassPatch patch) async {
    final updated = await _api.classes.updateClass(classId, patch);
    _replace(updated);
    return updated;
  }

  /// Takes the class off the list straight away; [undoArchive] puts it back.
  Future<void> archive(int classId) async {
    final index = state.classes.indexWhere((c) => c.id == classId);
    if (index < 0) return;
    final klass = state.classes[index];
    emit(state.copyWith(classes: [...state.classes]..removeAt(index), clearNotice: true));
    try {
      await _api.classes.updateClass(classId, const ClassPatch(archived: true));
    } catch (_) {
      if (isClosed) return;
      _insert(klass, index);
      emit(state.copyWith(notice: t.classes.errors.archive(name: klass.name)));
    }
  }

  Future<void> undoArchive(ClassSummary klass, int index) async {
    _insert(klass, index);
    try {
      final restored = await _api.classes.updateClass(klass.id, const ClassPatch(archived: false));
      _replace(restored);
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          classes: state.classes.where((c) => c.id != klass.id).toList(),
          notice: t.classes.errors.restore(name: klass.name),
        ),
      );
    }
  }

  /// Owner only. Returns false (with an inline notice) when it fails.
  Future<bool> deleteClass(int classId) async {
    final klass = state.byId(classId);
    try {
      await _api.classes.deleteClass(classId);
      if (!isClosed) emit(state.copyWith(classes: state.classes.where((c) => c.id != classId).toList(), clearNotice: true));
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(notice: klass == null ? t.classes.errors.deleteUnnamed : t.classes.errors.delete(name: klass.name)));
      return false;
    }
  }

  /// Makes a new join code; the old one stops working. Throws [ApiException].
  Future<String> newJoinCode(int classId) async {
    final code = await _api.classes.regenerateJoinCode(classId);
    final klass = state.byId(classId);
    if (klass != null) _replace(klass.copyWith(joinCode: code));
    return code;
  }

  void dismissNotice() => emit(state.copyWith(clearNotice: true));

  void _replace(ClassSummary fresh) {
    if (isClosed) return;
    emit(state.copyWith(classes: [for (final c in state.classes) c.id == fresh.id ? fresh : c]));
  }

  void _insert(ClassSummary klass, int index) {
    if (isClosed) return;
    final list = state.classes.where((c) => c.id != klass.id).toList()..insert(index.clamp(0, state.classes.length), klass);
    emit(state.copyWith(classes: list));
  }
}
