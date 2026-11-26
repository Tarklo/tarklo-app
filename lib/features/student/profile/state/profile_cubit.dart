import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import '../export/file_saver.dart';
import '../profile_fields.dart';

enum ProfileLoad { loading, ready, failed }

enum SaveStatus { idle, saving, saved, failed }

class FieldSave {
  const FieldSave(this.status, [this.error]);

  static const idle = FieldSave(SaveStatus.idle);

  final SaveStatus status;
  final String? error;
}

class ProfileState {
  const ProfileState({
    this.load = ProfileLoad.loading,
    this.error,
    this.settings = const UserSettings(),
    this.saves = const {},
    this.guardians = const [],
    this.guardiansFailed = false,
    this.adding = false,
    this.addError,
    this.removing = const {},
    this.removeErrors = const {},
    this.exporting = false,
    this.exportDone = false,
    this.exportedTo,
    this.exportError,
  });

  final ProfileLoad load;
  final String? error;
  final UserSettings settings;
  final Map<ProfileField, FieldSave> saves;

  final List<Guardian> guardians;
  final bool guardiansFailed;
  final bool adding;
  final String? addError;
  final Set<int> removing;
  final Map<int, String> removeErrors;

  final bool exporting;

  /// True for a moment after a download (the button's mint tick).
  final bool exportDone;

  /// Where the export went, shown on the button's success state.
  final String? exportedTo;
  final String? exportError;

  FieldSave saveOf(ProfileField f) => saves[f] ?? FieldSave.idle;

  ProfileState copyWith({
    ProfileLoad? load,
    String? Function()? error,
    UserSettings? settings,
    Map<ProfileField, FieldSave>? saves,
    List<Guardian>? guardians,
    bool? guardiansFailed,
    bool? adding,
    String? Function()? addError,
    Set<int>? removing,
    Map<int, String>? removeErrors,
    bool? exporting,
    bool? exportDone,
    String? Function()? exportedTo,
    String? Function()? exportError,
  }) => ProfileState(
    load: load ?? this.load,
    error: error == null ? this.error : error(),
    settings: settings ?? this.settings,
    saves: saves ?? this.saves,
    guardians: guardians ?? this.guardians,
    guardiansFailed: guardiansFailed ?? this.guardiansFailed,
    adding: adding ?? this.adding,
    addError: addError == null ? this.addError : addError(),
    removing: removing ?? this.removing,
    removeErrors: removeErrors ?? this.removeErrors,
    exporting: exporting ?? this.exporting,
    exportDone: exportDone ?? this.exportDone,
    exportedTo: exportedTo == null ? this.exportedTo : exportedTo(),
    exportError: exportError == null ? this.exportError : exportError(),
  );
}

/// Loads the student's settings and guardians. Every field saves on its own: the change shows
/// at once, then "Saved" (or an inline error that rolls just that field back).
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({TarkloApi? api, SaveFile? saveFile, this.savedFor = const Duration(milliseconds: 1600), DateTime Function()? clock})
    : _api = api ?? TarkloApi.instance,
      _saveFile = saveFile ?? saveDataFile,
      _clock = clock ?? DateTime.now,
      super(const ProfileState());

  final TarkloApi _api;
  final SaveFile _saveFile;
  final DateTime Function() _clock;
  final Duration savedFor;

  final Map<ProfileField, int> _seq = {};
  final Map<ProfileField, Timer> _savedTimers = {};
  final Set<ProfileField> _pending = {};
  Timer? _exportTimer;

  /// The last settings the server confirmed (what a failed save rolls back to).
  UserSettings _confirmed = const UserSettings();

  static const loadErrorText = "Couldn't load your settings. Check your connection and try again.";
  static const saveErrorText = "Couldn't save that. Check your connection and try again.";
  static const guardiansErrorText = "Couldn't load your family. Check your connection and try again.";
  static const addErrorText = "Couldn't add them. Check your connection and try again.";
  static const removeErrorText = "Couldn't remove them. Check your connection and try again.";
  static const exportErrorText = "Couldn't download your data. Check your connection and try again.";

  @override
  void emit(ProfileState state) {
    if (!isClosed) super.emit(state);
  }

  @override
  Future<void> close() {
    _exportTimer?.cancel();
    for (final t in _savedTimers.values) {
      t.cancel();
    }
    return super.close();
  }

  Future<void> start() async {
    emit(state.copyWith(load: ProfileLoad.loading, error: () => null));
    await Future.wait([_loadSettings(), _loadGuardians()]);
  }

  Future<void> _loadSettings() async {
    try {
      final s = await _api.settings.getSettings();
      _confirmed = s;
      emit(state.copyWith(load: ProfileLoad.ready, settings: s));
    } catch (e) {
      emit(state.copyWith(load: ProfileLoad.failed, error: () => _message(e, loadErrorText)));
    }
  }

  Future<void> _loadGuardians() async {
    try {
      final g = await _api.settings.listGuardians();
      emit(state.copyWith(guardians: g, guardiansFailed: false));
    } catch (_) {
      emit(state.copyWith(guardiansFailed: true));
    }
  }

  Future<void> retryGuardians() async {
    emit(state.copyWith(guardiansFailed: false));
    await _loadGuardians();
  }

  /// Shows [next] at once and saves [field] from it.
  Future<void> save(ProfileField field, UserSettings next) async {
    final seq = (_seq[field] ?? 0) + 1;
    _seq[field] = seq;
    _pending.add(field);
    _savedTimers.remove(field)?.cancel();
    emit(state.copyWith(settings: field.copy(next, state.settings), saves: {...state.saves, field: const FieldSave(SaveStatus.saving)}));
    try {
      final server = await _api.settings.updateSettings(field.patchFrom(state.settings));
      if (seq != _seq[field]) return;
      _pending.remove(field);
      _confirmed = field.copy(server, _confirmed);
      // Take the server's word for this field; keep anything still saving as the student set it.
      var shown = field.copy(server, state.settings);
      for (final f in _pending) {
        shown = f.copy(state.settings, shown);
      }
      emit(state.copyWith(settings: shown, saves: {...state.saves, field: const FieldSave(SaveStatus.saved)}));
      _savedTimers[field] = Timer(savedFor, () {
        _savedTimers.remove(field);
        if (state.saveOf(field).status == SaveStatus.saved) emit(state.copyWith(saves: {...state.saves, field: FieldSave.idle}));
      });
    } catch (e) {
      if (seq != _seq[field]) return;
      _pending.remove(field);
      emit(state.copyWith(settings: field.copy(_confirmed, state.settings), saves: {...state.saves, field: FieldSave(SaveStatus.failed, _message(e, saveErrorText))}));
    }
  }

  /// Clears a field's error once the student edits it again.
  void clearError(ProfileField field) {
    if (state.saveOf(field).status != SaveStatus.failed) return;
    emit(state.copyWith(saves: {...state.saves, field: FieldSave.idle}));
  }

  // ---- Family ----

  /// Adds a guardian and returns them (with the code they link with), or null if it failed.
  Future<Guardian?> addGuardian({required String name, required String relation, required String contact}) async {
    emit(state.copyWith(adding: true, addError: () => null));
    try {
      final g = await _api.settings.addGuardian(name: name.trim(), relation: relation.trim(), contact: contact.trim());
      emit(state.copyWith(adding: false, guardians: [...state.guardians, g]));
      return g;
    } catch (e) {
      emit(state.copyWith(adding: false, addError: () => _message(e, addErrorText)));
      return null;
    }
  }

  void clearAddError() {
    if (state.addError != null) emit(state.copyWith(addError: () => null));
  }

  Future<bool> removeGuardian(int id) async {
    emit(state.copyWith(removing: {...state.removing, id}, removeErrors: {...state.removeErrors}..remove(id)));
    try {
      await _api.settings.removeGuardian(id);
      emit(state.copyWith(removing: {...state.removing}..remove(id), guardians: [...state.guardians.where((g) => g.id != id)]));
      return true;
    } catch (e) {
      emit(state.copyWith(removing: {...state.removing}..remove(id), removeErrors: {...state.removeErrors, id: _message(e, removeErrorText)}));
      return false;
    }
  }

  // ---- Account ----

  /// Downloads `/me/export` and saves it as a JSON file.
  Future<void> exportData() async {
    if (state.exporting) return;
    _exportTimer?.cancel();
    emit(state.copyWith(exporting: true, exportDone: false, exportError: () => null, exportedTo: () => null));
    try {
      final bytes = await _api.settings.exportData();
      final where = await _saveFile(bytes, exportFileName(_clock()), 'application/json');
      emit(state.copyWith(exporting: false, exportDone: true, exportedTo: () => where));
      _exportTimer = Timer(savedFor, () => emit(state.copyWith(exportDone: false)));
    } catch (e) {
      emit(state.copyWith(exporting: false, exportError: () => _message(e, exportErrorText)));
    }
  }

  static String _message(Object e, String fallback) {
    if (e is ApiException && e.statusCode != null && e.statusCode! >= 400 && e.statusCode! < 500 && e.message.trim().isNotEmpty) return e.message;
    return fallback;
  }
}
