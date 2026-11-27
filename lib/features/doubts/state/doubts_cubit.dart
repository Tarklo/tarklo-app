import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'doubts_logic.dart';
import 'doubts_state.dart';

/// The teacher's Doubts screen: the server's groups and counts, and the inbox. Replies and
/// "in class" go to the server first (the button shows it's sending), then the doubts leave the
/// Open list, the counts drop and the groups shrink; the counts are then checked again quietly.
class DoubtsCubit extends Cubit<DoubtsState> {
  DoubtsCubit({TarkloApi? api, this.leaveDelay = const Duration(milliseconds: 240), DateTime Function()? clock})
    : _api = api ?? TarkloApi.instance,
      _now = clock ?? DateTime.now,
      super(const DoubtsState());

  final TarkloApi _api;
  final DateTime Function() _now;

  /// How long answered rows take to slide out before they're removed.
  final Duration leaveDelay;

  static const loadErrorText = "Couldn't load your doubts. Check your connection and try again.";
  static const detailErrorText = "Couldn't open this doubt. Check your connection and try again.";
  static const sendErrorText = "Couldn't send your reply. Check your connection and try again.";
  static const inClassErrorText = "Couldn't mark this for class. Check your connection and try again.";

  int _loadToken = 0;
  int _detailToken = 0;

  DoubtsApi get _doubts => _api.doubts;

  /// First load, from the route.
  Future<void> start({int? classId, int? doubtId}) {
    emit(state.copyWith(classId: () => classId, openId: () => doubtId));
    return load();
  }

  Future<void> retry() => load();

  Future<void> load() async {
    final token = ++_loadToken;
    final classId = state.classId;
    emit(state.copyWith(status: DoubtsLoad.loading, error: () => null));
    try {
      final results = await Future.wait<Object>([
        _api.classes.listClasses(),
        _doubts.stats(classId: classId),
        _doubts.groups(classId: classId),
        _doubts.listDoubts(classId: classId, status: DoubtStatus.open),
        _doubts.listDoubts(classId: classId, status: DoubtStatus.answered),
      ]);
      if (isClosed || token != _loadToken) return;
      final classes = [for (final c in results[0] as List<ClassSummary>) ClassRef(id: c.id, name: c.name, subject: c.subject)];
      final open = results[3] as List<Doubt>;
      final answered = results[4] as List<Doubt>;
      var tab = state.tab;
      final openId = state.openId;
      if (openId != null && !open.any((d) => d.id == openId) && answered.any((d) => d.id == openId)) tab = InboxTab.answered;
      emit(
        state.copyWith(
          status: DoubtsLoad.ready,
          classes: classes,
          stats: () => results[1] as DoubtStats,
          groups: results[2] as List<DoubtGroup>,
          open: open,
          answered: answered,
          tab: tab,
          groupKey: () => null,
          leaving: const {},
        ),
      );
      if (openId != null) unawaited(_loadDetail(openId));
    } catch (e) {
      if (isClosed || token != _loadToken) return;
      emit(state.copyWith(status: DoubtsLoad.failed, error: () => _message(e, loadErrorText)));
    }
  }

  /// The route changed (back, a link from a notification).
  void applyRoute({int? classId, int? doubtId}) {
    if (classId != state.classId) {
      emit(state.copyWith(classId: () => classId, openId: () => doubtId, composing: () => null, detail: () => null));
      unawaited(load());
      return;
    }
    if (doubtId != state.openId) {
      if (doubtId == null) {
        emit(state.copyWith(openId: () => null, detail: () => null));
      } else {
        open(doubtId);
      }
    }
  }

  void chooseClass(int? classId) {
    if (classId == state.classId) return;
    emit(state.copyWith(classId: () => classId, openId: () => null, detail: () => null, composing: () => null, groupKey: () => null, tab: InboxTab.open));
    unawaited(load());
  }

  void chooseTab(InboxTab tab) {
    if (tab == state.tab) return;
    emit(state.copyWith(tab: tab, openId: () => null, detail: () => null));
  }

  /// "Show their doubts" / "Show all doubts".
  void toggleGroupFilter(String key) {
    final next = state.groupKey == key ? null : key;
    emit(state.copyWith(groupKey: () => next, tab: InboxTab.open, openId: () => null, detail: () => null));
  }

  void clearGroupFilter() => emit(state.copyWith(groupKey: () => null));

  /// Opens a doubt in the inbox, or closes it when it's already open.
  void toggle(int id) {
    if (state.openId == id) {
      emit(state.copyWith(openId: () => null, detail: () => null));
    } else {
      open(id);
    }
  }

  void open(int id) {
    // One reply box at a time keeps one primary button on screen.
    emit(state.copyWith(openId: () => id, detail: () => null, detailStatus: DoubtsLoad.loading, detailError: () => null, composing: () => null));
    unawaited(_loadDetail(id));
  }

  Future<void> retryDetail() async {
    final id = state.openId;
    if (id != null) await _loadDetail(id);
  }

  Future<void> _loadDetail(int id) async {
    final token = ++_detailToken;
    emit(state.copyWith(detailStatus: DoubtsLoad.loading, detailError: () => null));
    try {
      final d = await _doubts.getDoubt(id);
      if (isClosed || token != _detailToken || state.openId != id) return;
      emit(state.copyWith(detail: () => d, detailStatus: DoubtsLoad.ready));
    } catch (e) {
      if (isClosed || token != _detailToken || state.openId != id) return;
      emit(state.copyWith(detailStatus: DoubtsLoad.failed, detailError: () => _message(e, detailErrorText)));
    }
  }

  // ---- Zuro (needs the Zuro service) ----

  void askZuro(String key) => emit(state.copyWith(zuroAsked: {...state.zuroAsked, key}));

  void dismissZuro(String key) => emit(state.copyWith(zuroAsked: {...state.zuroAsked}..remove(key)));

  // ---- Reply to all ----

  void openComposer(String key) => emit(state.copyWith(composing: () => key, openId: () => null, detail: () => null));

  void closeComposer() => emit(state.copyWith(composing: () => null, errors: _without(DoubtKeys.groupReply(state.composing ?? ''))));

  // ---- Mutations ----

  /// Replies to one doubt. An open doubt becomes answered and leaves the Open list; a reply to an
  /// answered one adds to its thread.
  Future<bool> reply(int id, String text) async {
    final body = text.trim();
    if (body.isEmpty) return false;
    final key = DoubtKeys.reply(id);
    if (!_begin(key)) return false;
    final d = state.doubtFor(id) ?? state.detail;
    try {
      await _doubts.sendMessage(id, body);
    } catch (e) {
      _fail(key, _message(e, sendErrorText));
      return false;
    }
    _end(key);
    final who = firstName(d?.student.name ?? '');
    if (d != null && d.status != DoubtStatus.open) {
      _notify('Sent. $who sees it in their doubts');
      await _loadDetail(id);
      return true;
    }
    await _resolve({id}, DoubtStatus.answered, '$who sees your reply in their doubts');
    return true;
  }

  /// "In class" for one doubt.
  Future<bool> inClass(int id) async {
    final key = DoubtKeys.inClass(id);
    if (!_begin(key)) return false;
    final d = state.doubtFor(id) ?? state.detail;
    try {
      await _doubts.markInClass([id]);
    } catch (e) {
      _fail(key, _message(e, inClassErrorText));
      return false;
    }
    _end(key);
    await _resolve({id}, DoubtStatus.inClass, 'Marked for class. ${firstName(d?.student.name ?? '')} gets a note that you’ll go over it');
    return true;
  }

  /// "I'll teach it in class" for a whole group.
  Future<bool> groupInClass(String groupKey) async {
    final g = state.groupFor(groupKey);
    if (g == null) return false;
    final key = DoubtKeys.groupInClass(groupKey);
    if (!_begin(key)) return false;
    try {
      await _doubts.markInClass(g.doubtIds);
    } catch (e) {
      _fail(key, _message(e, inClassErrorText));
      return false;
    }
    _end(key);
    final n = groupPeople(g);
    await _resolve(
      g.doubtIds.toSet(),
      DoubtStatus.inClass,
      n == 1 ? 'Marked for class. ${firstName(g.students.first.name)} gets a note that you’ll go over it' : 'Marked for class. The $n students get a note that you’ll go over it',
    );
    return true;
  }

  /// One reply to every doubt in a group.
  Future<bool> groupReply(String groupKey, String text) async {
    final body = text.trim();
    final g = state.groupFor(groupKey);
    if (g == null || body.isEmpty) return false;
    final key = DoubtKeys.groupReply(groupKey);
    if (!_begin(key)) return false;
    try {
      await _doubts.replyAll(g.doubtIds, body);
    } catch (e) {
      _fail(key, _message(e, sendErrorText));
      return false;
    }
    _end(key);
    final n = groupPeople(g);
    emit(state.copyWith(composing: () => null));
    await _resolve(
      g.doubtIds.toSet(),
      DoubtStatus.answered,
      n == 1 ? 'Sent. ${firstName(g.students.first.name)} sees your reply in their doubts' : 'Sent. $n students see your reply in their doubts',
    );
    return true;
  }

  /// Moves [ids] out of the Open list: they slide out, then the lists, groups and counts change.
  Future<void> _resolve(Set<int> ids, DoubtStatus status, String message) async {
    final present = {
      for (final d in state.open)
        if (ids.contains(d.id)) d.id,
    };
    if (present.isNotEmpty && leaveDelay > Duration.zero) {
      emit(state.copyWith(leaving: {...state.leaving, ...present}));
      await Future<void>.delayed(leaveDelay);
      if (isClosed) return;
    }
    final now = _now();
    final moved = [
      for (final d in state.open)
        if (ids.contains(d.id)) withStatus(d, status, at: now),
    ];
    // A doubt opened from a link that wasn't in the lists.
    final extra = state.detail;
    if (extra != null && ids.contains(extra.id) && state.doubtFor(extra.id) == null) moved.add(withStatus(extra, status, at: now));
    final stillOpen = [
      for (final d in state.open)
        if (!ids.contains(d.id)) d,
    ];
    final groups = groupsWithout(state.groups, ids, stillOpen);
    final s = state.stats;
    final removed = moved.length;
    final closesOpen = state.openId != null && ids.contains(state.openId);
    emit(
      state.copyWith(
        open: stillOpen,
        answered: [...moved, ...state.answered],
        groups: groups,
        stats: s == null
            ? null
            : () => DoubtStats(
                open: (s.open - removed).clamp(0, 1 << 30),
                answeredThisWeek: s.answeredThisWeek + (status == DoubtStatus.answered ? removed : 0),
                medianReplyMinutes: s.medianReplyMinutes,
                settledByPilo: s.settledByPilo,
              ),
        leaving: {...state.leaving}..removeAll(ids),
        openId: closesOpen ? () => null : null,
        detail: closesOpen ? () => null : null,
        groupKey: state.groupKey != null && groups.every((g) => g.key != state.groupKey) ? () => null : null,
        composing: state.composing != null && groups.every((g) => g.key != state.composing) ? () => null : null,
      ),
    );
    _notify(message);
    unawaited(_refreshStats());
  }

  /// Checks the counts with the server after a change; keeps what's shown if that fails.
  Future<void> _refreshStats() async {
    final classId = state.classId;
    try {
      final s = await _doubts.stats(classId: classId);
      if (isClosed || state.classId != classId) return;
      emit(state.copyWith(stats: () => s));
    } catch (_) {
      // The local counts stand until the next load.
    }
  }

  bool _begin(String key) {
    if (state.busy.contains(key)) return false;
    emit(state.copyWith(busy: {...state.busy, key}, errors: _without(key)));
    return true;
  }

  void _end(String key) => emit(state.copyWith(busy: {...state.busy}..remove(key)));

  void _fail(String key, String message) {
    if (isClosed) return;
    emit(state.copyWith(busy: {...state.busy}..remove(key), errors: {...state.errors, key: message}));
  }

  void clearError(String key) {
    if (state.errors.containsKey(key)) emit(state.copyWith(errors: _without(key)));
  }

  Map<String, String> _without(String key) => {...state.errors}..remove(key);

  void _notify(String message) {
    if (isClosed) return;
    emit(state.copyWith(notice: message, noticeTick: state.noticeTick + 1));
  }

  /// The server's own words for a refused request (4xx); our line for offline and server trouble.
  static String _message(Object e, String fallback) {
    if (e is ApiException && e.statusCode != null && e.statusCode! < 500 && e.message.isNotEmpty) return e.message;
    return fallback;
  }
}
