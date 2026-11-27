import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';

import '../answers/answer_logic.dart';
import 'draft_saver.dart';
import 'work_items.dart';
import 'work_state.dart';

const loadFailed = "Couldn't load this work. Check your connection and try again.";
const saveFailed = "Couldn't save your answer. Check your connection; it stays here and saves when you're back.";
const photoFailed = "Couldn't add the photo. Check your connection and try again.";
const submitFailed = "Couldn't hand it in. Check your connection and try again.";
const askFailed = "Couldn't send your message. Check your connection and try again.";

/// One piece of the student's work: the attempt with answers saved as they go, hand-in, and the
/// marked result with "Ask about this mark".
class WorkCubit extends Cubit<WorkState> {
  WorkCubit({required this.assignmentId, TarkloApi? api, Duration saveDelay = const Duration(milliseconds: 700)}) : _api = api ?? TarkloApi.instance, super(const WorkState()) {
    _saver = DraftSaver(
      delay: saveDelay,
      save: (questionId, response, flagged) => _api.assignments.saveAnswer(
        assignmentId,
        AnswerInput(questionId: questionId, response: response),
        flagged: flagged,
      ),
      onStatus: _onSaveStatus,
    );
  }

  final int assignmentId;
  final TarkloApi _api;
  late final DraftSaver _saver;

  Future<void> load() async {
    emit(state.copyWith(load: WorkLoad.loading));
    final StudentAssignmentDetail detail;
    try {
      detail = await _api.assignments.myAssignment(assignmentId);
    } on ApiException catch (e) {
      if (!isClosed) emit(state.copyWith(load: WorkLoad.error, loadError: e.statusCode == 404 ? "This work isn't here any more. Your teacher may have removed it." : loadFailed));
      return;
    }
    if (isClosed) return;
    _apply(detail);
    if (detail.submission?.released == true) _loadHistory();
  }

  void _apply(StudentAssignmentDetail detail) {
    final submission = detail.submission;
    final responses = <int, Json>{};
    final flags = <int>{};
    if (submission == null) {
      for (final q in detail.questions) {
        final draft = q.draft;
        if (draft == null) continue;
        responses[q.id] = draft.response;
        if (draft.flagged) flags.add(q.id);
      }
    } else {
      for (final a in submission.answers) {
        responses[a.questionId] = a.response;
      }
    }
    final uploads = {...state.uploads};
    for (final a in submission?.answers ?? const <StudentAnswer>[]) {
      for (final u in a.attachments) {
        uploads[u.id] = u;
      }
    }
    emit(
      state.copyWith(
        load: WorkLoad.loaded,
        detail: detail,
        items: buildItems(detail.questions),
        responses: responses,
        flags: flags,
        uploads: uploads,
        save: SaveStatus.idle,
        saveError: () => null,
      ),
    );
  }

  Future<void> _loadHistory() async {
    try {
      final all = await _api.assignments.myAssignments();
      if (!isClosed) emit(state.copyWith(history: all));
    } on ApiException {
      // "Your last three" is a nicety; the result stands without it.
    }
  }

  // ---------------------------------------------------------------------------
  // Answering
  // ---------------------------------------------------------------------------

  bool get _canEdit => state.view == WorkView.attempt && state.detail != null;

  /// Records [answer] for [questionId] (keeping its working photos) and saves it shortly.
  void answer(int questionId, Json answer) {
    if (!_canEdit) return;
    final current = state.responses[questionId];
    final next = <String, dynamic>{...withoutAttachments(answer), if (attachmentsOf(current).isNotEmpty) 'attachments': attachmentsOf(current)};
    emit(state.copyWith(responses: {...state.responses, questionId: next}));
    _saver.queue(questionId, next, flagged: state.flags.contains(questionId));
  }

  /// Flags every part of [item] to check later, or clears the flag.
  void toggleFlag(WorkItem item) {
    if (!_canEdit) return;
    final on = !item.flagged(state.flags);
    final flags = {...state.flags};
    for (final q in item.parts) {
      on ? flags.add(q.id) : flags.remove(q.id);
    }
    emit(state.copyWith(flags: flags));
    for (final q in item.parts) {
      _saver.queue(q.id, state.responses[q.id] ?? const {}, flagged: on);
    }
  }

  /// Uploads a photo (or PDF) of the working for [questionId] and attaches it to the answer.
  Future<void> addPhoto(int questionId, {required Uint8List bytes, required String name}) async {
    if (!_canEdit) return;
    final problem = workingFileProblem(name, bytes.length);
    if (problem != null) {
      emit(state.copyWith(photoErrors: {...state.photoErrors, questionId: problem}));
      return;
    }
    emit(state.copyWith(photoBusy: {...state.photoBusy, questionId}, photoErrors: {...state.photoErrors}..remove(questionId)));
    try {
      final upload = await uploadWorking(_api, bytes: bytes, name: name, classId: state.detail!.classId);
      if (isClosed) return;
      final current = state.responses[questionId] ?? const <String, dynamic>{};
      final next = {
        ...current,
        'attachments': [...attachmentsOf(current), upload.id],
      };
      emit(state.copyWith(uploads: {...state.uploads, upload.id: upload}, responses: {...state.responses, questionId: next}, photoBusy: {...state.photoBusy}..remove(questionId)));
      _saver.queue(questionId, next, flagged: state.flags.contains(questionId));
    } on ApiException catch (e) {
      if (isClosed) return;
      final message = e.statusCode == 400 ? e.message : photoFailed;
      emit(state.copyWith(photoBusy: {...state.photoBusy}..remove(questionId), photoErrors: {...state.photoErrors, questionId: message}));
    }
  }

  void removePhoto(int questionId, int uploadId) {
    if (!_canEdit) return;
    final current = state.responses[questionId] ?? const <String, dynamic>{};
    final left = attachmentsOf(current).where((id) => id != uploadId).toList();
    final next = {...withoutAttachments(current), if (left.isNotEmpty) 'attachments': left};
    emit(state.copyWith(responses: {...state.responses, questionId: next}));
    _saver.queue(questionId, next, flagged: state.flags.contains(questionId));
  }

  /// Saves anything still queued (the "Try again" beside a failed save).
  Future<bool> saveNow() => _saver.flush();

  void _onSaveStatus(SaveStatus status, {String? error, bool conflict = false}) {
    if (isClosed) return;
    if (conflict) {
      // Handed in elsewhere (another tab or device): show what the teacher has.
      load();
      return;
    }
    emit(state.copyWith(save: status, saveError: () => status == SaveStatus.failed ? saveFailed : null));
  }

  // ---------------------------------------------------------------------------
  // Hand-in
  // ---------------------------------------------------------------------------

  /// Saves what's left, then hands in the saved drafts. True when handed in.
  Future<bool> submit() async {
    if (!_canEdit || state.submitting) return false;
    emit(state.copyWith(submitting: true, submitError: () => null));
    final saved = await _saver.flush();
    if (isClosed) return false;
    if (!saved) {
      if (state.view != WorkView.attempt) return false;
      emit(state.copyWith(submitting: false, submitError: () => "Some answers haven't saved yet, so nothing was handed in. Check your connection and try again."));
      return false;
    }
    try {
      final detail = await _api.assignments.submit(assignmentId);
      if (isClosed) return false;
      emit(state.copyWith(submitting: false));
      _apply(detail);
      return true;
    } on ApiException catch (e) {
      if (isClosed) return false;
      final message = e.statusCode == 409 ? e.message : submitFailed;
      emit(state.copyWith(submitting: false, submitError: () => message));
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // Result
  // ---------------------------------------------------------------------------

  /// "Ask about this mark": a message to the teacher about [questionId]. The mark only changes if
  /// the teacher decides.
  Future<void> askAboutMark(int questionId, String text) async {
    final detail = state.detail;
    final body = text.trim();
    if (detail == null || body.isEmpty) return;
    emit(state.copyWith(queries: {...state.queries, questionId: const MarkQuery(sending: true)}));
    try {
      final doubt = await _api.doubts.createDoubt(
        NewDoubtInput(classId: detail.classId, text: body, kind: DoubtKind.markQuery, assignmentId: assignmentId, questionId: questionId),
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          queries: {
            ...state.queries,
            questionId: MarkQuery(doubtId: doubt.id),
          },
        ),
      );
    } on ApiException {
      if (isClosed) return;
      emit(
        state.copyWith(
          queries: {
            ...state.queries,
            questionId: const MarkQuery(error: askFailed),
          },
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    // Anything typed in the last moment still reaches the server.
    if (_saver.hasPending && state.view == WorkView.attempt) await _saver.flush();
    _saver.dispose();
    return super.close();
  }
}
