import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';

import 'draft_saver.dart';
import 'work_items.dart';

enum WorkLoad { loading, error, loaded }

/// Which screen the work shows: the attempt, the calm "handed in" wait, or the marked result.
enum WorkView { attempt, handedIn, result }

/// An "Ask about this mark" message on one question.
class MarkQuery {
  const MarkQuery({this.sending = false, this.error, this.doubtId});

  final bool sending;
  final String? error;

  /// Set once sent.
  final int? doubtId;

  bool get sent => doubtId != null;
}

class WorkState {
  const WorkState({
    this.load = WorkLoad.loading,
    this.loadError,
    this.detail,
    this.items = const [],
    this.responses = const {},
    this.flags = const {},
    this.uploads = const {},
    this.save = SaveStatus.idle,
    this.saveError,
    this.photoBusy = const {},
    this.photoErrors = const {},
    this.submitting = false,
    this.submitError,
    this.history = const [],
    this.queries = const {},
  });

  final WorkLoad load;
  final String? loadError;
  final StudentAssignmentDetail? detail;
  final List<WorkItem> items;

  /// The student's answers by question id (drafts while attempting, handed-in answers after).
  final Map<int, Json> responses;

  /// Questions flagged to check.
  final Set<int> flags;

  /// Working photos uploaded this session, by upload id (for names on thumbnails).
  final Map<int, Upload> uploads;

  final SaveStatus save;
  final String? saveError;

  /// Questions with a photo uploading.
  final Set<int> photoBusy;
  final Map<int, String> photoErrors;

  final bool submitting;
  final String? submitError;

  /// The student's other work (for "your last three" on the result).
  final List<StudentAssignment> history;

  /// "Ask about this mark", by question id.
  final Map<int, MarkQuery> queries;

  WorkView get view {
    final s = detail?.submission;
    if (s == null) return WorkView.attempt;
    return s.released ? WorkView.result : WorkView.handedIn;
  }

  int get answeredCount => items.where((i) => i.answered(responses)).length;

  int get flaggedCount => items.where((i) => i.flagged(flags)).length;

  /// The student's last three marked percents in this class, oldest first (this one included).
  List<double> get lastThree {
    final d = detail;
    if (d == null) return const [];
    final marked = [
      for (final a in history)
        if (a.classId == d.classId && a.percent != null && (a.status == StudentAssignmentStatus.marked || a.id == d.id)) a,
    ]..sort((a, b) => (a.dueAt ?? DateTime(0)).compareTo(b.dueAt ?? DateTime(0)));
    final tail = marked.length > 3 ? marked.sublist(marked.length - 3) : marked;
    return [for (final a in tail) a.percent!];
  }

  WorkState copyWith({
    WorkLoad? load,
    String? loadError,
    StudentAssignmentDetail? detail,
    List<WorkItem>? items,
    Map<int, Json>? responses,
    Set<int>? flags,
    Map<int, Upload>? uploads,
    SaveStatus? save,
    String? Function()? saveError,
    Set<int>? photoBusy,
    Map<int, String>? photoErrors,
    bool? submitting,
    String? Function()? submitError,
    List<StudentAssignment>? history,
    Map<int, MarkQuery>? queries,
  }) => WorkState(
    load: load ?? this.load,
    loadError: loadError ?? this.loadError,
    detail: detail ?? this.detail,
    items: items ?? this.items,
    responses: responses ?? this.responses,
    flags: flags ?? this.flags,
    uploads: uploads ?? this.uploads,
    save: save ?? this.save,
    saveError: saveError == null ? this.saveError : saveError(),
    photoBusy: photoBusy ?? this.photoBusy,
    photoErrors: photoErrors ?? this.photoErrors,
    submitting: submitting ?? this.submitting,
    submitError: submitError == null ? this.submitError : submitError(),
    history: history ?? this.history,
    queries: queries ?? this.queries,
  );
}
