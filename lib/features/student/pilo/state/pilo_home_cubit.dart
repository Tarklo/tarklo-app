import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'pilo_home_logic.dart';
import 'pilo_home_state.dart';

String get piloChatsError => t.student.pilo.errors.chats;
String get piloThreadError => t.student.pilo.errors.thread;
String get piloChatMissing => t.student.pilo.errors.chatMissing;
String get piloSendError => t.student.pilo.errors.send;
String get piloContextError => t.student.pilo.errors.context;

/// The Pilo tab: past chats, the open chat and the student's work around it.
///
/// Chats and messages are stored by the server; Pilo's replies stream from the Pilo service through
/// it. When Pilo can't answer, the screen shows Pilo waiting with the not-connected line, never a
/// made-up reply.
class PiloHomeCubit extends Cubit<PiloHomeState> {
  PiloHomeCubit({TarkloApi? api}) : api = api ?? TarkloApi.instance, super(const PiloHomeState());

  final TarkloApi api;

  bool _opened = false;
  int _view = 0;
  int _tempId = -1;

  Future<void> load({int? chatId}) => Future.wait([loadChats(), loadContext(), openChat(chatId)]);

  Future<void> loadChats() async {
    if (state.chatsStatus == PiloLoad.error) emit(state.copyWith(chatsStatus: PiloLoad.loading, chatsError: null));
    try {
      final chats = await api.pilo.listChats();
      if (isClosed) return;
      // Keep a chat made while the list was loading.
      final extra = state.chats.where((c) => !chats.any((x) => x.id == c.id));
      emit(state.copyWith(chatsStatus: PiloLoad.loaded, chats: [...extra, ...chats], chatsError: null));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(chatsStatus: PiloLoad.error, chatsError: piloChatsError));
    }
  }

  /// The student's day and homework. Suggestions fall back to a general one if this fails.
  Future<void> loadContext() async {
    emit(state.copyWith(contextStatus: PiloLoad.loading));
    final results = await Future.wait([_orNull(api.reports.meToday()), _orNull(api.assignments.myAssignments())]);
    if (isClosed) return;
    final today = results[0] as TodayStudent?;
    final work = results[1] as List<StudentAssignment>?;
    emit(state.copyWith(contextStatus: work == null ? PiloLoad.error : PiloLoad.loaded, today: today, assignments: work ?? const []));
  }

  /// Opens a saved chat, or the hello screen when [chatId] is null. The same chat again is a no-op.
  Future<void> openChat(int? chatId, {bool force = false}) async {
    if (_opened && !force && chatId == state.selectedChatId && state.threadStatus != PiloLoad.error) return;
    _opened = true;
    final view = ++_view;
    if (chatId == null) {
      emit(state.copyWith(selectedChatId: null, lines: const [], threadStatus: PiloLoad.loaded, threadError: null, sendError: null, notice: null));
      return;
    }
    emit(state.copyWith(selectedChatId: chatId, lines: const [], threadStatus: PiloLoad.loading, threadError: null, sendError: null, notice: null));
    try {
      final thread = await api.pilo.getChat(chatId);
      if (isClosed || view != _view) return;
      _putChat(thread.chat);
      emit(state.copyWith(lines: [for (final m in thread.messages) PiloLine.of(m)], threadStatus: PiloLoad.loaded));
    } catch (e) {
      if (isClosed || view != _view) return;
      emit(state.copyWith(threadStatus: PiloLoad.error, threadError: e is ApiException && e.statusCode == 404 ? piloChatMissing : piloThreadError));
    }
  }

  /// Sends the student's message (making the chat on the first one) and streams Pilo's reply into
  /// the chat as it arrives. Returns false when the message couldn't be sent, so the composer
  /// keeps the text. When Pilo can't answer, its turn shows the not-connected line.
  Future<bool> send(String raw) async {
    final text = raw.trim();
    if (text.isEmpty || state.sending) return false;
    final temp = PiloLine(id: _tempId--, role: PiloRole.student, text: text, at: DateTime.now(), pending: true);
    final replyId = _tempId--;
    emit(state.copyWith(lines: [...state.lines, temp], sending: true, sendError: null, notice: null, escalation: null));
    var chatId = state.selectedChatId;
    var saved = false;
    try {
      if (chatId == null) {
        final chat = await api.pilo.createChat(title: shortTitle(text), kind: PiloChatKind.text);
        if (isClosed) return false;
        chatId = chat.id;
        _putChat(chat);
        // The new chat becomes the open one; the page moves ?chat= along.
        _view++;
        emit(state.copyWith(selectedChatId: chat.id));
      }
      await for (final event in api.pilo.streamMessage(chatId, text)) {
        if (isClosed) return saved;
        final here = state.selectedChatId == chatId;
        switch (event) {
          case StreamMessage(:final message):
            saved = true;
            final chat = _find(chatId);
            if (chat != null) _putChat(chat.copyWith(preview: text, lastMessageAt: message.createdAt));
            if (here) emit(state.copyWith(lines: _replace(temp.id, PiloLine.of(message))));
          case StreamToken(text: final chunk):
            if (!here) break;
            final line = state.lines.where((l) => l.id == replyId).firstOrNull;
            emit(
              state.copyWith(
                lines: line == null
                    ? [...state.lines, PiloLine(id: replyId, role: PiloRole.pilo, text: chunk, at: DateTime.now(), streaming: true)]
                    : _replace(replyId, line.withText(line.text + chunk)),
              ),
            );
          case StreamEscalation(:final summary):
            if (here && summary.trim().isNotEmpty) {
              emit(
                state.copyWith(
                  escalation: PiloEscalation(summary: summary.trim(), chatId: chatId),
                ),
              );
            }
          case StreamDone(:final message):
            if (here) {
              final exists = state.lines.any((l) => l.id == replyId);
              emit(state.copyWith(lines: exists ? _replace(replyId, PiloLine.of(message)) : [...state.lines, PiloLine.of(message)]));
            }
          case StreamError():
            // Drop a half reply; Pilo's turn then says it couldn't answer.
            if (here) emit(state.copyWith(lines: [...state.lines.where((l) => l.id != replyId)]));
            if (!saved) throw ApiException(piloSendError);
          case StreamStep() || StreamCard() || StreamNeedsConfirmation():
            break;
        }
      }
      if (isClosed) return saved;
      if (!saved) throw ApiException(piloSendError);
      // A reply cut off mid-way is dropped; the server saves the full one for next time.
      emit(state.copyWith(lines: [...state.lines.where((l) => l.id != replyId || !l.streaming)], sending: false));
      return true;
    } catch (_) {
      if (isClosed) return saved;
      if (saved) {
        emit(state.copyWith(lines: [...state.lines.where((l) => l.id != replyId)], sending: false));
        return true;
      }
      emit(state.copyWith(lines: [...state.lines.where((l) => l.id != temp.id && l.id != replyId)], sending: false, sendError: piloSendError));
      return false;
    }
  }

  /// Sends Pilo's suggestion to the teacher as a doubt, with this chat, on the student's yes.
  /// Returns false when the class isn't known here (the screen then points to Doubts) or it fails.
  Future<bool> sendEscalation() async {
    final e = state.escalation;
    if (e == null || e.status == EscalationStatus.sending || e.status == EscalationStatus.sent) return false;
    final classId = escalationClassId(e.chatId);
    if (classId == null) return false;
    final chat = _find(e.chatId);
    emit(state.copyWith(escalation: e.copyWith(status: EscalationStatus.sending)));
    try {
      await api.doubts.createDoubt(
        NewDoubtInput(
          classId: classId,
          text: e.summary,
          kind: DoubtKind.doubt,
          assignmentId: chat?.assignmentId,
          questionId: chat?.questionId,
          piloChatId: e.chatId,
          shareChat: true,
        ),
      );
      if (!isClosed) emit(state.copyWith(escalation: e.copyWith(status: EscalationStatus.sent)));
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(escalation: e.copyWith(status: EscalationStatus.failed)));
      return false;
    }
  }

  void dismissEscalation() => emit(state.copyWith(escalation: null));

  /// The class a doubt from this chat goes to: its assignment's class, or the only class the
  /// student has work in. Null when it can't be told.
  int? escalationClassId(int chatId) {
    final chat = _find(chatId);
    final work = state.assignments;
    if (chat?.assignmentId != null) {
      for (final a in work) {
        if (a.id == chat!.assignmentId) return a.classId;
      }
    }
    final classes = {for (final a in work) a.classId};
    return classes.length == 1 ? classes.single : null;
  }

  List<PiloLine> _replace(int id, PiloLine line) => [for (final l in state.lines) l.id == id ? line : l];

  /// Photo and voice need the Pilo service: show the not-connected line where it was asked.
  void showNotice(PiloNotice notice) => emit(state.copyWith(notice: notice));

  void dismissNotice() => emit(state.copyWith(notice: null));

  static Future<Object?> _orNull(Future<Object?> f) async {
    try {
      return await f;
    } catch (_) {
      return null;
    }
  }

  PiloChat? _find(int id) {
    for (final c in state.chats) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// Adds or replaces [chat], newest activity first.
  void _putChat(PiloChat chat) {
    final chats = [chat, ...state.chats.where((c) => c.id != chat.id)]..sort((a, b) => b.lastMessageAt.compareTo(a.lastMessageAt));
    emit(state.copyWith(chats: chats));
  }
}
