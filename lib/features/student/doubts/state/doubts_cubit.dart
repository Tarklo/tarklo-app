import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'doubts_logic.dart';
import 'doubts_state.dart';

const doubtsLoadError = "Couldn't load your doubts. Check your connection and try again.";
const doubtLoadError = "Couldn't open this doubt. Check your connection and try again.";
const doubtMissing = "This doubt isn't here any more.";
const solveError = "Couldn't mark it as solved. Check your connection and try again.";
const withdrawError = "Couldn't withdraw the doubt. Check your connection and try again.";
const replyError = "Couldn't send your reply. Check your connection and try again.";

/// My doubts: the student's doubts in two lists (open and solved) and the open thread.
class DoubtsCubit extends Cubit<DoubtsState> {
  DoubtsCubit({TarkloApi? api}) : api = api ?? TarkloApi.instance, super(const DoubtsState());

  final TarkloApi api;

  int _view = 0;
  int _temp = -1;

  /// Loads every doubt and the student's teachers, then opens [doubtId] (or the first in the tab).
  Future<void> load({int? doubtId, String? tab}) async {
    emit(state.copyWith(status: DoubtsLoad.loading, error: null));
    _loadTeachers();
    try {
      final doubts = sortDoubts(await api.doubts.myDoubts());
      if (isClosed) return;
      emit(state.copyWith(status: DoubtsLoad.loaded, doubts: doubts));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(status: DoubtsLoad.error, error: doubtsLoadError));
      return;
    }
    await sync(doubtId: doubtId, tab: tab);
  }

  Future<void> _loadTeachers() async {
    try {
      final classes = await api.classes.listClasses();
      if (isClosed) return;
      emit(state.copyWith(teachers: {for (final c in classes) c.id: c.teacherName}));
    } catch (_) {
      // Names fall back to whoever replied, or "your teacher".
    }
  }

  /// Follows the URL: [tab] if given, else the tab [doubtId] is in; [doubtId] if given, else the
  /// first doubt in the tab.
  Future<void> sync({int? doubtId, String? tab}) async {
    final asked = doubtId == null ? null : state.doubts.where((d) => d.id == doubtId).firstOrNull;
    final t = DoubtsTab.fromWire(tab) ?? (asked == null ? state.tab : DoubtsTab.of(asked));
    final first = state.doubts.where((d) => inTab(d, t)).firstOrNull;
    final id = doubtId ?? (state.selectedId != null && state.doubts.any((d) => d.id == state.selectedId && inTab(d, t)) ? state.selectedId : first?.id);
    emit(state.copyWith(tab: t));
    await select(id);
  }

  /// Switches list. The open doubt stays if it is in the new list, else the first one opens.
  Future<void> selectTab(DoubtsTab tab) async {
    if (tab == state.tab) return;
    final keep = state.selected != null && inTab(state.selected!, tab);
    emit(state.copyWith(tab: tab));
    if (!keep) await select(state.visible.firstOrNull?.id);
  }

  Future<void> select(int? id, {bool force = false}) async {
    if (!force && id == state.selectedId && state.detail?.id == id && state.detailStatus == DoubtsLoad.loaded) return;
    final view = ++_view;
    if (id == null) {
      emit(state.copyWith(selectedId: null, detail: null, detailStatus: DoubtsLoad.loaded, detailError: null, actionError: null, busy: null));
      return;
    }
    emit(state.copyWith(selectedId: id, detail: null, detailStatus: DoubtsLoad.loading, detailError: null, actionError: null, busy: null));
    try {
      final detail = await api.doubts.getDoubt(id);
      if (isClosed || view != _view) return;
      emit(
        state.copyWith(
          detail: detail,
          detailStatus: DoubtsLoad.loaded,
          doubts: _replace(doubtWith(detail, status: detail.status, lastMessageAt: detail.lastMessageAt, messages: detail.messages)),
        ),
      );
    } catch (e) {
      if (isClosed || view != _view) return;
      emit(state.copyWith(detailStatus: DoubtsLoad.error, detailError: e is ApiException && e.statusCode == 404 ? doubtMissing : doubtLoadError));
    }
  }

  /// "Thanks, got it": solved at once; put back if the server says no.
  Future<void> solve() => _close(DoubtStatus.solved, DoubtAction.solve, (id) => api.doubts.solve(id), solveError);

  /// Only before a teacher replies.
  Future<void> withdraw() async {
    final d = state.detail;
    if (d == null || !canWithdraw(d, d.thread)) return;
    await _close(DoubtStatus.withdrawn, DoubtAction.withdraw, (id) => api.doubts.withdraw(id), withdrawError);
  }

  Future<void> _close(DoubtStatus to, DoubtAction action, Future<void> Function(int id) call, String error) async {
    final d = state.detail;
    if (d == null || state.busy != null) return;
    final before = d.status;
    emit(
      state.copyWith(
        busy: action,
        actionError: null,
        detail: detailWith(d, status: to),
        doubts: _replace(doubtWith(d, status: to)),
      ),
    );
    try {
      await call(d.id);
      if (isClosed) return;
      emit(state.copyWith(busy: null));
    } catch (_) {
      if (isClosed) return;
      final now = state.detail;
      emit(
        state.copyWith(
          busy: null,
          actionError: error,
          detail: now?.id == d.id ? detailWith(now!, status: before) : now,
          doubts: _replace(doubtWith(d, status: before)),
        ),
      );
    }
  }

  /// Sends a follow-up. On an answered doubt it opens it again for the teacher. Returns false
  /// when it didn't go, so the box keeps the text.
  Future<bool> reply(String raw) async {
    final text = raw.trim();
    final d = state.detail;
    if (text.isEmpty || d == null || state.busy != null) return false;
    final before = d;
    final mine = DoubtMessage(id: _temp--, author: d.student, role: AuthorRole.student, text: text, createdAt: DateTime.now());
    final status = d.status == DoubtStatus.answered || d.status == DoubtStatus.inClass ? DoubtStatus.open : d.status;
    final optimistic = detailWith(d, status: status, thread: [...d.thread, mine]);
    emit(
      state.copyWith(
        busy: DoubtAction.reply,
        actionError: null,
        detail: optimistic,
        doubts: _replace(doubtWith(optimistic, status: status)),
      ),
    );
    try {
      await api.doubts.sendMessage(d.id, text);
      if (isClosed) return true;
      emit(state.copyWith(busy: null, replied: state.replied + 1));
      // Reconcile with the server's thread and status.
      try {
        final fresh = await api.doubts.getDoubt(d.id);
        if (isClosed || state.selectedId != d.id) return true;
        emit(
          state.copyWith(
            detail: fresh,
            doubts: _replace(doubtWith(fresh, status: fresh.status)),
          ),
        );
      } catch (_) {
        // The reply went; the next open shows the server's copy.
      }
      return true;
    } catch (_) {
      if (isClosed) return false;
      final now = state.detail;
      emit(
        state.copyWith(
          busy: null,
          actionError: replyError,
          detail: now?.id == d.id ? before : now,
          doubts: _replace(doubtWith(before, status: before.status, lastMessageAt: before.lastMessageAt, messages: before.messages)),
        ),
      );
      return false;
    }
  }

  void dismissError() => emit(state.copyWith(actionError: null));

  List<Doubt> _replace(Doubt d) => sortDoubts([
    for (final x in state.doubts)
      if (x.id == d.id) d else x,
  ]);
}
