import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';

import '../../work/answers/answer_logic.dart';
import '../../work/state/draft_saver.dart';
import '../../work/state/work_items.dart';
import 'pilo_question_state.dart';

const _loadFailed = "Couldn't load this question. Check your connection and try again.";
const _sendFailed = "Couldn't send that. Check your connection and try again.";
const _doubtFailed = "Couldn't send it to your teacher. Check your connection and try again.";
const _photoFailed = "Couldn't add the photo. Check your connection and try again.";

/// What "Pilo adds" to a doubt: facts the app knows (the answer so far, a photo of the working,
/// hints had). Empty when there is nothing to add. Never anything Pilo would have to make up.
List<String> piloNoteFor(PiloQuestionState s) {
  final q = s.question;
  if (q == null) return const [];
  final response = s.responses[q.id];
  final summary = answerSummary(q, response);
  return [
    if (isAnswered(q, response) && summary.isNotEmpty) 'Answer so far: $summary',
    if (attachmentsOf(response).isNotEmpty) 'With a photo of the working',
    if (s.hints > 0) 'Had ${s.hints} ${s.hints == 1 ? 'hint' : 'hints'} from Pilo',
  ];
}

/// One question with Pilo beside it: the answer saved as you go, the chat for this question
/// (Pilo's hints stream in from the Pilo service), and handing a doubt to the teacher.
class PiloQuestionCubit extends Cubit<PiloQuestionState> {
  PiloQuestionCubit({
    required this.assignmentId,
    required int questionId,
    TarkloApi? api,
    Duration saveDelay = const Duration(milliseconds: 700),
    this.pollEvery = const Duration(seconds: 30),
  }) : _api = api ?? TarkloApi.instance,
       super(PiloQuestionState(questionId: questionId)) {
    _saver = DraftSaver(
      delay: saveDelay,
      save: (id, response, flagged) => _api.assignments.saveAnswer(
        assignmentId,
        AnswerInput(questionId: id, response: response),
        flagged: flagged,
      ),
      onStatus: (status, {error, conflict = false}) {
        if (isClosed) return;
        if (conflict) {
          load();
          return;
        }
        emit(state.copyWith(save: status));
      },
    );
  }

  final int assignmentId;
  final TarkloApi _api;
  final Duration pollEvery;
  late final DraftSaver _saver;
  Timer? _poll;
  final Set<int> _flagged = {};

  Future<void> load() async {
    emit(state.copyWith(load: PiloLoad.loading));
    final StudentAssignmentDetail detail;
    try {
      detail = await _api.assignments.myAssignment(assignmentId);
    } on ApiException {
      if (!isClosed) emit(state.copyWith(load: PiloLoad.error, loadError: _loadFailed));
      return;
    }
    if (isClosed) return;
    final items = buildItems(detail.questions);
    var qid = state.questionId;
    if (!detail.questions.any((q) => q.id == qid) && items.isNotEmpty) qid = items.first.first.id;
    final responses = <int, Json>{};
    final uploads = <int, Upload>{...state.uploads};
    final submission = detail.submission;
    if (submission == null) {
      for (final q in detail.questions) {
        if (q.draft != null) responses[q.id] = q.draft!.response;
        if (q.draft?.flagged == true) _flagged.add(q.id);
      }
    } else {
      for (final a in submission.answers) {
        responses[a.questionId] = a.response;
        for (final u in a.attachments) {
          uploads[u.id] = u;
        }
      }
    }
    emit(state.copyWith(load: PiloLoad.loaded, detail: detail, items: items, questionId: qid, responses: responses, uploads: uploads));
    await Future.wait([_loadChat(), _loadDoubt()]);
  }

  Future<void> _loadChat() async {
    try {
      final chats = await _api.pilo.listChats();
      final mine = chats.where((c) => c.kind == PiloChatKind.text && c.assignmentId == assignmentId && c.questionId == state.questionId).toList()
        ..sort((a, b) => b.lastMessageAt.compareTo(a.lastMessageAt));
      if (mine.isEmpty || isClosed) return;
      final thread = await _api.pilo.getChat(mine.first.id);
      if (isClosed) return;
      final last = thread.messages.isEmpty ? null : thread.messages.last;
      emit(state.copyWith(chat: thread.chat, messages: thread.messages, awaitingReply: last?.role == PiloRole.student));
    } on ApiException {
      // The chat starts empty; sending creates it.
    }
  }

  Future<void> _loadDoubt() async {
    try {
      final doubts = await _api.doubts.myDoubts();
      final mine = doubts.where((d) => d.kind == DoubtKind.doubt && d.where?.assignmentId == assignmentId && d.where?.questionId == state.questionId).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      if (mine.isEmpty || isClosed) return;
      await refreshDoubt(mine.first.id);
      _startPolling();
    } on ApiException {
      // No hand-off shown; the student can still ask.
    }
  }

  /// Reloads the doubt and its replies.
  Future<void> refreshDoubt([int? id]) async {
    final doubtId = id ?? state.doubt?.id;
    if (doubtId == null) return;
    try {
      final d = await _api.doubts.getDoubt(doubtId);
      if (!isClosed) emit(state.copyWith(doubt: d));
    } on ApiException {
      // Try again on the next poll.
    }
  }

  void _startPolling() {
    _poll?.cancel();
    final status = state.doubt?.status;
    if (status == null || !status.isOpen) return;
    _poll = Timer.periodic(pollEvery, (_) => refreshDoubt());
  }

  // ---------------------------------------------------------------------------
  // Answer
  // ---------------------------------------------------------------------------

  void answer(Json response) {
    if (state.readOnly || state.detail == null) return;
    final id = state.questionId;
    final current = state.responses[id];
    final next = <String, dynamic>{...withoutAttachments(response), if (attachmentsOf(current).isNotEmpty) 'attachments': attachmentsOf(current)};
    emit(state.copyWith(responses: {...state.responses, id: next}, checked: false));
    _saver.queue(id, next, flagged: _flagged.contains(id));
  }

  /// Saves the answer now. Pilo checks it once connected; the app never says right or wrong.
  Future<void> check() async {
    if (state.readOnly) return;
    final ok = await _saver.flush();
    if (!isClosed) emit(state.copyWith(checked: ok, save: ok ? SaveStatus.saved : SaveStatus.failed));
  }

  Future<void> addPhoto({required Uint8List bytes, required String name}) async {
    final d = state.detail;
    if (state.readOnly || d == null) return;
    final problem = workingFileProblem(name, bytes.length);
    if (problem != null) {
      emit(state.copyWith(photoError: () => problem));
      return;
    }
    emit(state.copyWith(photoBusy: true, photoError: () => null));
    try {
      final upload = await uploadWorking(_api, bytes: bytes, name: name, classId: d.classId);
      if (isClosed) return;
      final id = state.questionId;
      final current = state.responses[id] ?? const <String, dynamic>{};
      final next = {
        ...current,
        'attachments': [...attachmentsOf(current), upload.id],
      };
      emit(state.copyWith(photoBusy: false, uploads: {...state.uploads, upload.id: upload}, responses: {...state.responses, id: next}));
      _saver.queue(id, next, flagged: _flagged.contains(id));
    } on ApiException catch (e) {
      if (!isClosed) emit(state.copyWith(photoBusy: false, photoError: () => e.statusCode == 400 ? e.message : _photoFailed));
    }
  }

  void removePhoto(int uploadId) {
    if (state.readOnly) return;
    final id = state.questionId;
    final current = state.responses[id] ?? const <String, dynamic>{};
    final left = attachmentsOf(current).where((u) => u != uploadId).toList();
    final next = {...withoutAttachments(current), if (left.isNotEmpty) 'attachments': left};
    emit(state.copyWith(responses: {...state.responses, id: next}));
    _saver.queue(id, next, flagged: _flagged.contains(id));
  }

  // ---------------------------------------------------------------------------
  // Chat
  // ---------------------------------------------------------------------------

  Future<PiloChat> _ensureChat() async {
    final existing = state.chat;
    if (existing != null) return existing;
    final d = state.detail!;
    final q = state.question;
    final chat = await _api.pilo.createChat(
      title: q == null ? d.title : 'Q${itemIndexOf(state.items, q.id) + 1} · ${d.title}',
      kind: PiloChatKind.text,
      assignmentId: assignmentId,
      questionId: state.questionId,
    );
    if (!isClosed) emit(state.copyWith(chat: chat));
    return chat;
  }

  /// Sends the message in this question's chat and streams Pilo's hint as it arrives. When Pilo
  /// can't answer, the chat says so and points to the teacher.
  Future<bool> send(String text) async {
    final body = text.trim();
    if (body.isEmpty || state.sending || state.detail == null) return false;
    emit(state.copyWith(sending: true, sendError: () => null, replyDraft: () => null, awaitingReply: false));
    var saved = false;
    try {
      final chat = await _ensureChat();
      await for (final event in _api.pilo.streamMessage(chat.id, body)) {
        if (isClosed) return saved;
        switch (event) {
          case StreamMessage(:final message):
            saved = true;
            emit(state.copyWith(messages: [...state.messages, message]));
          case StreamToken(text: final chunk):
            emit(state.copyWith(replyDraft: () => (state.replyDraft ?? '') + chunk));
          case StreamEscalation(:final summary):
            if (summary.trim().isNotEmpty) emit(state.copyWith(escalation: () => summary.trim()));
          case StreamDone(:final message):
            emit(state.copyWith(messages: [...state.messages, message], replyDraft: () => null, awaitingReply: false));
          case StreamError():
            emit(state.copyWith(replyDraft: () => null, awaitingReply: saved));
            if (!saved) throw ApiException(_sendFailed);
          case StreamStep() || StreamCard() || StreamNeedsConfirmation():
            break;
        }
      }
      if (isClosed) return saved;
      if (!saved) throw ApiException(_sendFailed);
      // Cut off mid-reply: the draft goes; the server keeps the full reply for next time.
      emit(state.copyWith(sending: false, replyDraft: () => null));
      return true;
    } on ApiException {
      if (isClosed) return saved;
      emit(state.copyWith(sending: false, replyDraft: () => null, awaitingReply: saved, sendError: saved ? null : () => _sendFailed));
      return saved;
    }
  }

  // ---------------------------------------------------------------------------
  // Asking the teacher
  // ---------------------------------------------------------------------------

  void openHandoff() => emit(state.copyWith(handoffOpen: true, handoffError: () => null));

  void dismissEscalation() => emit(state.copyWith(escalation: () => null));

  void closeHandoff() => emit(state.copyWith(handoffOpen: false, handoffError: () => null));

  /// Sends the doubt only now, on the student's yes, with the chat if they chose to share it.
  Future<bool> sendDoubt(String text, {required bool shareChat}) async {
    final d = state.detail;
    final body = text.trim();
    if (d == null || state.handoffSending) return false;
    if (body.isEmpty) {
      emit(state.copyWith(handoffError: () => 'Write what you want to ask.'));
      return false;
    }
    emit(state.copyWith(handoffSending: true, handoffError: () => null));
    try {
      final note = piloNoteFor(state);
      final chat = state.chat;
      final doubt = await _api.doubts.createDoubt(
        NewDoubtInput(
          classId: d.classId,
          text: body,
          kind: DoubtKind.doubt,
          assignmentId: assignmentId,
          questionId: state.questionId,
          piloNote: note.isEmpty ? null : note,
          piloChatId: chat?.id,
          shareChat: chat != null && shareChat,
        ),
      );
      if (isClosed) return false;
      // Show it as sent straight away; the thread fills in on the next read.
      emit(state.copyWith(handoffSending: false, handoffOpen: false, doubt: _asDetail(doubt), escalation: () => null));
      await refreshDoubt(doubt.id);
      if (!isClosed) _startPolling();
      return true;
    } on ApiException {
      if (!isClosed) emit(state.copyWith(handoffSending: false, handoffError: () => _doubtFailed));
      return false;
    }
  }

  static DoubtDetail _asDetail(Doubt d) => DoubtDetail(
    id: d.id,
    kind: d.kind,
    status: d.status,
    student: d.student,
    classInfo: d.classInfo,
    where: d.where,
    text: d.text,
    language: d.language,
    piloNote: d.piloNote,
    shareChat: d.shareChat,
    piloChatId: d.piloChatId,
    messages: d.messages,
    createdAt: d.createdAt,
    lastMessageAt: d.lastMessageAt,
    answeredAt: d.answeredAt,
  );

  @override
  Future<void> close() async {
    _poll?.cancel();
    if (_saver.hasPending && !state.readOnly) await _saver.flush();
    _saver.dispose();
    return super.close();
  }
}
