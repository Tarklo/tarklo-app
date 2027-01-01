import 'dart:async';
import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../ui/ui.dart';
import '../shell/notifications_live.dart';
import 'state/folio_cubit.dart';
import 'state/folio_models.dart';
import 'state/folio_state.dart';
import 'widgets/chats_pane.dart';
import 'widgets/context_pane.dart';
import 'widgets/conversation.dart';
import 'widgets/folio_bits.dart';

/// Folio, the teacher's AI: chats on the left, the conversation in the middle, and what Folio
/// is using (context and documents) on the right. The open chat lives in the URL as
/// `/folio?chat=<id>`; `/folio` is a new chat.
class FolioPage extends StatelessWidget {
  const FolioPage({super.key, this.chatId, this.ask});

  final int? chatId;

  /// `/folio?ask=…`: start a new chat with this message (from Today's Folio box).
  final String? ask;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = FolioCubit();
        final text = ask?.trim() ?? '';
        cubit.load(chatId: text.isEmpty ? chatId : null).then((_) {
          if (text.isNotEmpty && !cubit.isClosed) cubit.send(text);
        });
        return cubit;
      },
      child: FolioView(chatId: chatId, live: NotificationsLive.instance),
    );
  }
}

enum _Layout {
  /// Three panes.
  wide,

  /// Chats and the conversation; context behind a button.
  medium,

  /// The conversation; chats in a top sheet, context behind a button.
  narrow,
}

/// The screen under a [FolioCubit] (tests provide their own).
class FolioView extends StatefulWidget {
  const FolioView({super.key, this.chatId, this.live});

  final int? chatId;

  /// When set, a new notification (a practice set Folio finished in the background) refreshes
  /// the open chat and the chat list.
  final NotificationsLive? live;

  @override
  State<FolioView> createState() => _FolioViewState();
}

class _FolioViewState extends State<FolioView> {
  final _composer = TextEditingController();
  final _composerFocus = FocusNode();
  bool _chatsOpen = false;
  final _sheetScope = FocusScopeNode(debugLabel: 'Chats sheet'); // i18n-ignore
  _Layout _layout = _Layout.wide;

  FolioCubit get _cubit => context.read<FolioCubit>();
  StreamSubscription<NotificationSignal>? _live;
  int? _latest;

  @override
  void initState() {
    super.initState();
    _latest = widget.live?.last?.latestId;
    _live = widget.live?.changes.listen((signal) {
      final before = _latest;
      _latest = signal.latestId;
      if (before == null || signal.latestId <= before) return;
      _cubit.refreshThread();
      _cubit.loadChats();
    });
  }

  @override
  void didUpdateWidget(covariant FolioView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Back, forward or a link changed ?chat=.
    if (widget.chatId != oldWidget.chatId) _cubit.openChat(widget.chatId);
  }

  /// Opens or closes the chats sheet (narrow screens), taking focus so Escape closes it.
  void _setChatsOpen(bool open) {
    if (open == _chatsOpen) return;
    setState(() => _chatsOpen = open);
    if (open) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _chatsOpen) _sheetScope.requestFocus();
      });
    } else if (_sheetScope.hasFocus) {
      _composerFocus.requestFocus();
    }
  }

  @override
  void dispose() {
    _live?.cancel();
    _sheetScope.dispose();
    _composer.dispose();
    _composerFocus.dispose();
    super.dispose();
  }

  void _go(int? chatId) => GoRouter.maybeOf(context)?.go(chatId == null ? '/folio' : '/folio?chat=$chatId');

  // The listener below moves ?chat= along with the open chat.
  void _open(int chatId) {
    _setChatsOpen(false);
    _cubit.openChat(chatId);
  }

  void _newChat() {
    _setChatsOpen(false);
    _cubit.openChat(null, force: true);
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) _composerFocus.requestFocus();
    });
  }

  /// Picks a file and stores its details; Folio reads the file once its service is connected.
  Future<void> _upload({bool addToChat = false}) async {
    final cubit = _cubit;
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: uploadExtensions, dialogTitle: t.folio.page.uploadDialog);
    } catch (_) {
      cubit.uploadFailed(t.folio.page.openFailed);
      return;
    }
    if (file == null) return;
    var size = 0;
    try {
      size = await file.length();
    } catch (_) {
      // The size is only shown; a file we can't measure still uploads.
    }
    final doc = await cubit.uploadDocument(name: file.name, mimeType: mimeTypeFor(file.name), sizeBytes: size);
    if (doc == null || !mounted) return;
    if (addToChat) await cubit.addContext(ContextChip(kind: ContextChipKind.document, id: '${doc.id}', label: doc.name));
    if (!mounted) return;
    TkToast.show(context, addToChat ? context.t.folio.page.uploadedToChat(name: doc.name) : context.t.folio.page.uploaded(name: doc.name));
  }

  /// A source chip points at one of the documents: show it.
  void _source(String source) {
    final doc = documentForSource(source, _cubit.state.docs);
    if (doc == null) return;
    if (_layout != _Layout.wide) _openContext();
    _cubit.highlightDocument(doc.id);
  }

  void _openContext() {
    final cubit = _cubit;
    showTkDrawer<void>(
      context,
      width: 400,
      builder: (ctx) => BlocProvider.value(
        value: cubit,
        child: TkDrawerScaffold(
          title: ctx.t.folio.page.contextTitle,
          subtitle: ctx.t.folio.page.contextSub,
          leading: const TkSparkDisc(size: 32),
          body: FolioContextPane(onUpload: _upload, scrolls: false),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FolioCubit, FolioState>(
      // Keep ?chat= in step when the cubit opens a chat itself (a first message made it, or it was deleted).
      listenWhen: (a, b) => a.selectedChatId != b.selectedChatId,
      listener: (context, state) {
        if (state.selectedChatId != widget.chatId) _go(state.selectedChatId);
      },
      child: LayoutBuilder(
        builder: (context, c) {
          final phone = c.maxWidth < 720;
          final gutter = phone ? 12.0 : (c.maxWidth < 1100 ? 24.0 : 40.0);
          final inner = math.min(c.maxWidth, 1280.0) - gutter * 2;
          _layout = inner >= 1100
              ? _Layout.wide
              : inner >= 760
              ? _Layout.medium
              : _Layout.narrow;
          return Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: math.min(c.maxWidth, 1280),
              height: c.maxHeight,
              child: Padding(
                padding: EdgeInsets.fromLTRB(gutter, phone ? 4 : 8, gutter, phone ? 12 : 24),
                child: switch (_layout) {
                  _Layout.wide => _wide(),
                  _Layout.medium => _medium(),
                  _Layout.narrow => _narrow(compact: phone),
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _chatsPanel() => FolioPanel(
    child: FolioChatsPane(onOpen: _open, onNewChat: _newChat),
  );

  Widget _conversation({Widget? leading, Widget? trailing, bool compact = false}) => FolioPanel(
    child: FolioConversation(
      controller: _composer,
      focusNode: _composerFocus,
      onUpload: _upload,
      onSource: _source,
      onNewChat: _newChat,
      leading: leading,
      trailing: trailing,
      compact: compact,
    ),
  );

  Widget _wide() => Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SizedBox(width: 260, child: TkEntrance(child: _chatsPanel())),
      const SizedBox(width: 16),
      Expanded(child: TkEntrance(index: 1, child: _conversation())),
      const SizedBox(width: 16),
      SizedBox(
        width: 290,
        child: TkEntrance(
          index: 2,
          child: FolioPanel(child: FolioContextPane(onUpload: _upload)),
        ),
      ),
    ],
  );

  Widget _medium() => Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SizedBox(width: 248, child: TkEntrance(child: _chatsPanel())),
      const SizedBox(width: 16),
      Expanded(
        child: TkEntrance(
          index: 1,
          child: _conversation(trailing: _ContextButton(onPressed: _openContext)),
        ),
      ),
    ],
  );

  Widget _narrow({required bool compact}) {
    return LayoutBuilder(
      builder: (context, c) {
        final sheetHeight = math.min(c.maxHeight * .78, 560.0);
        return Stack(
          children: [
            Positioned.fill(
              child: TkEntrance(
                child: _conversation(
                  compact: compact,
                  leading: _ChatsButton(open: _chatsOpen, onPressed: () => _setChatsOpen(!_chatsOpen)),
                  trailing: _ContextButton(onPressed: _openContext, iconOnly: c.maxWidth < 520),
                ),
              ),
            ),
            _TopSheet(
              open: _chatsOpen,
              height: sheetHeight,
              scope: _sheetScope,
              onClose: () => _setChatsOpen(false),
              child: FolioChatsPane(onOpen: _open, onNewChat: _newChat),
            ),
          ],
        );
      },
    );
  }
}

/// Opens the context drawer when that pane is folded away. Counts the chips in use.
class _ContextButton extends StatelessWidget {
  const _ContextButton({required this.onPressed, this.iconOnly = false});

  final VoidCallback onPressed;
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    final n = context.select((FolioCubit c) => c.state.context.length);
    final l = context.t.folio.page;
    if (iconOnly) {
      return TkIconButton(
        icon: LucideIcons.panelRight,
        label: n == 0 ? l.contextLabel : l.contextLabelUsed(n: n),
        onPressed: onPressed,
      );
    }
    return TkButton(
      label: n == 0 ? l.contextButton : l.contextButtonUsed(n: n),
      icon: LucideIcons.panelRight,
      variant: TkButtonVariant.outline,
      size: TkButtonSize.sm,
      onPressed: onPressed,
    );
  }
}

/// On narrow screens the chat title is a menu button that drops the chats sheet.
class _ChatsButton extends StatelessWidget {
  const _ChatsButton({required this.open, required this.onPressed});

  final bool open;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folio.page;
    final title = context.select((FolioCubit c) => c.state.isNewChat ? l.chats : c.state.title);
    return TkPressable(
      onTap: onPressed,
      semanticLabel: open ? l.closeChats : l.chatsTitle(title: title),
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        padding: const EdgeInsets.fromLTRB(10, 7, 8, 7),
        decoration: BoxDecoration(
          color: s.hovered || open ? tk.paperSunk : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: tk.rule),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(LucideIcons.messagesSquare, size: 16, color: tk.inkMuted),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                title.isEmpty ? l.chats : title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: tk.ink),
              ),
            ),
            const SizedBox(width: 4),
            AnimatedRotation(
              turns: open ? .5 : 0,
              duration: TkMotion.of(context, const Duration(milliseconds: 220)),
              curve: TkMotion.spring,
              child: Icon(LucideIcons.chevronDown, size: 16, color: tk.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}

/// The chats pane as a sheet that drops from the top over the conversation. Escape or a tap
/// on the scrim closes it.
class _TopSheet extends StatelessWidget {
  const _TopSheet({required this.open, required this.height, required this.scope, required this.onClose, required this.child});

  final bool open;
  final double height;
  final FocusScopeNode scope;
  final VoidCallback onClose;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final d = TkMotion.of(context, open ? const Duration(milliseconds: 240) : const Duration(milliseconds: 140));
    return Positioned.fill(
      child: IgnorePointer(
        ignoring: !open,
        child: ExcludeFocus(
          excluding: !open,
          child: ExcludeSemantics(
            excluding: !open,
            child: Stack(
              children: [
                Positioned.fill(
                  child: AnimatedOpacity(
                    opacity: open ? 1 : 0,
                    duration: d,
                    child: GestureDetector(
                      onTap: onClose,
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: Tk.ink.withValues(alpha: .28), borderRadius: BorderRadius.circular(24)),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: AnimatedSlide(
                    offset: open ? Offset.zero : const Offset(0, -.06),
                    duration: d,
                    curve: open ? TkMotion.spring : Curves.easeIn,
                    child: AnimatedOpacity(
                      opacity: open ? 1 : 0,
                      duration: d,
                      child: CallbackShortcuts(
                        bindings: {const SingleActivator(LogicalKeyboardKey.escape): onClose},
                        child: FocusScope(
                          node: scope,
                          child: Container(
                            height: height,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              color: tk.paperRaised,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: tk.rule),
                              boxShadow: TkShadow.float(context),
                            ),
                            child: Material(color: Colors.transparent, child: child),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
