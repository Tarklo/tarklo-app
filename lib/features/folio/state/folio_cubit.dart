import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'folio_models.dart';
import 'folio_state.dart';

// The lines the screen shows when something fails. Read when the error is set, in the language showing then.
String get chatsLoadError => t.folio.errors.chatsLoad;
String get threadLoadError => t.folio.errors.threadLoad;
String get chatMissingError => t.folio.errors.chatMissing;
String get sendError => t.folio.errors.send;
String get contextSaveError => t.folio.errors.contextSave;
String get renameError => t.folio.errors.rename;
String get deleteError => t.folio.errors.delete;
String get docsLoadError => t.folio.errors.docsLoad;

/// Chats, the open conversation, its context and the teacher's documents.
///
/// Replies stream from the Folio service through the server: the reply grows token by token, with
/// steps, a result card and read-backs for changes. When the AI can't answer, the screen shows
/// Folio waiting with an inline "not connected" line, never a made-up answer.
class FolioCubit extends Cubit<FolioState> {
  FolioCubit({
    TarkloApi? api,
    this.processingHold = const Duration(milliseconds: 900),
    this.undoWindow = const Duration(seconds: 6),
    this.searchDebounce = const Duration(milliseconds: 250),
  }) : api = api ?? TarkloApi.instance,
       super(const FolioState());

  final TarkloApi api;

  /// Folio shows `processing` at least this long, so the mascot holds a state (brand book: ≥ 600 ms).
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

  /// Bumps on Stop, so a late answer to the stopped message doesn't wake Folio again.
  int _sendGen = 0;
  int _listGen = 0;

  /// The reply being streamed, so Stop and leaving the chat can cancel it.
  StreamIterator<ChatStreamEvent<ChatMessage>>? _reply;

  /// The teacher message whose reply is on its way, so Stop can mark it.
  String? _activeKey;

  Future<void> load({int? chatId}) => Future.wait([loadChats(), loadDocuments(), _loadGreeting(), openChat(chatId)]);

  // -------------------------------------------------------------------------
  // Chats
  // -------------------------------------------------------------------------

  Future<void> loadChats() async {
    final gen = ++_listGen;
    final q = state.query.trim();
    emit(state.copyWith(chatsStatus: state.chatsStatus == LoadStatus.error ? LoadStatus.loading : null, chatsError: null, searching: q.isNotEmpty));
    try {
      final chats = await api.folio.listChats(q: q.isEmpty ? null : q);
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
      await api.folio.updateChat(chatId, title: title);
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
      await api.folio.deleteChat(chatId);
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
    // Leaving a chat mid-reply stops listening; the server still saves the reply.
    if (_reply != null) _cancelReply();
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
          phase: FolioPhase.idle,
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
        phase: FolioPhase.idle,
        contextError: null,
        renamingChatId: null,
      ),
    );
    try {
      final thread = await api.folio.getChat(chatId);
      if (isClosed || view != _view) return;
      emit(state.copyWith(current: thread.chat, items: itemsFromMessages(thread.messages), threadStatus: LoadStatus.loaded));
    } catch (e) {
      if (isClosed || view != _view) return;
      emit(state.copyWith(threadStatus: LoadStatus.error, threadError: e is ApiException && e.statusCode == 404 ? chatMissingError : threadLoadError));
    }
  }

  Future<void> retryThread() => openChat(state.selectedChatId, force: true);

  /// Picks up messages saved while the chat was open, without a loading state: a practice set
  /// Folio finished in the background lands in the chat while the teacher is looking at it.
  /// Does nothing while a reply is streaming or the thread isn't loaded.
  Future<void> refreshThread() async {
    final chatId = state.selectedChatId;
    if (chatId == null || _reply != null || _activeKey != null || state.threadStatus != LoadStatus.loaded) return;
    final view = _view;
    final shown = state.items.length;
    try {
      final thread = await api.folio.getChat(chatId);
      if (isClosed || view != _view || _reply != null || _activeKey != null) return;
      final items = itemsFromMessages(thread.messages);
      // Only ever add: never drop something the screen shows that the server hasn't caught up on.
      if (items.length <= shown || state.items.length != shown) return;
      emit(state.copyWith(current: thread.chat, items: items));
      if (thread.messages.isNotEmpty) _touchChat(chatId, thread.messages.last);
    } catch (_) {
      // A quiet refresh; the next one will try again.
    }
  }

  /// Sends the teacher's message (creating and opening a new chat first) and streams Folio's reply
  /// into the thread as it is written. When the AI can't answer, the not-connected notice shows
  /// instead, never a made-up reply.
  Future<void> send(String raw) async {
    final text = raw.trim();
    if (text.isEmpty || state.phase.busy || state.threadStatus != LoadStatus.loaded) return;
    final view = _view;
    final gen = ++_sendGen;
    final key = 'local${_seq++}';
    final replyKey = 'r$key';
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
        phase: FolioPhase.processing,
      ),
    );
    _activeKey = key;
    var saved = false, finished = false, hasReply = false;
    bool live() => !isClosed && gen == _sendGen && view == _view;
    StreamIterator<ChatStreamEvent<ChatMessage>>? reply;

    // The reply row appears with the first sign of an answer, after Folio has held "reading".
    Future<bool> ensureReply() async {
      if (hasReply) return true;
      await _hold(started);
      if (!live()) return false;
      hasReply = true;
      emit(
        state.copyWith(
          items: [
            ...state.items,
            StreamingItem(key: replyKey),
          ],
          phase: FolioPhase.working,
        ),
      );
      return true;
    }

    try {
      if (chatId == null) {
        final chat = await api.folio.createChat(context: chips.isEmpty ? null : chips);
        if (isClosed) return;
        chatId = chat.id;
        _putChat(chat, top: true);
        if (view == _view) emit(state.copyWith(selectedChatId: chat.id, current: chat, draftContext: const [], freshChatId: chat.id));
      }
      if (!live()) {
        if (!isClosed && view == _view) emit(state.copyWith(items: _updateItem(key, (t) => t.copyWith(status: SendStatus.stopped))));
        return;
      }
      reply = _reply = StreamIterator(api.folio.streamMessage(chatId, text: text, context: chips.isEmpty ? null : chips));
      while (await reply.moveNext()) {
        if (!live()) break;
        switch (reply.current) {
          case StreamMessage(:final message):
            saved = true;
            _touchChat(chatId, message);
            emit(
              state.copyWith(
                items: _updateItem(key, (t) => t.copyWith(message: message, status: SendStatus.sent)),
              ),
            );
          case StreamToken(text: final chunk):
            if (await ensureReply()) _updateReply(replyKey, (r) => r.copyWith(text: r.text + chunk));
          case StreamStep(text: final step):
            if (await ensureReply()) _updateReply(replyKey, (r) => r.copyWith(steps: [...r.steps, step]));
          case StreamCard(:final card):
            if (await ensureReply()) _updateReply(replyKey, (r) => r.copyWith(card: card));
          case StreamNeedsConfirmation(:final actionId, :final readBack):
            if (await ensureReply()) {
              emit(
                state.copyWith(
                  items: [
                    ...state.items,
                    ConfirmItem(key: 'c$key', actionId: actionId, readBack: readBack),
                  ],
                ),
              );
            }
          case StreamEscalation():
            break;
          case StreamDone(:final message):
            finished = true;
            await _hold(started);
            if (!live()) break;
            _landReply(replyKey, message, hasReply);
            _touchChat(chatId, message);
          case StreamError(:final unavailable):
            finished = true;
            await _hold(started);
            if (!live()) break;
            if (!saved) {
              emit(
                state.copyWith(
                  items: _updateItem(key, (t) => t.copyWith(status: SendStatus.failed, error: sendError)),
                  phase: FolioPhase.idle,
                ),
              );
            } else if (unavailable) {
              final items = [
                for (final i in state.items)
                  if (i is StreamingItem && i.key == replyKey)
                    if (i.isEmpty) null else i.copyWith(status: ReplyStatus.cutOff)
                  else
                    i,
              ].whereType<ThreadItem>().toList();
              emit(state.copyWith(items: [...items, NoticeItem('n$key')], phase: FolioPhase.waiting));
            } else {
              if (!hasReply) {
                emit(
                  state.copyWith(
                    items: [
                      ...state.items,
                      StreamingItem(key: replyKey),
                    ],
                  ),
                );
              }
              _updateReply(replyKey, (r) => r.copyWith(status: ReplyStatus.failed));
              emit(state.copyWith(phase: FolioPhase.idle));
            }
        }
        if (finished) break;
      }
      if (!finished && live()) _endedEarly(key, replyKey, saved: saved, hasReply: hasReply);
    } catch (_) {
      if (!live()) return;
      _endedEarly(key, replyKey, saved: saved, hasReply: hasReply);
    } finally {
      if (_activeKey == key) _activeKey = null;
      if (identical(_reply, reply)) _reply = null;
      if (reply != null) unawaited(reply.cancel());
    }
  }

  /// The stream stopped without `done` or `error`: the message never got there, or the
  /// connection dropped mid-reply (the server still saves the reply; reopening shows it).
  void _endedEarly(String key, String replyKey, {required bool saved, required bool hasReply}) {
    if (!saved) {
      emit(
        state.copyWith(
          items: _updateItem(key, (t) => t.copyWith(status: SendStatus.failed, error: sendError)),
          phase: FolioPhase.idle,
        ),
      );
      return;
    }
    if (!hasReply) {
      emit(
        state.copyWith(
          items: [
            ...state.items,
            StreamingItem(key: replyKey),
          ],
        ),
      );
    }
    _updateReply(replyKey, (r) => r.copyWith(status: ReplyStatus.cutOff));
    emit(state.copyWith(phase: FolioPhase.idle));
  }

  /// The saved reply replaces the streaming row (same key, so it doesn't re-animate).
  void _landReply(String replyKey, ChatMessage message, bool hasReply) {
    final saved = FolioItem(message, key: replyKey);
    final items = hasReply ? [for (final i in state.items) i.key == replyKey ? saved : i] : [...state.items, saved];
    emit(state.copyWith(items: items, phase: FolioPhase.working));
    _phaseTimer = Timer(const Duration(milliseconds: 600), () {
      if (isClosed || state.phase != FolioPhase.working) return;
      emit(state.copyWith(phase: FolioPhase.done));
      _phaseTimer = Timer(const Duration(milliseconds: 1600), () {
        if (!isClosed && state.phase == FolioPhase.done) emit(state.copyWith(phase: FolioPhase.idle));
      });
    });
  }

  void _updateReply(String replyKey, StreamingItem Function(StreamingItem r) update) => emit(
    state.copyWith(
      items: [
        for (final i in state.items)
          if (i is StreamingItem && i.key == replyKey) update(i) else i,
      ],
    ),
  );

  /// Answers a read-back: Confirm sends "yes", Cancel sends "no". Only a pending one, when Folio is free.
  Future<void> answerConfirmation(String key, {required bool yes}) async {
    final item = state.items.whereType<ConfirmItem>().where((c) => c.key == key && c.status == ConfirmStatus.pending).firstOrNull;
    if (item == null || state.phase.busy) return;
    emit(
      state.copyWith(
        items: [
          for (final i in state.items)
            if (i.key == key) item.copyWith(status: yes ? ConfirmStatus.confirmed : ConfirmStatus.cancelled) else i,
        ],
      ),
    );
    await send(yes ? 'yes' : 'no');
  }

  /// Approves or rejects a change Folio proposed in a voice call (an approval card). The card's
  /// message is replaced by its new status and Folio's "Done" reply follows it. Returns why it
  /// didn't work, or null.
  Future<String?> decideApproval(ChatMessage message, {required bool approve}) async {
    final chatId = state.selectedChatId;
    final proposal = ApprovalProposal.of(message.card);
    if (chatId == null || proposal == null) return null;
    try {
      final (updated, reply) = await api.folio.decideApproval(chatId, proposal.actionId, approve: approve);
      if (isClosed) return null;
      final items = <ThreadItem>[];
      for (final i in state.items) {
        if (i is FolioItem && i.message.id == message.id) {
          items.add(FolioItem(updated, key: i.key));
          if (reply != null) items.add(FolioItem(reply));
        } else {
          items.add(i);
        }
      }
      emit(state.copyWith(items: items));
      if (reply != null) _touchChat(chatId, reply);
      return null;
    } on ApiException catch (e) {
      // A 409 means it was decided elsewhere: show the latest.
      if (e.statusCode == 409) unawaited(refreshThread());
      return e.message;
    } catch (_) {
      return t.folio.approval.failed;
    }
  }

  /// Sends a failed message again.
  Future<void> retrySend(String key) async {
    final item = state.items.whereType<TeacherItem>().where((t) => t.key == key && t.status == SendStatus.failed).firstOrNull;
    if (item == null || state.phase.busy) return;
    emit(state.copyWith(items: [...state.items.where((i) => i.key != key)]));
    await send(item.text);
  }

  /// Stops Folio: the reply stream is cancelled and Folio drops to ready. What arrived stays,
  /// marked stopped.
  void stop() {
    if (!state.phase.busy) return;
    _cancelReply();
    emit(
      state.copyWith(
        items: [
          for (final i in state.items)
            switch (i) {
              TeacherItem(status: SendStatus.sending || SendStatus.sent) when i.key == _activeKey => i.copyWith(status: SendStatus.stopped),
              TeacherItem(status: SendStatus.sending) => i.copyWith(status: SendStatus.stopped),
              StreamingItem(status: ReplyStatus.streaming) => i.copyWith(status: ReplyStatus.stopped),
              _ => i,
            },
        ],
        phase: FolioPhase.idle,
      ),
    );
  }

  void _cancelReply() {
    _sendGen++;
    _phaseTimer?.cancel();
    final reply = _reply;
    _reply = null;
    if (reply != null) unawaited(reply.cancel());
  }

  /// An AI-only action was used (try again, save to a bank…): Folio waits on its service.
  void folioUnavailable() {
    if (state.phase.busy) return;
    _phaseTimer?.cancel();
    emit(state.copyWith(phase: FolioPhase.waiting));
  }

  /// The teacher is typing again: Folio is free.
  void settle() {
    if (state.phase == FolioPhase.waiting) emit(state.copyWith(phase: FolioPhase.idle));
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
      await api.folio.updateChat(chat.id, context: next);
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
      final docs = await api.folio.listDocuments();
      if (isClosed) return;
      emit(state.copyWith(docsStatus: LoadStatus.loaded, docs: docs));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(docsStatus: LoadStatus.error, docsError: docsLoadError));
    }
  }

  /// Stores the document's details (the file itself goes to Folio once it's connected).
  Future<FolioDocument?> uploadDocument({required String name, required String mimeType, required int sizeBytes}) async {
    emit(state.copyWith(uploading: true, docActionError: null));
    try {
      final doc = await api.folio.createDocument(name: name, mimeType: mimeType, sizeBytes: sizeBytes);
      if (isClosed) return doc;
      emit(state.copyWith(uploading: false, docs: [doc, ...state.docs], docsStatus: LoadStatus.loaded));
      highlightDocument(doc.id);
      return doc;
    } catch (_) {
      if (isClosed) return null;
      emit(state.copyWith(uploading: false, docActionError: t.folio.errors.upload(name: name)));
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
      await api.folio.deleteDocument(documentId);
    } catch (_) {
      if (isClosed) return;
      final docs = [...state.docs]..insert(math.min(index, state.docs.length), doc);
      emit(
        state.copyWith(
          docs: docs,
          docActionError: t.folio.errors.deleteDoc(name: doc.name),
        ),
      );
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
    final reply = _reply;
    _reply = null;
    if (reply != null) unawaited(reply.cancel());
    _searchTimer?.cancel();
    _phaseTimer?.cancel();
    _highlightTimer?.cancel();
    // Leaving the page ends the Undo window: delete for real.
    for (final id in _pendingDeletes.keys.toList()) {
      _pendingDeletes.remove(id)?.cancel();
      _deleted.remove(id);
      unawaited(api.folio.deleteChat(id).catchError((Object _) {}));
    }
    return super.close();
  }
}
