import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import '../progress_logic.dart';

enum ProgressLoad { loading, ready, failed }

enum SaveStatus { idle, saving, saved, failed }

class ProgressState {
  const ProgressState({
    this.load = ProgressLoad.loading,
    this.error,
    this.classId,
    this.classes = const [],
    this.progress,
    this.switching = false,
    this.switchError,
    this.settings,
    this.settingsFailed = false,
    this.guardians,
    this.goal,
    this.goalSave = SaveStatus.idle,
    this.goalError,
    this.familySave = SaveStatus.idle,
    this.familyError,
  });

  final ProgressLoad load;
  final String? error;

  /// The subject filter; null = all subjects.
  final int? classId;

  /// Every class the student is in (kept from the first load, so filtering never hides tabs).
  final List<ClassRef> classes;

  /// What is on screen. While [switching] it is the previous filter's numbers.
  final StudentProgress? progress;
  final bool switching;
  final String? switchError;

  final UserSettings? settings;
  final bool settingsFailed;

  /// Null until loaded (or when they couldn't load; the family box then just links to Profile).
  final List<Guardian>? guardians;

  /// The goal as shown (moves at once with the stepper; saved shortly after).
  final int? goal;
  final SaveStatus goalSave;
  final String? goalError;

  final SaveStatus familySave;
  final String? familyError;

  bool get weeklySummary => settings?.family.weeklySummary ?? false;

  /// The route for the current filter.
  String get route => classId == null ? '/student/progress' : '/student/progress?class=$classId';

  ProgressState copyWith({
    ProgressLoad? load,
    String? Function()? error,
    int? Function()? classId,
    List<ClassRef>? classes,
    StudentProgress? progress,
    bool? switching,
    String? Function()? switchError,
    UserSettings? settings,
    bool? settingsFailed,
    List<Guardian>? guardians,
    int? Function()? goal,
    SaveStatus? goalSave,
    String? Function()? goalError,
    SaveStatus? familySave,
    String? Function()? familyError,
  }) => ProgressState(
    load: load ?? this.load,
    error: error == null ? this.error : error(),
    classId: classId == null ? this.classId : classId(),
    classes: classes ?? this.classes,
    progress: progress ?? this.progress,
    switching: switching ?? this.switching,
    switchError: switchError == null ? this.switchError : switchError(),
    settings: settings ?? this.settings,
    settingsFailed: settingsFailed ?? this.settingsFailed,
    guardians: guardians ?? this.guardians,
    goal: goal == null ? this.goal : goal(),
    goalSave: goalSave ?? this.goalSave,
    goalError: goalError == null ? this.goalError : goalError(),
    familySave: familySave ?? this.familySave,
    familyError: familyError == null ? this.familyError : familyError(),
  );
}

/// Loads `/me/progress` for the chosen subject plus the student's settings (goal and family
/// summary) and guardians. The goal and the weekly summary save straight away with inline
/// "Saved" feedback, rolling back with an inline error if the save fails.
class ProgressCubit extends Cubit<ProgressState> {
  ProgressCubit({TarkloApi? api, this.saveDelay = const Duration(milliseconds: 600), this.savedFor = const Duration(milliseconds: 1600)})
    : _api = api ?? TarkloApi.instance,
      super(const ProgressState());

  final TarkloApi _api;

  /// How long the goal stepper waits for more taps before saving.
  final Duration saveDelay;

  /// How long "Saved" stays before fading.
  final Duration savedFor;

  final Map<int?, StudentProgress> _cache = {};
  int _token = 0;
  Timer? _goalTimer, _goalSavedTimer, _familySavedTimer;
  int? _savedGoal;
  int _goalSeq = 0, _familySeq = 0;

  static const loadErrorText = "Couldn't load your progress. Check your connection and try again.";
  static const goalErrorText = "Couldn't save your goal. Check your connection and try again.";
  static const familyErrorText = "Couldn't save that. Check your connection and try again.";

  @override
  void emit(ProgressState state) {
    if (!isClosed) super.emit(state);
  }

  @override
  Future<void> close() {
    _goalTimer?.cancel();
    _goalSavedTimer?.cancel();
    _familySavedTimer?.cancel();
    return super.close();
  }

  Future<void> start({int? classId}) async {
    emit(state.copyWith(load: ProgressLoad.loading, error: () => null, classId: () => classId));
    await Future.wait([_loadProgress(first: true), _loadSettings(), _loadGuardians()]);
  }

  Future<void> retry() => start(classId: state.classId);

  /// The subject filter (from the route).
  Future<void> selectClass(int? classId) async {
    if (classId == state.classId && state.load != ProgressLoad.failed) return;
    if (state.load != ProgressLoad.ready) return start(classId: classId);
    final cached = _cache[classId];
    if (cached != null) {
      _token++;
      emit(state.copyWith(classId: () => classId, progress: cached, switching: false, switchError: () => null));
      return;
    }
    emit(state.copyWith(classId: () => classId, switching: true, switchError: () => null));
    await _loadProgress(first: false);
  }

  Future<void> retrySwitch() async {
    emit(state.copyWith(switching: true, switchError: () => null));
    await _loadProgress(first: false);
  }

  Future<void> _loadProgress({required bool first}) async {
    final token = ++_token;
    final classId = state.classId;
    try {
      final p = await _api.reports.myProgress(classId: classId);
      if (token != _token) return;
      _cache[classId] = p;
      final classes = p.classes.isNotEmpty ? p.classes : state.classes;
      emit(
        state.copyWith(
          load: ProgressLoad.ready,
          error: () => null,
          progress: p,
          classes: classId == null || state.classes.isEmpty ? classes : state.classes,
          switching: false,
          switchError: () => null,
          goal: state.settings == null && state.goal == null ? () => p.goal?.targetPercent : null,
        ),
      );
      _savedGoal ??= state.goal;
    } catch (e) {
      if (token != _token) return;
      final msg = _message(e, loadErrorText);
      if (first || state.progress == null) {
        emit(state.copyWith(load: ProgressLoad.failed, error: () => msg, switching: false));
      } else {
        emit(state.copyWith(switching: false, switchError: () => msg));
      }
    }
  }

  Future<void> _loadSettings() async {
    try {
      final s = await _api.settings.getSettings();
      _savedGoal = s.goal?.targetPercent;
      emit(state.copyWith(settings: s, settingsFailed: false, goal: () => s.goal?.targetPercent));
    } catch (_) {
      emit(state.copyWith(settingsFailed: true));
    }
  }

  Future<void> retrySettings() async {
    emit(state.copyWith(settingsFailed: false));
    await _loadSettings();
  }

  Future<void> _loadGuardians() async {
    try {
      final g = await _api.settings.listGuardians();
      emit(state.copyWith(guardians: g));
    } catch (_) {
      // Optional detail: the family box still links to Profile → Family.
    }
  }

  // ---- Goal ----

  /// Sets the goal on screen at once and saves it after [saveDelay] (more taps restart the wait).
  void setGoal(int target) {
    final t = target.clamp(goalMin, goalMax);
    _goalTimer?.cancel();
    _goalSavedTimer?.cancel();
    emit(state.copyWith(goal: () => t, goalSave: SaveStatus.saving, goalError: () => null));
    if (saveDelay == Duration.zero) {
      _saveGoal();
    } else {
      _goalTimer = Timer(saveDelay, _saveGoal);
    }
  }

  /// Starts a goal a little above where the student is.
  void startGoal() => setGoal(suggestedGoal(state.progress?.average));

  Future<void> removeGoal() async {
    _goalTimer?.cancel();
    final before = _savedGoal;
    final seq = ++_goalSeq;
    emit(state.copyWith(goal: () => null, goalSave: SaveStatus.saving, goalError: () => null));
    try {
      final s = await _api.settings.updateSettings(const UserSettingsPatch(clearGoal: true));
      if (seq != _goalSeq) return;
      _savedGoal = null;
      emit(state.copyWith(settings: s, goalSave: SaveStatus.idle));
    } catch (e) {
      if (seq != _goalSeq) return;
      emit(state.copyWith(goal: () => before, goalSave: SaveStatus.failed, goalError: () => _message(e, goalErrorText)));
    }
  }

  Future<void> _saveGoal() async {
    final target = state.goal;
    if (target == null) return;
    final seq = ++_goalSeq;
    try {
      final s = await _api.settings.updateSettings(UserSettingsPatch(goal: StudyGoal(targetPercent: target)));
      if (seq != _goalSeq) return;
      _savedGoal = target;
      emit(state.copyWith(settings: s, goalSave: SaveStatus.saved));
      _goalSavedTimer = Timer(savedFor, () {
        if (state.goalSave == SaveStatus.saved) emit(state.copyWith(goalSave: SaveStatus.idle));
      });
    } catch (e) {
      if (seq != _goalSeq) return;
      emit(state.copyWith(goal: () => _savedGoal, goalSave: SaveStatus.failed, goalError: () => _message(e, goalErrorText)));
    }
  }

  // ---- Weekly summary to family ----

  Future<void> setWeeklySummary(bool on) async {
    final settings = state.settings;
    if (settings == null) return;
    final before = settings.family.weeklySummary;
    final seq = ++_familySeq;
    _familySavedTimer?.cancel();
    emit(
      state.copyWith(
        settings: settings.copyWith(family: FamilySettings(weeklySummary: on)),
        familySave: SaveStatus.saving,
        familyError: () => null,
      ),
    );
    try {
      final s = await _api.settings.updateSettings(UserSettingsPatch(family: FamilySettings(weeklySummary: on)));
      if (seq != _familySeq) return;
      emit(state.copyWith(settings: s, familySave: SaveStatus.saved));
      _familySavedTimer = Timer(savedFor, () {
        if (state.familySave == SaveStatus.saved) emit(state.copyWith(familySave: SaveStatus.idle));
      });
    } catch (e) {
      if (seq != _familySeq) return;
      emit(
        state.copyWith(
          settings: state.settings!.copyWith(family: FamilySettings(weeklySummary: before)),
          familySave: SaveStatus.failed,
          familyError: () => _message(e, familyErrorText),
        ),
      );
    }
  }

  static String _message(Object e, String fallback) {
    if (e is ApiException && e.statusCode != null && e.statusCode! >= 400 && e.statusCode! < 500 && e.message.trim().isNotEmpty) return e.message;
    return fallback;
  }
}
