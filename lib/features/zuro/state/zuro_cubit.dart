import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'zuro_models.dart';
import 'zuro_state.dart';

const chatsLoadError = "Couldn't load your chats. Check your connection and try again.";
const threadLoadError = "Couldn't open this chat. Check your connection and try again.";
const chatMissingError = "This chat isn't here any more. It may have been deleted.";
const sendError = "Couldn't send your message. Check your connection and try again.";
const contextSaveError = "Couldn't update what Zuro is using. Check your connection and try again.";
const renameError = "Couldn't rename the chat. Check your connection and try again.";
const deleteError = "Couldn't delete the chat. Check your connection and try again.";
const docsLoadError = "Couldn't load your documents. Check your connection and try again.";

/// Chats, the open conversation, its context and the teacher's documents.
///
/// Replies come from the Zuro service, which isn't connected yet: `sendMessage` stores the
/// teacher's message and answers `reply: null`. The screen then shows Zuro reading for a
/// moment and an inline "not connected" line, never a made-up answer.
class ZuroCubit extends Cubit<ZuroState> {
  ZuroCubit({
    TarkloApi? api,
    this.processingHold = const Duration(milliseconds: 900),
    this.undoWindow = const Duration(seconds: 6),
    this.searchDebounce = const Duration(milliseconds: 250),
  }) : api = api ?? TarkloApi.instance,
       super(const ZuroState());

  final TarkloApi api;

  /// Zuro shows `processing` at least this long, so the mascot holds a state (brand book: ≥ 600 ms).
  final Duration processingHold;

  /// A deleted chat waits this long for Undo before the server deletes it.
  final Duration undoWindow;
  final Duration searchDebounce;

  Timer? _searchTimer, _phaseTimer, _highlightTimer;
  final Map<int, Timer> _pendingDeletes = {};
  final Map<int, (ChatSummary, int)> _deleted = {};
  final Map<String, Future<Object>> _cache = {};
  bool _opened = false;
  int _seq = 0;

  /// Bumps whenever another chat is opened, so late results for the old one are set aside.
  int _view = 0;

  /// Bumps on Stop, so a late answer to the stopped message doesn't wake Zuro again.
  int _sendGen = 0;
  int _listGen = 0;

  Future<void> load({int? chatId}) => Future.wait([loadChats(), loadDocuments(), _loadGreeting(), openChat(chatId)]);

  // -------------------------------------------------------------------------
  // Chats
  // -------------------------------------------------------------------------

  Future<void> loadChats() async {
    final gen = ++_listGen;
    final q = state.query.trim();
    emit(state.copyWith(chatsStatus: state.chatsStatus == LoadStatus.error ? LoadStatus.loading : null, chatsError: null, searching: q.isNotEmpty));
    try {
      final chats = await api.zuro.listChats(q: q.isEmpty ? null : q);
      if (isClosed || gen != _listGen) return;
      emit(
        state.copyWith(
          chatsStatus: LoadStatus.loaded,
          chats: [
            for (final c in chats)
              if (!_pendingDeletes.containsKey(c.id)) c,
          ],
          searching: false,
        ),
      );
    } catch (_) {
      if (isClosed || gen != _listGen) return;
      emit(state.copyWith(chatsStatus: LoadStatus.error, chatsError: chatsLoadError, searching: false));
    }
  }

  /// Searches titles and message text on the server, a moment after the teacher stops typing.
  void search(String q) {
    if (q == state.query) return;
    emit(state.copyWith(query: q, searching: true));
    _searchTimer?.cancel();
    _searchTimer = Timer(searchDebounce, loadChats);
  }

  void startRename(int chatId) => emit(state.copyWith(renamingChatId: chatId, listError: null));

  void cancelRename() => emit(state.copyWith(renamingChatId: null));

  Future<void> renameChat(int chatId, String raw) async {
    final title = raw.trim();
    final chat = _find(chatId);
    emit(state.copyWith(renamingChatId: null));
    if (chat == null || title.isEmpty || title == chat.title) return;
    _putChat(chat.copyWith(title: title));
    try {
      await api.zuro.updateChat(chatId, title: title);
    } catch (_) {
      if (isClosed) return;
      final now = _find(chatId);
      if (now != null) _putChat(now.copyWith(title: chat.title));
      emit(state.copyWith(listError: renameError));
    }
  }

  /// Removes the chat at once; the server delete waits [undoWindow] so [undoDelete] can bring it back.
  void deleteChat(int chatId) {
    final index = state.chats.indexWhere((c) => c.id == chatId);
    if (index < 0) return;
    _deleted[chatId] = (state.chats[index], index);
    emit(state.copyWith(chats: [...state.chats]..removeAt(index), listError: null, renamingChatId: null));
    if (state.selectedChatId == chatId) openChat(null, force: true);
    _pendingDeletes[chatId]?.cancel();
    _pendingDeletes[chatId] = Timer(undoWindow, () => _commitDelete(chatId));
  }

  void undoDelete(int chatId) {
    _pendingDeletes.remove(chatId)?.cancel();
    final entry = _deleted.remove(chatId);
    if (entry == null || isClosed) return;
    _restore(entry);
  }

  Future<void> _commitDelete(int chatId) async {
    _pendingDeletes.remove(chatId);
    final entry = _deleted.remove(chatId);
    try {
      await api.zuro.deleteChat(chatId);
    } catch (_) {
      if (isClosed || entry == null) return;
      _restore(entry);
      emit(state.copyWith(listError: deleteError));
    }
  }

  void _restore((ChatSummary, int) entry) {
    final chats = [...state.chats.where((c) => c.id != entry.$1.id)];
    chats.insert(math.min(entry.$2, chats.length), entry.$1);
    emit(state.copyWith(chats: chats));
  }

  void dismissListError() => emit(state.copyWith(listError: null));

  // -------------------------------------------------------------------------
  // The open chat
  // -------------------------------------------------------------------------

  /// Opens a saved chat, or a new one when [chatId] is null. Same chat again is a no-op unless [force].
  Future<void> openChat(int? chatId, {bool force = false}) async {
    if (_opened && !force && chatId == state.selectedChatId && state.threadStatus != LoadStatus.error) return;
    _opened = true;
    final view = ++_view;
    _phaseTimer?.cancel();
    if (chatId == null) {
      emit(
        state.copyWith(
          selectedChatId: null,
          threadView: view,
          current: null,
          items: const [],
          threadStatus: LoadStatus.loaded,
          threadError: null,
          phase: ZuroPhase.idle,
          draftContext: const [],
          contextError: null,
          freshChatId: null,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        selectedChatId: chatId,
        threadView: view,
        current: _find(chatId),
        items: const [],
        threadStatus: LoadStatus.loading,
        threadError: null,
        phase: ZuroPhase.idle,
        contextError: null,
        renamingChatId: null,
      ),
    );
    try {
      final thread = await api.zuro.getChat(chatId);
      if (isClosed || view != _view) return;
      emit(state.copyWith(current: thread.chat, items: itemsFromMessages(thread.messages), threadStatus: LoadStatus.loaded));
    } catch (e) {
      if (isClosed || view != _view) return;
      emit(state.copyWith(threadStatus: LoadStatus.error, threadError: e is ApiException && e.statusCode == 404 ? chatMissingError : threadLoadError));
    }
  }

  Future<void> retryThread() => openChat(state.selectedChatId, force: true);

  /// Sends the teacher's message. A new chat is created first and opened.
  Future<void> send(String raw) async {
    final text = raw.trim();
    if (text.isEmpty || state.phase.busy || state.threadStatus != LoadStatus.loaded) return;
    final view = _view;
    final gen = ++_sendGen;
    final key = 'local${_seq++}';
    final started = DateTime.now();
    final chips = state.context;
    var chatId = state.selectedChatId;
    _phaseTimer?.cancel();
    emit(
      state.copyWith(
        items: [
          ...state.items,
          TeacherItem(key: key, text: text, status: SendStatus.sending),
        ],
        phase: ZuroPhase.processing,
      ),
    );
    try {
      if (chatId == null) {
        final chat = await api.zuro.createChat(context: chips.isEmpty ? null : chips);
        if (isClosed) return;
        chatId = chat.id;
        _putChat(chat, top: true);
        if (view == _view) emit(state.copyWith(selectedChatId: chat.id, current: chat, draftContext: const [], freshChatId: chat.id));
      }
      final sent = await api.zuro.sendMessage(chatId, text: text, context: chips.isEmpty ? null : chips);
      await _hold(started);
      if (isClosed) return;
      _touchChat(chatId, sent.message);
      if (view != _view) return;
      final stopped = gen != _sendGen;
      final items = _updateItem(key, (t) => t.copyWith(message: sent.message, status: stopped ? SendStatus.stopped : SendStatus.sent));
      final reply = sent.reply;
      if (stopped) {
        emit(state.copyWith(items: items));
      } else if (reply == null) {
        emit(state.copyWith(items: [...items, NoticeItem('n$key')], phase: ZuroPhase.waiting));
      } else {
        emit(state.copyWith(items: [...items, ZuroItem(reply)], phase: ZuroPhase.working));
        _phaseTimer = Timer(const Duration(milliseconds: 600), () {
          if (isClosed || state.phase != ZuroPhase.working) return;
          emit(state.copyWith(phase: ZuroPhase.done));
          _phaseTimer = Timer(const Duration(milliseconds: 1600), () {
            if (!isClosed && state.phase == ZuroPhase.done) emit(state.copyWith(phase: ZuroPhase.idle));
          });
        });
      }
    } catch (_) {
      if (isClosed || view != _view) return;
      emit(
        state.copyWith(
          items: _updateItem(key, (t) => t.copyWith(status: SendStatus.failed, error: sendError)),
          phase: gen == _sendGen ? ZuroPhase.idle : null,
        ),
      );
    }
  }

  /// Sends a failed message again.
  Future<void> retrySend(String key) async {
    final item = state.items.whereType<TeacherItem>().where((t) => t.key == key && t.status == SendStatus.failed).firstOrNull;
    if (item == null || state.phase.busy) return;
    emit(state.copyWith(items: [...state.items.where((i) => i.key != key)]));
    await send(item.text);
  }

  /// Stops waiting for Zuro. Any state drops to ready on cancel.
  void stop() {
    if (!state.phase.busy) return;
    _sendGen++;
    _phaseTimer?.cancel();
    emit(state.copyWith(phase: ZuroPhase.idle));
  }

  /// An AI-only action was used (try again, save to a bank…): Zuro waits on its service.
  void zuroUnavailable() {
    if (state.phase.busy) return;
    _phaseTimer?.cancel();
    emit(state.copyWith(phase: ZuroPhase.waiting));
  }

  /// The teacher is typing again: Zuro is free.
  void settle() {
    if (state.phase == ZuroPhase.waiting) emit(state.copyWith(phase: ZuroPhase.idle));
  }

  // -------------------------------------------------------------------------
  // Context
  // -------------------------------------------------------------------------

  Future<void> addContext(ContextChip chip) async {
    final now = state.context;
    if (now.any((c) => sameChip(c, chip))) return;
    await _setContext([...now, chip]);
  }

  /// Returns where the chip was, for Undo.
  Future<int> removeContext(ContextChip chip) async {
    final now = state.context;
    final index = now.indexWhere((c) => sameChip(c, chip));
    if (index < 0) return -1;
    await _setContext([...now]..removeAt(index));
    return index;
  }

  Future<void> restoreContext(ContextChip chip, int index) async {
    final now = state.context;
    if (now.any((c) => sameChip(c, chip))) return;
    await _setContext([...now]..insert(index.clamp(0, now.length), chip));
  }

  Future<void> _setContext(List<ContextChip> next) async {
    if (state.isNewChat) {
      emit(state.copyWith(draftContext: next, contextError: null));
      return;
    }
    final chat = state.current;
    if (chat == null) return;
    final before = chat.context;
    _putChat(chat.copyWith(context: next));
    emit(state.copyWith(contextError: null));
    try {
      await api.zuro.updateChat(chat.id, context: next);
    } catch (_) {
      if (isClosed) return;
      final now = state.current?.id == chat.id ? state.current : _find(chat.id);
      if (now != null) _putChat(now.copyWith(context: before));
      emit(state.copyWith(contextError: contextSaveError));
    }
  }

  // Sources for the + menu, loaded once per page.
  Future<List<ClassSummary>> classes() => _once('classes', () => api.classes.listClasses());

  Future<List<ClassStudent>> students(int classId) => _once('students$classId', () => api.classes.listStudents(classId));

  Future<List<AssignmentSummary>> assignments(int classId) => _once('assignments$classId', () => api.assignments.listClassAssignments(classId));

  // -------------------------------------------------------------------------
  // Documents
  // -------------------------------------------------------------------------

  Future<void> loadDocuments() async {
    emit(state.copyWith(docsStatus: state.docsStatus == LoadStatus.error ? LoadStatus.loading : null, docsError: null));
    try {
      final docs = await api.zuro.listDocuments();
      if (isClosed) return;
      emit(state.copyWith(docsStatus: LoadStatus.loaded, docs: docs));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(docsStatus: LoadStatus.error, docsError: docsLoadError));
    }
  }

  /// Stores the document's details (the file itself goes to Zuro once it's connected).
  Future<ZuroDocument?> uploadDocument({required String name, required String mimeType, required int sizeBytes}) async {
    emit(state.copyWith(uploading: true, docActionError: null));
    try {
      final doc = await api.zuro.createDocument(name: name, mimeType: mimeType, sizeBytes: sizeBytes);
      if (isClosed) return doc;
      emit(state.copyWith(uploading: false, docs: [doc, ...state.docs], docsStatus: LoadStatus.loaded));
      highlightDocument(doc.id);
      return doc;
    } catch (_) {
      if (isClosed) return null;
      emit(state.copyWith(uploading: false, docActionError: "Couldn't upload $name. Check your connection and try again."));
      return null;
    }
  }

  void uploadFailed(String message) => emit(state.copyWith(uploading: false, docActionError: message));

  Future<void> deleteDocument(int documentId) async {
    final index = state.docs.indexWhere((d) => d.id == documentId);
    if (index < 0) return;
    final doc = state.docs[index];
    emit(state.copyWith(docs: [...state.docs]..removeAt(index), docActionError: null));
    try {
      await api.zuro.deleteDocument(documentId);
    } catch (_) {
      if (isClosed) return;
      final docs = [...state.docs]..insert(math.min(index, state.docs.length), doc);
      emit(state.copyWith(docs: docs, docActionError: "Couldn't delete ${doc.name}. Check your connection and try again."));
    }
  }

  /// Flashes a document row (a source chip pointed at it, or it was just uploaded).
  void highlightDocument(int documentId) {
    _highlightTimer?.cancel();
    emit(state.copyWith(highlightDocId: documentId));
    _highlightTimer = Timer(const Duration(milliseconds: 1400), () {
      if (!isClosed) emit(state.copyWith(highlightDocId: null));
    });
  }

  // -------------------------------------------------------------------------
  // Helpers
  // -------------------------------------------------------------------------

  Future<void> _loadGreeting() async {
    final results = await Future.wait<Object?>([
      api.reports.homeToday().then<Object?>((v) => v, onError: (Object _) => null),
      classes().then<Object?>((v) => v, onError: (Object _) => null),
    ]);
    if (isClosed) return;
    final today = results[0] as HomeToday?;
    final classList = results[1] as List<ClassSummary>? ?? const [];
    final first = today?.teacher.firstName.trim() ?? '';
    emit(
      state.copyWith(
        suggestions: buildSuggestions(today: today, classes: classList),
        firstName: first.isEmpty ? null : first,
      ),
    );
  }

  Future<T> _once<T extends Object>(String key, Future<T> Function() load) async {
    final hit = _cache[key];
    if (hit != null) return await hit as T;
    final future = load();
    _cache[key] = future;
    try {
      return await future;
    } catch (_) {
      _cache.remove(key);
      rethrow;
    }
  }

  Future<void> _hold(DateTime started) async {
    final left = processingHold - DateTime.now().difference(started);
    if (left > Duration.zero) await Future<void>.delayed(left);
  }

  ChatSummary? _find(int chatId) => state.chats.where((c) => c.id == chatId).firstOrNull ?? (state.current?.id == chatId ? state.current : null);

  /// Replaces a chat in the list (and the open one), or adds it on top.
  void _putChat(ChatSummary chat, {bool top = false}) {
    final chats = [...state.chats];
    final i = chats.indexWhere((c) => c.id == chat.id);
    if (i >= 0) {
      chats[i] = chat;
      if (top && i > 0) chats.insert(0, chats.removeAt(i));
    } else if (top || state.query.trim().isEmpty) {
      chats.insert(0, chat);
    }
    emit(state.copyWith(chats: chats, current: state.current?.id == chat.id || state.selectedChatId == chat.id ? chat : state.current));
  }

  /// After a message: new preview and time, and the server's first-message title.
  void _touchChat(int chatId, ChatMessage message) {
    final chat = _find(chatId);
    if (chat == null) return;
    _putChat(
      chat.copyWith(
        title: chat.title == newChatTitle || chat.title.isEmpty ? titleFromMessage(message.text) : null,
        preview: previewOf(message.text),
        lastMessageAt: message.createdAt,
      ),
      top: true,
    );
  }

  List<ThreadItem> _updateItem(String key, TeacherItem Function(TeacherItem t) update) => [
    for (final i in state.items)
      if (i is TeacherItem && i.key == key) update(i) else i,
  ];

  @override
  Future<void> close() {
    _searchTimer?.cancel();
    _phaseTimer?.cancel();
    _highlightTimer?.cancel();
    // Leaving the page ends the Undo window: delete for real.
    for (final id in _pendingDeletes.keys.toList()) {
      _pendingDeletes.remove(id)?.cancel();
      _deleted.remove(id);
      unawaited(api.zuro.deleteChat(id).catchError((Object _) {}));
    }
    return super.close();
  }
}
