import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'pilo_home_logic.dart';
import 'pilo_home_state.dart';

const piloChatsError = "Couldn't load your chats. Check your connection and try again.";
const piloThreadError = "Couldn't open this chat. Check your connection and try again.";
const piloChatMissing = "This chat isn't here any more.";
const piloSendError = "Couldn't send your message. Check your connection and try again.";
const piloContextError = "Couldn't load your practice sets. Check your connection and try again.";

/// The Pilo tab: past chats, the open chat and the student's work around it.
///
/// Chats and the student's messages are stored by the server. Pilo's replies need the Pilo
/// service, which isn't connected: `sendMessage` answers `reply: null` and the screen shows Pilo
/// waiting with the not-connected line, never a made-up reply.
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

  /// Stores the student's message (making the chat on the first one). Returns false when it
  /// couldn't be sent, so the composer keeps the text.
  Future<bool> send(String raw) async {
    final text = raw.trim();
    if (text.isEmpty || state.sending) return false;
    final temp = PiloLine(id: _tempId--, role: PiloRole.student, text: text, at: DateTime.now(), pending: true);
    emit(state.copyWith(lines: [...state.lines, temp], sending: true, sendError: null, notice: null));
    var chatId = state.selectedChatId;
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
      final sent = await api.pilo.sendMessage(chatId, text);
      if (isClosed) return true;
      final chat = _find(chatId);
      if (chat != null) _putChat(chat.copyWith(preview: text, lastMessageAt: sent.message.createdAt));
      if (state.selectedChatId == chatId) {
        emit(
          state.copyWith(
            lines: [
              for (final l in state.lines)
                if (l.id == temp.id) PiloLine.of(sent.message) else l,
              if (sent.reply != null) PiloLine.of(sent.reply!),
            ],
            sending: false,
          ),
        );
      } else {
        emit(state.copyWith(sending: false));
      }
      return true;
    } catch (_) {
      if (isClosed) return false;
      emit(state.copyWith(lines: [...state.lines.where((l) => l.id != temp.id)], sending: false, sendError: piloSendError));
      return false;
    }
  }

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
