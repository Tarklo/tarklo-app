import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../folio/folio_help.dart';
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
  late final FolioHelp _help = FolioHelp(api: _api);

  /// How long answered rows take to slide out before they're removed.
  final Duration leaveDelay;

  static String get loadErrorText => t.doubts.errors.load;
  static String get detailErrorText => t.doubts.errors.detail;
  static String get sendErrorText => t.doubts.errors.send;
  static String get inClassErrorText => t.doubts.errors.inClass;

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
      unawaited(readTopGroup());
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

  // ---- Folio ----

  bool _folioBusy(String key) => state.busy.contains(key);

  void _folioStart(String key) => emit(state.copyWith(busy: {...state.busy, key}, folioFailed: {...state.folioFailed}..remove(key)));

  void _folioEnd(String key, {FolioFailure? failed}) =>
      emit(state.copyWith(busy: {...state.busy}..remove(key), folioFailed: failed == null ? null : {...state.folioFailed, key: failed.unavailable}));

  /// The open doubts in a group, with the students' own words.
  List<Doubt> _groupDoubts(DoubtGroup g) => [
    for (final d in state.open)
      if (g.doubtIds.contains(d.id)) d,
  ];

  /// Folio's read on the biggest group: where they stop, and what to re-teach.
  Future<void> readTopGroup() async {
    if (state.groups.isEmpty || _folioBusy(DoubtKeys.read)) return;
    final g = state.groups.first;
    if (state.folioRead?.groupKey == g.key) return;
    final doubts = _groupDoubts(g);
    if (doubts.isEmpty) return;
    _folioStart(DoubtKeys.read);
    try {
      final out = await _help.agent('doubt_groups', {
        'className': g.classInfo.name,
        'assignmentTitle': g.where?.assignmentTitle ?? '',
        'questionText': g.where?.questionText ?? '',
        'doubts': [
          for (final d in doubts.take(100))
            {
              'studentName': d.student.name,
              'text': [d.text, ...d.doodleNote.map((n) => 'Doodle noted: $n')].join(' '), // i18n-ignore
            },
        ],
      });
      if (isClosed) return;
      final summary = readString(out['summary']).trim();
      if (summary.isEmpty) throw const FolioFailure(unavailable: false);
      emit(
        state.copyWith(
          folioRead: () => DoubtsRead(groupKey: g.key, summary: summary, stuckStep: readString(out['stuckStep']).trim(), reteach: readString(out['reteach']).trim()),
        ),
      );
      _folioEnd(DoubtKeys.read);
    } on FolioFailure catch (f) {
      if (!isClosed) _folioEnd(DoubtKeys.read, failed: f);
    }
  }

  /// Folio's draft of one reply to everyone in a group, or null when it couldn't write one.
  Future<String?> draftGroupReply(String groupKey) async {
    final g = state.groups.where((g) => g.key == groupKey).firstOrNull;
    final key = DoubtKeys.groupDraft(groupKey);
    if (g == null || _folioBusy(key)) return null;
    final doubts = _groupDoubts(g);
    _folioStart(key);
    try {
      final names = [for (final u in g.students) firstName(u.name)];
      final read = state.folioRead?.groupKey == groupKey ? state.folioRead : null;
      final out = await _help.agent('doubt_reply', {
        'studentName': names.join(', '),
        'doubtText': [
          'One reply to ${names.length} students who are all stuck on the same question.', // i18n-ignore
          if (read != null && read.stuckStep.isNotEmpty) 'Where they stop: ${read.stuckStep}.', // i18n-ignore
          for (final d in doubts.take(12)) '${firstName(d.student.name)}: ${d.text}', // i18n-ignore
        ].join('\n'),
        'questionText': g.where?.questionText ?? '',
      });
      return _draftFrom(out, key);
    } on FolioFailure catch (f) {
      if (!isClosed) _folioEnd(key, failed: f);
      return null;
    }
  }

  /// Folio's draft reply to one doubt, or null when it couldn't write one.
  Future<String?> draftReply(int doubtId) async {
    final key = DoubtKeys.draft(doubtId);
    final d = state.detail?.id == doubtId ? state.detail : null;
    final base = d ?? [...state.open, ...state.answered].where((x) => x.id == doubtId).firstOrNull;
    if (base == null || _folioBusy(key)) return null;
    _folioStart(key);
    try {
      final out = await _help.agent('doubt_reply', {
        'studentName': base.student.name,
        'doubtText': base.text,
        'questionText': base.where?.questionText ?? '',
        if (d != null)
          'thread': [
            for (final m in d.thread) {'role': m.role.wire, 'text': m.text},
          ],
      });
      return _draftFrom(out, key);
    } on FolioFailure catch (f) {
      if (!isClosed) _folioEnd(key, failed: f);
      return null;
    }
  }

  String? _draftFrom(Json out, String key) {
    final reply = readString(out['reply']).trim();
    if (isClosed) return null;
    if (reply.isEmpty) {
      _folioEnd(key, failed: const FolioFailure(unavailable: false));
      return null;
    }
    _folioEnd(key);
    return reply;
  }

  /// Asks Folio, in a new chat with these students attached, for a practice set on the group's
  /// question. Folio answers at once and builds the set in the background.
  Future<void> groupPractice(String groupKey) async {
    final g = state.groups.where((g) => g.key == groupKey).firstOrNull;
    final key = DoubtKeys.practice(groupKey);
    if (g == null || _folioBusy(key)) return;
    _folioStart(key);
    final read = state.folioRead?.groupKey == groupKey ? state.folioRead : null;
    final names = [for (final u in g.students) u.name];
    final where = g.where;
    final on = where == null ? 'the topic of their doubts' : 'Q${where.position} of ${where.assignmentTitle}: "${where.questionText}"'; // i18n-ignore
    try {
      final ask = await _help.askInChat(
        title: 'Practice for ${g.classInfo.name}${where == null ? '' : ' · ${where.assignmentTitle} Q${where.position}'}', // i18n-ignore
        message: [
          'Make a short practice set for ${names.join(', ')} in ${g.classInfo.name}, who are stuck on $on.', // i18n-ignore
          if (read != null && read.stuckStep.isNotEmpty) 'They stop at: ${read.stuckStep}.', // i18n-ignore
          'Easiest questions first.', // i18n-ignore
        ].join(' '),
        context: [
          ContextChip(kind: ContextChipKind.classroom, id: '${g.classInfo.id}', label: g.classInfo.name),
          for (final u in g.students.take(10)) ContextChip(kind: ContextChipKind.student, id: u.id, label: u.name),
        ],
      );
      if (isClosed) return;
      emit(state.copyWith(folioAsks: {...state.folioAsks, groupKey: ask}));
      _folioEnd(key);
    } on FolioFailure catch (f) {
      if (!isClosed) _folioEnd(key, failed: f);
    }
  }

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
      _notify(t.doubts.toasts.sent(name: who));
      await _loadDetail(id);
      return true;
    }
    await _resolve({id}, DoubtStatus.answered, t.doubts.toasts.replied(name: who));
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
    await _resolve({id}, DoubtStatus.inClass, t.doubts.toasts.markedOne(name: firstName(d?.student.name ?? '')));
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
      n == 1 && g.students.isNotEmpty ? t.doubts.toasts.markedOne(name: firstName(g.students.first.name)) : t.doubts.toasts.markedMany(n: n),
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
      n == 1 && g.students.isNotEmpty ? t.doubts.toasts.groupSentOne(name: firstName(g.students.first.name)) : t.doubts.toasts.groupSentMany(n: n),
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
                settledByDoodle: s.settledByDoodle,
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
