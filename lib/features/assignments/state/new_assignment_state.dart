import 'package:tarklo/api/api.dart';

import 'assignment_draft.dart';

enum LoadStatus { idle, loading, loaded, failed }

/// A list or record that loads from the API: idle → loading → loaded or failed (with a message).
class Loadable<T> {
  const Loadable.idle() : status = LoadStatus.idle, data = null, error = null;
  const Loadable.loading([this.data]) : status = LoadStatus.loading, error = null;
  const Loadable.loaded(T this.data) : status = LoadStatus.loaded, error = null;
  const Loadable.failed(String this.error) : status = LoadStatus.failed, data = null;

  final LoadStatus status;
  final T? data;
  final String? error;

  bool get isIdle => status == LoadStatus.idle;
  bool get isLoading => status == LoadStatus.loading;
  bool get isLoaded => status == LoadStatus.loaded;
  bool get hasError => status == LoadStatus.failed;
}

/// Where questions come from on the Questions step.
enum QuestionSource { paper, bank, past }

/// A button that talks to the server: idle → busy → success (mint tick).
enum SubmitStatus { idle, busy, success }

const _keep = Object();

/// Inline errors for each step. [shake] goes up on every failed attempt so the field shakes again.
class StepErrors {
  const StepErrors({this.classes = false, this.questions = false, this.title, this.due, this.late, this.shake = 0});

  final bool classes;
  final bool questions;
  final String? title;
  final String? due;

  /// "Accept late work until" is before the due date.
  final String? late;
  final int shake;

  StepErrors copyWith({bool? classes, bool? questions, Object? title = _keep, Object? due = _keep, Object? late = _keep, int? shake}) => StepErrors(
    classes: classes ?? this.classes,
    questions: questions ?? this.questions,
    title: identical(title, _keep) ? this.title : title as String?,
    due: identical(due, _keep) ? this.due : due as String?,
    late: identical(late, _keep) ? this.late : late as String?,
    shake: shake ?? this.shake,
  );
}

class NewAssignmentState {
  const NewAssignmentState({
    required this.draft,
    this.booting = true,
    this.restoredDraft = false,
    this.classes = const Loadable.idle(),
    this.errors = const StepErrors(),
    this.source = QuestionSource.paper,
    this.papers = const Loadable.idle(),
    this.openPaperId,
    this.openPaper = const Loadable.idle(),
    this.banks = const Loadable.idle(),
    this.bankFilter,
    this.typeFilter,
    this.search = '',
    this.bankQuestions = const Loadable.idle(),
    this.past = const Loadable.idle(),
    this.pastId,
    this.assignStatus = SubmitStatus.idle,
    this.draftStatus = SubmitStatus.idle,
    this.submitError,
    this.result,
    this.paperSave = SubmitStatus.idle,
    this.paperSaveError,
  });

  final AssignmentDraft draft;

  /// True until the classes (and a paper from `?paper=`) have loaded.
  final bool booting;

  /// The draft was picked up from an earlier visit this session.
  final bool restoredDraft;

  final Loadable<List<ClassSummary>> classes;
  final StepErrors errors;

  // Questions step.
  final QuestionSource source;
  final Loadable<List<PaperSummary>> papers;
  final int? openPaperId;
  final Loadable<PaperDetail> openPaper;
  final Loadable<List<Bank>> banks;
  final int? bankFilter;
  final ItemType? typeFilter;
  final String search;
  final Loadable<List<QuestionSummary>> bankQuestions;
  final Loadable<List<PastAssignment>> past;
  final int? pastId;

  // Assign / save as draft.
  final SubmitStatus assignStatus;
  final SubmitStatus draftStatus;
  final String? submitError;

  /// One summary per class once assigned (or saved as a draft).
  final List<AssignmentSummary>? result;

  // "Also save as a paper" on the Assigned step.
  final SubmitStatus paperSave;
  final String? paperSaveError;

  /// The picked classes, in the order the class list shows them.
  List<ClassSummary> get pickedClasses {
    final all = classes.data ?? const <ClassSummary>[];
    return [
      for (final c in all)
        if (draft.classIds.contains(c.id)) c,
    ];
  }

  List<String> get pickedClassNames => [for (final c in pickedClasses) c.name];

  int get studentCount => pickedClasses.fold(0, (n, c) => n + c.studentCount);

  PastAssignment? get selectedPast {
    final list = past.data ?? const <PastAssignment>[];
    for (final p in list) {
      if (p.id == pastId) return p;
    }
    return list.isEmpty ? null : list.first;
  }

  bool get busy => assignStatus != SubmitStatus.idle || draftStatus != SubmitStatus.idle;

  /// The first step that still needs something, for someone landing mid-flow.
  AssignStep firstIncomplete(DateTime now) {
    if (!classes.isLoaded) return AssignStep.classes;
    return firstIncompleteStep(draft, now);
  }

  NewAssignmentState copyWith({
    AssignmentDraft? draft,
    bool? booting,
    bool? restoredDraft,
    Loadable<List<ClassSummary>>? classes,
    StepErrors? errors,
    QuestionSource? source,
    Loadable<List<PaperSummary>>? papers,
    Object? openPaperId = _keep,
    Loadable<PaperDetail>? openPaper,
    Loadable<List<Bank>>? banks,
    Object? bankFilter = _keep,
    Object? typeFilter = _keep,
    String? search,
    Loadable<List<QuestionSummary>>? bankQuestions,
    Loadable<List<PastAssignment>>? past,
    Object? pastId = _keep,
    SubmitStatus? assignStatus,
    SubmitStatus? draftStatus,
    Object? submitError = _keep,
    Object? result = _keep,
    SubmitStatus? paperSave,
    Object? paperSaveError = _keep,
  }) => NewAssignmentState(
    draft: draft ?? this.draft,
    booting: booting ?? this.booting,
    restoredDraft: restoredDraft ?? this.restoredDraft,
    classes: classes ?? this.classes,
    errors: errors ?? this.errors,
    source: source ?? this.source,
    papers: papers ?? this.papers,
    openPaperId: identical(openPaperId, _keep) ? this.openPaperId : openPaperId as int?,
    openPaper: openPaper ?? this.openPaper,
    banks: banks ?? this.banks,
    bankFilter: identical(bankFilter, _keep) ? this.bankFilter : bankFilter as int?,
    typeFilter: identical(typeFilter, _keep) ? this.typeFilter : typeFilter as ItemType?,
    search: search ?? this.search,
    bankQuestions: bankQuestions ?? this.bankQuestions,
    past: past ?? this.past,
    pastId: identical(pastId, _keep) ? this.pastId : pastId as int?,
    assignStatus: assignStatus ?? this.assignStatus,
    draftStatus: draftStatus ?? this.draftStatus,
    submitError: identical(submitError, _keep) ? this.submitError : submitError as String?,
    result: identical(result, _keep) ? this.result : result as List<AssignmentSummary>?,
    paperSave: paperSave ?? this.paperSave,
    paperSaveError: identical(paperSaveError, _keep) ? this.paperSaveError : paperSaveError as String?,
  );
}
