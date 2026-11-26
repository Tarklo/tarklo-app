import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'classes_logic.dart';
import 'load_status.dart';

const saveAttendanceError = "Couldn't save attendance. Check your connection and try again.";

class AttendanceState {
  const AttendanceState({
    this.status = LoadStatus.loading,
    this.error,
    this.days = const [],
    this.selected = 0,
    this.sheetStatus = LoadStatus.loading,
    this.sheetError,
    this.sheet,
    this.notice,
  });

  /// The day list.
  final LoadStatus status;
  final String? error;

  /// Newest first; the first is today.
  final List<AttendanceDay> days;
  final int selected;

  /// The chosen day's register.
  final LoadStatus sheetStatus;
  final String? sheetError;

  /// As shown: the server's register with changes still on their way laid over it.
  final AttendanceSheet? sheet;

  /// A change that didn't go through (it has been rolled back).
  final String? notice;

  AttendanceDay? get day => selected < days.length ? days[selected] : null;

  AttendanceState copyWith({
    LoadStatus? status,
    String? error,
    List<AttendanceDay>? days,
    int? selected,
    LoadStatus? sheetStatus,
    String? sheetError,
    AttendanceSheet? sheet,
    bool clearSheet = false,
    String? notice,
    bool clearNotice = false,
  }) => AttendanceState(
    status: status ?? this.status,
    error: (status ?? this.status) == LoadStatus.error ? (error ?? this.error) : null,
    days: days ?? this.days,
    selected: selected ?? this.selected,
    sheetStatus: sheetStatus ?? this.sheetStatus,
    sheetError: (sheetStatus ?? this.sheetStatus) == LoadStatus.error ? (sheetError ?? this.sheetError) : null,
    sheet: clearSheet ? null : (sheet ?? this.sheet),
    notice: clearNotice ? null : (notice ?? this.notice),
  );
}

/// One class's register: the last few days, the chosen day's rows, and changes that save at once.
/// Each change shows straight away and rolls back with a notice if the server refuses it.
class AttendanceCubit extends Cubit<AttendanceState> {
  AttendanceCubit({required this.classId, TarkloApi? api, this.dayLimit = 3}) : _api = api ?? TarkloApi.instance, super(const AttendanceState());

  final int classId;
  final TarkloApi _api;

  /// How many days the session segment offers.
  final int dayLimit;

  /// The server's registers, by day.
  final Map<String, AttendanceSheet> _confirmed = {};

  /// Changes on their way, by day then student.
  final Map<String, Map<String, AttendanceStatus>> _pending = {};
  int _seq = 0;
  final Map<String, int> _appliedSeq = {};

  static String _key(DateTime d) => '${d.year}-${d.month}-${d.day}';

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading, clearNotice: true));
    try {
      final days = await _api.classes.attendanceDays(classId, limit: dayLimit);
      if (isClosed) return;
      if (days.isEmpty) {
        emit(state.copyWith(status: LoadStatus.loaded, days: const [], selected: 0, sheetStatus: LoadStatus.loaded, clearSheet: true));
        return;
      }
      emit(state.copyWith(status: LoadStatus.loaded, days: days, selected: 0));
      await _loadSheet(days.first.date);
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.error, error: "Couldn't load attendance. Check your connection and try again."));
    }
  }

  Future<void> select(int index) async {
    if (index < 0 || index >= state.days.length || index == state.selected) return;
    emit(state.copyWith(selected: index, clearNotice: true));
    await _loadSheet(state.days[index].date);
  }

  Future<void> retrySheet() async {
    final day = state.day;
    if (day != null) await _loadSheet(day.date, force: true);
  }

  Future<void> _loadSheet(DateTime date, {bool force = false}) async {
    final key = _key(date);
    final cached = _confirmed[key];
    if (cached != null && !force) {
      emit(state.copyWith(sheetStatus: LoadStatus.loaded, sheet: _shown(key)));
      return;
    }
    emit(state.copyWith(sheetStatus: LoadStatus.loading, clearSheet: true));
    try {
      final sheet = await _api.classes.getAttendance(classId, date: date);
      if (isClosed) return;
      _confirmed[key] = sheet;
      if (_isShowing(key)) emit(state.copyWith(sheetStatus: LoadStatus.loaded, sheet: _shown(key)));
    } catch (_) {
      if (isClosed || !_isShowing(key)) return;
      emit(state.copyWith(sheetStatus: LoadStatus.error, sheetError: "Couldn't load this day's register. Check your connection and try again."));
    }
  }

  /// Marks one student on the chosen day. Returns true once the server has it.
  Future<bool> mark(String studentId, AttendanceStatus status) async {
    final day = state.day;
    if (day == null) return false;
    final key = _key(day.date);
    if (_confirmed[key] == null) return false;
    (_pending[key] ??= {})[studentId] = status;
    _show(key, clearNotice: true);
    return _send(
      key,
      day.date,
      records: [AttendanceRecordInput(studentId: studentId, status: status)],
      undo: () {
        if (_pending[key]?[studentId] == status) _pending[key]!.remove(studentId);
      },
    );
  }

  /// Marks everyone still unmarked on the chosen day present. Returns true once the server has it.
  Future<bool> allPresent() async {
    final day = state.day;
    if (day == null) return false;
    final key = _key(day.date);
    final sheet = state.sheet;
    if (sheet == null) return false;
    final unmarked = [
      for (final r in sheet.rows)
        if (r.status == null) r.student.id,
    ];
    if (unmarked.isEmpty) return true;
    final pending = _pending[key] ??= {};
    for (final id in unmarked) {
      pending[id] = AttendanceStatus.present;
    }
    _show(key, clearNotice: true);
    return _send(
      key,
      day.date,
      allPresent: true,
      undo: () {
        for (final id in unmarked) {
          if (_pending[key]?[id] == AttendanceStatus.present) _pending[key]!.remove(id);
        }
      },
    );
  }

  Future<bool> _send(String key, DateTime date, {List<AttendanceRecordInput> records = const [], bool? allPresent, required void Function() undo}) async {
    final seq = ++_seq;
    try {
      final saved = await _api.classes.saveAttendance(classId, date: date, records: records, allPresent: allPresent);
      if (isClosed) return true;
      if (seq > (_appliedSeq[key] ?? 0)) {
        _appliedSeq[key] = seq;
        _confirmed[key] = saved;
      }
      // What this request carried is now on the server (newer changes stay laid over it).
      final pending = _pending[key];
      if (pending != null) {
        for (final r in records) {
          if (pending[r.studentId] == r.status) pending.remove(r.studentId);
        }
        if (allPresent == true) {
          for (final row in saved.rows) {
            if (row.status != null && pending[row.student.id] == row.status) pending.remove(row.student.id);
          }
        }
      }
      _show(key);
      return true;
    } catch (_) {
      if (isClosed) return false;
      undo();
      _show(key, notice: saveAttendanceError);
      return false;
    }
  }

  void dismissNotice() => emit(state.copyWith(clearNotice: true));

  bool _isShowing(String key) {
    final day = state.day;
    return day != null && _key(day.date) == key;
  }

  AttendanceSheet? _shown(String key) {
    final base = _confirmed[key];
    if (base == null) return null;
    return overlayAttendance(base, _pending[key] ?? const {});
  }

  void _show(String key, {String? notice, bool clearNotice = false}) {
    if (!_isShowing(key)) {
      if (notice != null) emit(state.copyWith(notice: notice));
      return;
    }
    emit(state.copyWith(sheetStatus: LoadStatus.loaded, sheet: _shown(key), notice: notice, clearNotice: clearNotice));
  }
}
