import 'package:tarklo/api/api.dart';

import 'doubts_logic.dart';

enum DoubtsLoad { loading, loaded, error }

/// What the open doubt is waiting on, for busy buttons.
enum DoubtAction { solve, withdraw, reply }

const _keep = Object();

class DoubtsState {
  const DoubtsState({
    this.status = DoubtsLoad.loading,
    this.doubts = const [],
    this.error,
    this.tab = DoubtsTab.open,
    this.selectedId,
    this.detailStatus = DoubtsLoad.loaded,
    this.detail,
    this.detailError,
    this.teachers = const {},
    this.busy,
    this.actionError,
    this.replied = 0,
  });

  final DoubtsLoad status;

  /// Every doubt of the student's, open and closed, newest activity first.
  final List<Doubt> doubts;
  final String? error;
  final DoubtsTab tab;
  final int? selectedId;

  final DoubtsLoad detailStatus;
  final DoubtDetail? detail;
  final String? detailError;

  /// Class id → teacher name, from the student's classes.
  final Map<int, String> teachers;

  final DoubtAction? busy;
  final String? actionError;

  /// Bumps after each reply that went through (the reply box clears and its button ticks).
  final int replied;

  List<Doubt> get visible => [...doubts.where((d) => inTab(d, tab))];

  int count(DoubtsTab t) => doubts.where((d) => inTab(d, t)).length;

  Doubt? get selected {
    for (final d in doubts) {
      if (d.id == selectedId) return d;
    }
    return detail?.id == selectedId ? detail : null;
  }

  DoubtsState copyWith({
    DoubtsLoad? status,
    List<Doubt>? doubts,
    Object? error = _keep,
    DoubtsTab? tab,
    Object? selectedId = _keep,
    DoubtsLoad? detailStatus,
    Object? detail = _keep,
    Object? detailError = _keep,
    Map<int, String>? teachers,
    Object? busy = _keep,
    Object? actionError = _keep,
    int? replied,
  }) => DoubtsState(
    status: status ?? this.status,
    doubts: doubts ?? this.doubts,
    error: error == _keep ? this.error : error as String?,
    tab: tab ?? this.tab,
    selectedId: selectedId == _keep ? this.selectedId : selectedId as int?,
    detailStatus: detailStatus ?? this.detailStatus,
    detail: detail == _keep ? this.detail : detail as DoubtDetail?,
    detailError: detailError == _keep ? this.detailError : detailError as String?,
    teachers: teachers ?? this.teachers,
    busy: busy == _keep ? this.busy : busy as DoubtAction?,
    actionError: actionError == _keep ? this.actionError : actionError as String?,
    replied: replied ?? this.replied,
  );
}
