import 'package:tarklo/api/api.dart';

import '../../folio/folio_help.dart';

import 'doubts_logic.dart';

/// Where a list or a detail is in its life.
enum DoubtsLoad { loading, failed, ready }

enum InboxTab { open, answered }

/// Keys for the busy set and the inline errors.
abstract final class DoubtKeys {
  static String reply(int id) => 'reply:$id';
  static String inClass(int id) => 'class:$id';
  static String groupReply(String key) => 'group-reply:$key';
  static String groupInClass(String key) => 'group-class:$key';

  /// Folio's work on this screen (busy while it runs; failures under [DoubtsState.folioFailed]).
  static const read = 'folio:read';
  static String practice(String key) => 'folio:practice:$key';
  static String groupDraft(String key) => 'folio:group-draft:$key';
  static String draft(int id) => 'folio:draft:$id';
}

class DoubtsState {
  const DoubtsState({
    this.status = DoubtsLoad.loading,
    this.error,
    this.classes = const [],
    this.classId,
    this.stats,
    this.groups = const [],
    this.open = const [],
    this.answered = const [],
    this.tab = InboxTab.open,
    this.groupKey,
    this.openId,
    this.detail,
    this.detailStatus = DoubtsLoad.loading,
    this.detailError,
    this.composing,
    this.busy = const {},
    this.errors = const {},
    this.leaving = const {},
    this.folioRead,
    this.folioFailed = const {},
    this.folioAsks = const {},
    this.notice,
    this.noticeTick = 0,
  });

  final DoubtsLoad status;
  final String? error;

  /// The classes the teacher teaches, for the filter.
  final List<ClassRef> classes;

  /// The class filter; null = all classes.
  final int? classId;
  final DoubtStats? stats;

  /// Open doubts grouped by the server (class, assignment question).
  final List<DoubtGroup> groups;
  final List<Doubt> open;
  final List<Doubt> answered;
  final InboxTab tab;

  /// "Show their doubts": the inbox shows only this group's doubts.
  final String? groupKey;

  /// The doubt opened in the inbox (`?doubt=`).
  final int? openId;
  final DoubtDetail? detail;
  final DoubtsLoad detailStatus;
  final String? detailError;

  /// The group whose "Reply to all" box is open.
  final String? composing;
  final Set<String> busy;
  final Map<String, String> errors;

  /// Rows on their way out of the Open list.
  final Set<int> leaving;

  /// Folio's read on the top group: where and why they stop.
  final DoubtsRead? folioRead;

  /// What Folio couldn't do, by key: true when Folio itself is unavailable.
  final Map<String, bool> folioFailed;

  /// Folio's answers to practice-set requests, by group key.
  final Map<String, FolioAsk> folioAsks;

  /// A small confirmation for a toast; [noticeTick] changes each time.
  final String? notice;
  final int noticeTick;

  String get route => doubtsRoute(classId: classId, doubtId: openId);

  DoubtGroup? groupFor(String? key) {
    if (key == null) return null;
    for (final g in groups) {
      if (g.key == key) return g;
    }
    return null;
  }

  Doubt? doubtFor(int? id) {
    if (id == null) return null;
    for (final d in open) {
      if (d.id == id) return d;
    }
    for (final d in answered) {
      if (d.id == id) return d;
    }
    return null;
  }

  /// The inbox rows for the chosen tab (and group filter). A doubt opened from a link that
  /// isn't in either list yet is shown on top so it can still be answered.
  List<Doubt> get inbox {
    final List<Doubt> rows;
    if (tab == InboxTab.answered) {
      rows = answered;
    } else {
      final g = groupFor(groupKey);
      rows = g == null
          ? open
          : [
              for (final d in open)
                if (g.doubtIds.contains(d.id)) d,
            ];
    }
    final d = detail;
    if (d != null && openId == d.id && doubtFor(d.id) == null) return [d, ...rows];
    return rows;
  }

  int get openCount => stats?.open ?? open.length;

  DoubtsState copyWith({
    DoubtsLoad? status,
    String? Function()? error,
    List<ClassRef>? classes,
    int? Function()? classId,
    DoubtStats? Function()? stats,
    List<DoubtGroup>? groups,
    List<Doubt>? open,
    List<Doubt>? answered,
    InboxTab? tab,
    String? Function()? groupKey,
    int? Function()? openId,
    DoubtDetail? Function()? detail,
    DoubtsLoad? detailStatus,
    String? Function()? detailError,
    String? Function()? composing,
    Set<String>? busy,
    Map<String, String>? errors,
    Set<int>? leaving,
    DoubtsRead? Function()? folioRead,
    Map<String, bool>? folioFailed,
    Map<String, FolioAsk>? folioAsks,
    String? notice,
    int? noticeTick,
  }) => DoubtsState(
    status: status ?? this.status,
    error: error == null ? this.error : error(),
    classes: classes ?? this.classes,
    classId: classId == null ? this.classId : classId(),
    stats: stats == null ? this.stats : stats(),
    groups: groups ?? this.groups,
    open: open ?? this.open,
    answered: answered ?? this.answered,
    tab: tab ?? this.tab,
    groupKey: groupKey == null ? this.groupKey : groupKey(),
    openId: openId == null ? this.openId : openId(),
    detail: detail == null ? this.detail : detail(),
    detailStatus: detailStatus ?? this.detailStatus,
    detailError: detailError == null ? this.detailError : detailError(),
    composing: composing == null ? this.composing : composing(),
    busy: busy ?? this.busy,
    errors: errors ?? this.errors,
    leaving: leaving ?? this.leaving,
    folioRead: folioRead == null ? this.folioRead : folioRead(),
    folioFailed: folioFailed ?? this.folioFailed,
    folioAsks: folioAsks ?? this.folioAsks,
    notice: notice ?? this.notice,
    noticeTick: noticeTick ?? this.noticeTick,
  );
}

/// Folio's read on one group of doubts (the doubt_groups agent).
class DoubtsRead {
  const DoubtsRead({required this.groupKey, required this.summary, this.stuckStep = '', this.reteach = ''});

  final String groupKey;
  final String summary;
  final String stuckStep;
  final String reteach;
}
