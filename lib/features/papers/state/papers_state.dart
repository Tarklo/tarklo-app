import '../../../api/api.dart';
import 'paper_logic.dart';

enum LoadStatus { loading, error, loaded }

/// Which honest Folio line the detail is showing after an AI-only action was used.
enum FolioNote { none, draft, setB }

/// A question taken out of a section, kept so Undo can put it back where it was.
class RemovedQuestion {
  const RemovedQuestion({required this.paperId, required this.section, required this.index, required this.question});

  final int paperId;
  final int section;
  final int index;
  final QuestionSummary question;
}

const _keep = Object();

class PapersState {
  const PapersState({
    this.status = LoadStatus.loading,
    this.error,
    this.papers = const [],
    this.filter = PaperFilter.all,
    this.selectedId,
    this.detailStatus = LoadStatus.loading,
    this.detailError,
    this.detail,
    this.saveError,
    this.flash = const {},
    this.showKey = false,
    this.showSetB = false,
    this.downloading = false,
    this.downloaded = false,
    this.downloadError,
    this.makingSetB = false,
    this.folioNote = FolioNote.none,
    this.creating = false,
    this.createError,
    this.deleting = false,
  });

  /// The paper list.
  final LoadStatus status;
  final String? error;
  final List<PaperSummary> papers;
  final PaperFilter filter;

  /// The chosen paper.
  final int? selectedId;
  final LoadStatus detailStatus;
  final String? detailError;
  final PaperDetail? detail;

  /// Inline, after a change was rolled back.
  final String? saveError;

  /// Rows that were just added (or put back) and flash once.
  final Set<QuestionRef> flash;

  /// The preview's Answer key switch and Set A / Set B toggle.
  final bool showKey;
  final bool showSetB;

  final bool downloading;
  final bool downloaded;
  final String? downloadError;
  final bool makingSetB;
  final FolioNote folioNote;

  /// The New paper step.
  final bool creating;
  final String? createError;
  final bool deleting;

  List<PaperSummary> get visible => filterPapers(papers, filter);
  int get draftCount => papers.where((p) => p.status == PaperStatus.draft).length;

  PapersState copyWith({
    LoadStatus? status,
    Object? error = _keep,
    List<PaperSummary>? papers,
    PaperFilter? filter,
    Object? selectedId = _keep,
    LoadStatus? detailStatus,
    Object? detailError = _keep,
    Object? detail = _keep,
    Object? saveError = _keep,
    Set<QuestionRef>? flash,
    bool? showKey,
    bool? showSetB,
    bool? downloading,
    bool? downloaded,
    Object? downloadError = _keep,
    bool? makingSetB,
    FolioNote? folioNote,
    bool? creating,
    Object? createError = _keep,
    bool? deleting,
  }) => PapersState(
    status: status ?? this.status,
    error: identical(error, _keep) ? this.error : error as String?,
    papers: papers ?? this.papers,
    filter: filter ?? this.filter,
    selectedId: identical(selectedId, _keep) ? this.selectedId : selectedId as int?,
    detailStatus: detailStatus ?? this.detailStatus,
    detailError: identical(detailError, _keep) ? this.detailError : detailError as String?,
    detail: identical(detail, _keep) ? this.detail : detail as PaperDetail?,
    saveError: identical(saveError, _keep) ? this.saveError : saveError as String?,
    flash: flash ?? this.flash,
    showKey: showKey ?? this.showKey,
    showSetB: showSetB ?? this.showSetB,
    downloading: downloading ?? this.downloading,
    downloaded: downloaded ?? this.downloaded,
    downloadError: identical(downloadError, _keep) ? this.downloadError : downloadError as String?,
    makingSetB: makingSetB ?? this.makingSetB,
    folioNote: folioNote ?? this.folioNote,
    creating: creating ?? this.creating,
    createError: identical(createError, _keep) ? this.createError : createError as String?,
    deleting: deleting ?? this.deleting,
  );
}
