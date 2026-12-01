import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/profile/export/file_saver.dart';
import 'package:tarklo/features/student/profile/profile_fields.dart' show exportFileName;
import 'package:tarklo/features/student/profile/state/profile_cubit.dart' show FieldSave, SaveStatus;
import 'package:tarklo/i18n/app_locale.dart';

import '../teacher_profile_fields.dart';

enum TeacherProfileLoad { loading, ready, failed }

enum PasswordLink { idle, sending, sent, failed }

class TeacherProfileState {
  const TeacherProfileState({
    this.load = TeacherProfileLoad.loading,
    this.error,
    this.settings = const UserSettings(),
    this.subjects = const [],
    this.saves = const {},
    this.passwordLink = PasswordLink.idle,
    this.exporting = false,
    this.exportDone = false,
    this.exportError,
  });

  final TeacherProfileLoad load;
  final String? error;
  final UserSettings settings;
  final List<String> subjects;

  /// By [TeacherField.id]; subjects save under [TeacherProfileCubit.subjectsId].
  final Map<String, FieldSave> saves;
  final PasswordLink passwordLink;
  final bool exporting;

  /// True for a moment after a download (the button's mint tick).
  final bool exportDone;
  final String? exportError;

  FieldSave saveOf(TeacherField f) => saves[f.id] ?? FieldSave.idle;
  FieldSave get subjectsSave => saves[TeacherProfileCubit.subjectsId] ?? FieldSave.idle;

  TeacherProfileState copyWith({
    TeacherProfileLoad? load,
    String? Function()? error,
    UserSettings? settings,
    List<String>? subjects,
    Map<String, FieldSave>? saves,
    PasswordLink? passwordLink,
    bool? exporting,
    bool? exportDone,
    String? Function()? exportError,
  }) => TeacherProfileState(
    load: load ?? this.load,
    error: error == null ? this.error : error(),
    settings: settings ?? this.settings,
    subjects: subjects ?? this.subjects,
    saves: saves ?? this.saves,
    passwordLink: passwordLink ?? this.passwordLink,
    exporting: exporting ?? this.exporting,
    exportDone: exportDone ?? this.exportDone,
    exportError: exportError == null ? this.exportError : exportError(),
  );
}

/// Loads the teacher's settings. Every field saves on its own: the change shows at once, then
/// "Saved" (or an inline error that rolls just that field back).
class TeacherProfileCubit extends Cubit<TeacherProfileState> {
  TeacherProfileCubit({
    TarkloApi? api,
    SaveFile? saveFile,
    this.userId = '',
    List<String> subjects = const [],
    this.savedFor = const Duration(milliseconds: 1600),
    DateTime Function()? clock,
    Future<void> Function(String email)? sendPasswordLinkTo,
  }) : _api = api ?? TarkloApi.instance,
       _saveFile = saveFile ?? saveDataFile,
       _clock = clock ?? DateTime.now,
       _sendLink = sendPasswordLinkTo,
       _confirmedSubjects = subjects,
       super(TeacherProfileState(subjects: subjects));

  static const subjectsId = 'subjects';

  final TarkloApi _api;
  final SaveFile _saveFile;
  final DateTime Function() _clock;
  final Future<void> Function(String email)? _sendLink;
  final Duration savedFor;

  /// The signed-in teacher's id, for saving subjects.
  final String userId;

  final Map<String, int> _seq = {};
  final Map<String, Timer> _savedTimers = {};
  final Map<String, TeacherField> _pending = {};
  Timer? _exportTimer;
  Timer? _linkTimer;

  /// The last settings the server confirmed (what a failed save rolls back to).
  UserSettings _confirmed = const UserSettings();

  @override
  void emit(TeacherProfileState state) {
    if (!isClosed) super.emit(state);
  }

  @override
  Future<void> close() {
    _exportTimer?.cancel();
    _linkTimer?.cancel();
    for (final t in _savedTimers.values) {
      t.cancel();
    }
    return super.close();
  }

  Future<void> start() async {
    emit(state.copyWith(load: TeacherProfileLoad.loading, error: () => null));
    try {
      final s = await _api.settings.getSettings();
      _confirmed = s;
      emit(state.copyWith(load: TeacherProfileLoad.ready, settings: s));
    } catch (e) {
      emit(state.copyWith(load: TeacherProfileLoad.failed, error: () => _message(e, t.teacherProfile.page.loadError)));
    }
  }

  /// Shows [next] at once and saves [field] from it.
  Future<void> save(TeacherField field, UserSettings next) async {
    final id = field.id;
    final seq = (_seq[id] ?? 0) + 1;
    _seq[id] = seq;
    _pending[id] = field;
    _savedTimers.remove(id)?.cancel();
    emit(state.copyWith(settings: field.copy(next, state.settings), saves: {...state.saves, id: const FieldSave(SaveStatus.saving)}));
    try {
      final server = await _api.settings.updateSettings(field.patchFrom(state.settings));
      if (seq != _seq[id]) return;
      _pending.remove(id);
      _confirmed = field.copy(server, _confirmed);
      // Take the server's word for this field; keep anything still saving as the teacher set it.
      var shown = field.copy(server, state.settings);
      for (final f in _pending.values) {
        shown = f.copy(state.settings, shown);
      }
      emit(state.copyWith(settings: shown, saves: {...state.saves, id: const FieldSave(SaveStatus.saved)}));
      _fadeSaved(id);
    } catch (e) {
      if (seq != _seq[id]) return;
      _pending.remove(id);
      emit(
        state.copyWith(settings: field.copy(_confirmed, state.settings), saves: {...state.saves, id: FieldSave(SaveStatus.failed, _message(e, t.teacherProfile.page.saveError))}),
      );
    }
  }

  void _fadeSaved(String id) {
    _savedTimers[id] = Timer(savedFor, () {
      _savedTimers.remove(id);
      if (state.saves[id]?.status == SaveStatus.saved) emit(state.copyWith(saves: {...state.saves, id: FieldSave.idle}));
    });
  }

  /// Clears a field's error once the teacher edits it again.
  void clearError(TeacherField field) {
    if (state.saveOf(field).status != SaveStatus.failed) return;
    emit(state.copyWith(saves: {...state.saves, field.id: FieldSave.idle}));
  }

  // ---- Subjects (on the teacher profile, not in the settings) ----

  Future<void> addSubject(String subject) {
    final s = subject.trim();
    if (s.isEmpty || state.subjects.any((x) => x.toLowerCase() == s.toLowerCase())) return Future.value();
    return _saveSubjects([...state.subjects, s]);
  }

  Future<void> removeSubject(int index) {
    if (index < 0 || index >= state.subjects.length) return Future.value();
    return _saveSubjects([...state.subjects]..removeAt(index));
  }

  /// The subjects the server last confirmed (what a failed save rolls back to).
  List<String> _confirmedSubjects;

  Future<void> _saveSubjects(List<String> next) async {
    final seq = (_seq[subjectsId] ?? 0) + 1;
    _seq[subjectsId] = seq;
    _savedTimers.remove(subjectsId)?.cancel();
    emit(state.copyWith(subjects: next, saves: {...state.saves, subjectsId: const FieldSave(SaveStatus.saving)}));
    try {
      final server = await _api.settings.saveTeacherSubjects(userId, next);
      if (seq != _seq[subjectsId]) return;
      _confirmedSubjects = server;
      emit(state.copyWith(subjects: server, saves: {...state.saves, subjectsId: const FieldSave(SaveStatus.saved)}));
      _fadeSaved(subjectsId);
    } catch (e) {
      if (seq != _seq[subjectsId]) return;
      emit(state.copyWith(subjects: _confirmedSubjects, saves: {...state.saves, subjectsId: FieldSave(SaveStatus.failed, _message(e, t.teacherProfile.page.saveError))}));
    }
  }

  // ---- Account ----

  /// Emails the teacher a link to set a password (the same link as "Forgot password").
  Future<void> sendPasswordLink(String email) async {
    if (state.passwordLink == PasswordLink.sending || email.trim().isEmpty) return;
    _linkTimer?.cancel();
    emit(state.copyWith(passwordLink: PasswordLink.sending));
    try {
      await (_sendLink?.call(email) ?? _api.auth.forgotPassword(email));
      emit(state.copyWith(passwordLink: PasswordLink.sent));
      _linkTimer = Timer(savedFor * 3, () => emit(state.copyWith(passwordLink: PasswordLink.idle)));
    } catch (_) {
      emit(state.copyWith(passwordLink: PasswordLink.failed));
    }
  }

  /// Downloads `/me/export` and saves it as a JSON file.
  Future<void> exportData() async {
    if (state.exporting) return;
    _exportTimer?.cancel();
    emit(state.copyWith(exporting: true, exportDone: false, exportError: () => null));
    try {
      final bytes = await _api.settings.exportData();
      await _saveFile(bytes, exportFileName(_clock()), 'application/json');
      emit(state.copyWith(exporting: false, exportDone: true));
      _exportTimer = Timer(savedFor, () => emit(state.copyWith(exportDone: false)));
    } catch (e) {
      emit(state.copyWith(exporting: false, exportError: () => _message(e, t.teacherProfile.data.downloadError)));
    }
  }

  static String _message(Object e, String fallback) {
    if (e is ApiException && e.statusCode != null && e.statusCode! >= 400 && e.statusCode! < 500 && e.message.trim().isNotEmpty) return e.message;
    return fallback;
  }
}
