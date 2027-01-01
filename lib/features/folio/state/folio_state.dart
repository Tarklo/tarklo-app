import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'folio_models.dart';

enum LoadStatus { loading, loaded, error }

const _unset = Object();

/// Everything the Folio screen shows. The open chat is [selectedChatId]; `null` is a new chat.
class FolioState {
  const FolioState({
    this.chatsStatus = LoadStatus.loading,
    this.chats = const [],
    this.chatsError,
    this.query = '',
    this.searching = false,
    this.listError,
    this.renamingChatId,
    this.freshChatId,
    this.selectedChatId,
    this.threadView = 0,
    this.current,
    this.threadStatus = LoadStatus.loaded,
    this.threadError,
    this.items = const [],
    this.draftContext = const [],
    this.contextError,
    this.phase = FolioPhase.idle,
    this.docsStatus = LoadStatus.loading,
    this.docs = const [],
    this.docsError,
    this.uploading = false,
    this.docActionError,
    this.highlightDocId,
    this.suggestions = const [],
    this.firstName,
  });

  // Chats pane.
  final LoadStatus chatsStatus;

  /// Latest first. While [query] is set, only the matches.
  final List<ChatSummary> chats;
  final String? chatsError;
  final String query;
  final bool searching;

  /// A rename or delete that didn't go through.
  final String? listError;
  final int? renamingChatId;

  /// Just created: its row slides in once.
  final int? freshChatId;

  // Conversation.
  final int? selectedChatId;

  /// Changes each time another chat (or a new one) is opened; a chat created by its first
  /// message keeps the view it was started in.
  final int threadView;

  /// The open chat's summary (title and context), kept even when a search hides its row.
  final ChatSummary? current;
  final LoadStatus threadStatus;
  final String? threadError;
  final List<ThreadItem> items;

  /// Context for a chat that doesn't exist yet.
  final List<ContextChip> draftContext;
  final String? contextError;
  final FolioPhase phase;

  // Documents.
  final LoadStatus docsStatus;
  final List<FolioDocument> docs;
  final String? docsError;
  final bool uploading;

  /// An upload or delete that didn't go through.
  final String? docActionError;
  final int? highlightDocId;

  // Greeting.
  final List<FolioSuggestion> suggestions;
  final String? firstName;

  bool get isNewChat => selectedChatId == null;

  /// The chips Folio uses for the open chat (or the new one).
  List<ContextChip> get context => isNewChat ? draftContext : (current?.context ?? const []);

  String get title => isNewChat ? t.folio.chats.newChat : chatTitleText(current?.title ?? '');

  /// The greeting shows until the first message of a new chat is on its way.
  bool get showGreeting => isNewChat && items.isEmpty;

  FolioState copyWith({
    LoadStatus? chatsStatus,
    List<ChatSummary>? chats,
    Object? chatsError = _unset,
    String? query,
    bool? searching,
    Object? listError = _unset,
    Object? renamingChatId = _unset,
    Object? freshChatId = _unset,
    Object? selectedChatId = _unset,
    int? threadView,
    Object? current = _unset,
    LoadStatus? threadStatus,
    Object? threadError = _unset,
    List<ThreadItem>? items,
    List<ContextChip>? draftContext,
    Object? contextError = _unset,
    FolioPhase? phase,
    LoadStatus? docsStatus,
    List<FolioDocument>? docs,
    Object? docsError = _unset,
    bool? uploading,
    Object? docActionError = _unset,
    Object? highlightDocId = _unset,
    List<FolioSuggestion>? suggestions,
    Object? firstName = _unset,
  }) => FolioState(
    chatsStatus: chatsStatus ?? this.chatsStatus,
    chats: chats ?? this.chats,
    chatsError: chatsError == _unset ? this.chatsError : chatsError as String?,
    query: query ?? this.query,
    searching: searching ?? this.searching,
    listError: listError == _unset ? this.listError : listError as String?,
    renamingChatId: renamingChatId == _unset ? this.renamingChatId : renamingChatId as int?,
    freshChatId: freshChatId == _unset ? this.freshChatId : freshChatId as int?,
    selectedChatId: selectedChatId == _unset ? this.selectedChatId : selectedChatId as int?,
    threadView: threadView ?? this.threadView,
    current: current == _unset ? this.current : current as ChatSummary?,
    threadStatus: threadStatus ?? this.threadStatus,
    threadError: threadError == _unset ? this.threadError : threadError as String?,
    items: items ?? this.items,
    draftContext: draftContext ?? this.draftContext,
    contextError: contextError == _unset ? this.contextError : contextError as String?,
    phase: phase ?? this.phase,
    docsStatus: docsStatus ?? this.docsStatus,
    docs: docs ?? this.docs,
    docsError: docsError == _unset ? this.docsError : docsError as String?,
    uploading: uploading ?? this.uploading,
    docActionError: docActionError == _unset ? this.docActionError : docActionError as String?,
    highlightDocId: highlightDocId == _unset ? this.highlightDocId : highlightDocId as int?,
    suggestions: suggestions ?? this.suggestions,
    firstName: firstName == _unset ? this.firstName : firstName as String?,
  );
}
