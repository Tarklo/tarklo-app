import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';

import '../../work/state/draft_saver.dart';
import '../../work/state/work_items.dart';

enum DoodleLoad { loading, error, loaded }

class DoodleQuestionState {
  const DoodleQuestionState({
    this.load = DoodleLoad.loading,
    this.loadError,
    this.detail,
    this.items = const [],
    this.questionId = 0,
    this.responses = const {},
    this.uploads = const {},
    this.save = SaveStatus.idle,
    this.checked = false,
    this.photoBusy = false,
    this.photoError,
    this.chat,
    this.messages = const [],
    this.sending = false,
    this.sendError,
    this.awaitingReply = false,
    this.replyDraft,
    this.escalation,
    this.handoffOpen = false,
    this.handoffSending = false,
    this.handoffError,
    this.doubt,
  });

  final DoodleLoad load;
  final String? loadError;
  final StudentAssignmentDetail? detail;
  final List<WorkItem> items;

  /// The assignment question on screen.
  final int questionId;

  /// Answers by question id (drafts, or the handed-in answers).
  final Map<int, Json> responses;
  final Map<int, Upload> uploads;
  final SaveStatus save;

  /// Check was pressed and the answer is saved; Doodle checks it once connected.
  final bool checked;
  final bool photoBusy;
  final String? photoError;

  /// This question's chat with Doodle, once there is one.
  final DoodleChat? chat;
  final List<DoodleMessage> messages;
  final bool sending;
  final String? sendError;

  /// The last message went to Doodle and no reply came back (Doodle couldn't answer).
  final bool awaitingReply;

  /// Doodle's reply while it streams in; null when none is arriving.
  final String? replyDraft;

  /// Doodle suggested asking the teacher about this, with its summary.
  final String? escalation;

  final bool handoffOpen;
  final bool handoffSending;
  final String? handoffError;

  /// The doubt sent to the teacher from this question, with its replies.
  final DoubtDetail? doubt;

  StudentQuestion? get question => detail?.questions.where((q) => q.id == questionId).firstOrNull;

  /// Handed in: the answer can't change, Doodle and the teacher still can help.
  bool get readOnly => detail?.submission != null;

  int get hints => messages.where((m) => m.role == DoodleRole.doodle && m.hint != null).length;

  List<DoubtMessage> get teacherReplies => [
    for (final m in doubt?.thread ?? const <DoubtMessage>[])
      if (m.role == AuthorRole.teacher) m,
  ];

  DoodleQuestionState copyWith({
    DoodleLoad? load,
    String? loadError,
    StudentAssignmentDetail? detail,
    List<WorkItem>? items,
    int? questionId,
    Map<int, Json>? responses,
    Map<int, Upload>? uploads,
    SaveStatus? save,
    bool? checked,
    bool? photoBusy,
    String? Function()? photoError,
    DoodleChat? chat,
    List<DoodleMessage>? messages,
    bool? sending,
    String? Function()? sendError,
    bool? awaitingReply,
    String? Function()? replyDraft,
    String? Function()? escalation,
    bool? handoffOpen,
    bool? handoffSending,
    String? Function()? handoffError,
    DoubtDetail? doubt,
  }) => DoodleQuestionState(
    load: load ?? this.load,
    loadError: loadError ?? this.loadError,
    detail: detail ?? this.detail,
    items: items ?? this.items,
    questionId: questionId ?? this.questionId,
    responses: responses ?? this.responses,
    uploads: uploads ?? this.uploads,
    save: save ?? this.save,
    checked: checked ?? this.checked,
    photoBusy: photoBusy ?? this.photoBusy,
    photoError: photoError == null ? this.photoError : photoError(),
    chat: chat ?? this.chat,
    messages: messages ?? this.messages,
    sending: sending ?? this.sending,
    sendError: sendError == null ? this.sendError : sendError(),
    awaitingReply: awaitingReply ?? this.awaitingReply,
    replyDraft: replyDraft == null ? this.replyDraft : replyDraft(),
    escalation: escalation == null ? this.escalation : escalation(),
    handoffOpen: handoffOpen ?? this.handoffOpen,
    handoffSending: handoffSending ?? this.handoffSending,
    handoffError: handoffError == null ? this.handoffError : handoffError(),
    doubt: doubt ?? this.doubt,
  );
}
