import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/folio_cubit.dart';
import '../state/folio_models.dart';
import '../state/folio_state.dart';
import 'folio_bits.dart';

/// The left pane: New chat, search, and the chats grouped Today / Yesterday / This week /
/// Earlier. Each row's menu renames (in place) or deletes (with Undo).
class FolioChatsPane extends StatefulWidget {
  const FolioChatsPane({super.key, required this.onOpen, required this.onNewChat, this.padding = const EdgeInsets.all(16)});

  final ValueChanged<int> onOpen;
  final VoidCallback onNewChat;
  final EdgeInsets padding;

  @override
  State<FolioChatsPane> createState() => _FolioChatsPaneState();
}

class _FolioChatsPaneState extends State<FolioChatsPane> {
  late final TextEditingController _search = TextEditingController(text: context.read<FolioCubit>().state.query);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _clear() {
    _search.clear();
    context.read<FolioCubit>().search('');
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FolioCubit>();
    final state = context.watch<FolioCubit>().state;
    final l = context.t.folio.chats;
    return Padding(
      padding: widget.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TkButton(label: l.newChat, icon: LucideIcons.plus, expand: true, onPressed: widget.onNewChat),
          const SizedBox(height: 12),
          TkSearchField(controller: _search, hint: l.search, onChanged: cubit.search),
          FolioInlineError(message: state.listError, onDismiss: cubit.dismissListError),
          const SizedBox(height: 4),
          Expanded(child: _list(context, state)),
        ],
      ),
    );
  }

  Widget _list(BuildContext context, FolioState state) {
    final tk = context.tk;
    final cubit = context.read<FolioCubit>();
    final l = context.t.folio.chats;
    if (state.chatsStatus == LoadStatus.loading && state.chats.isEmpty) return TkLoading(label: l.loading, padding: const EdgeInsets.all(24));
    if (state.chatsStatus == LoadStatus.error) return TkErrorState(message: state.chatsError ?? chatsLoadError, onRetry: cubit.loadChats, padding: const EdgeInsets.all(16));
    final q = state.query.trim();
    if (state.chats.isEmpty) {
      if (state.searching) return const TkLoading(padding: EdgeInsets.all(24));
      return q.isNotEmpty
          ? _Empty(
              title: l.noMatchTitle(q: q),
              body: l.noMatchBody,
              action: TkLink(label: l.clearSearch, onPressed: _clear),
            )
          : _Empty(title: l.emptyTitle, body: l.emptyBody);
    }
    final groups = groupChats(state.chats, now: DateTime.now());
    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.only(bottom: 8),
          children: [
            for (final g in groups) ...[
              Padding(padding: const EdgeInsets.fromLTRB(6, 12, 6, 4), child: TkOverline(g.label)),
              for (final c in g.chats)
                _ChatRow(
                  key: ValueKey(c.id),
                  chat: c,
                  selected: c.id == state.selectedChatId,
                  renaming: c.id == state.renamingChatId,
                  fresh: c.id == state.freshChatId,
                  onOpen: () => widget.onOpen(c.id),
                ),
            ],
          ],
        ),
        if (state.searching)
          Positioned(
            top: 10,
            right: 6,
            child: SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: tk.cobalt)),
          ),
      ],
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.title, required this.body, this.action});

  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 20, 6, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          const SizedBox(height: 4),
          Text(body, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          if (action != null) ...[const SizedBox(height: 8), action!],
        ],
      ),
    );
  }
}

class _ChatRow extends StatefulWidget {
  const _ChatRow({super.key, required this.chat, required this.selected, required this.renaming, required this.fresh, required this.onOpen});

  final ChatSummary chat;
  final bool selected;
  final bool renaming;
  final bool fresh;
  final VoidCallback onOpen;

  @override
  State<_ChatRow> createState() => _ChatRowState();
}

class _ChatRowState extends State<_ChatRow> {
  bool _hover = false;
  bool _focusWithin = false;

  void _delete() {
    final cubit = context.read<FolioCubit>();
    final id = widget.chat.id;
    cubit.deleteChat(id);
    TkToast.undo(context, context.t.folio.chats.deleted, () => cubit.undoDelete(id));
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final chat = widget.chat;
    final cubit = context.read<FolioCubit>();
    final touch = MediaQuery.sizeOf(context).width < 760;
    if (widget.renaming) return _RenameField(chat: chat);
    final l = context.t.folio.chats;
    final title = chatTitleText(chat.title);
    final preview = chat.preview.trim().isEmpty ? l.noMessages : chat.preview;
    final row = MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onFocusChange: (v) => setState(() => _focusWithin = v),
        child: TkPressable(
          onTap: widget.onOpen,
          semanticLabel: widget.selected ? l.rowOpen(title: title) : title,
          pressScale: .98,
          focusRadius: 12,
          builder: (context, s) => AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            padding: const EdgeInsets.fromLTRB(10, 9, 4, 9),
            decoration: BoxDecoration(color: widget.selected ? tk.cobaltSoft : (s.hovered ? tk.paperSunk : tk.paperSunk.clear), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        chat.title.isEmpty ? l.newChat : title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.sans(fontSize: 14, fontWeight: widget.selected ? FontWeight.w600 : FontWeight.w400, color: widget.selected ? tk.cobalt : tk.ink),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        preview,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                      ),
                    ],
                  ),
                ),
                TkMenu(
                  width: 180,
                  items: [
                    TkMenuItem(label: l.rename, icon: LucideIcons.penLine, onTap: () => cubit.startRename(chat.id)),
                    TkMenuItem(label: l.delete, icon: LucideIcons.trash2, danger: true, onTap: _delete),
                  ],
                  builder: (context, open, isOpen) => AnimatedOpacity(
                    opacity: touch || _hover || _focusWithin || isOpen || widget.selected ? 1 : 0,
                    duration: TkMotion.of(context, TkMotion.hover),
                    child: TkIconButton(
                      icon: LucideIcons.ellipsis,
                      label: l.moreFor(title: title),
                      size: 28,
                      active: isOpen,
                      onPressed: open,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    return FolioAppear(animate: widget.fresh, fromLeft: true, offset: 8, duration: const Duration(milliseconds: 700), child: row);
  }
}

/// Renaming in place: Enter saves, Escape cancels, leaving the field saves.
class _RenameField extends StatefulWidget {
  const _RenameField({required this.chat});

  final ChatSummary chat;

  @override
  State<_RenameField> createState() => _RenameFieldState();
}

class _RenameFieldState extends State<_RenameField> {
  late final TextEditingController _c = TextEditingController(text: widget.chat.title)..selection = TextSelection(baseOffset: 0, extentOffset: widget.chat.title.length);
  final _focus = FocusNode();
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (!_focus.hasFocus) _save();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  void _save() {
    if (_done) return;
    _done = true;
    context.read<FolioCubit>().renameChat(widget.chat.id, _c.text);
  }

  void _cancel() {
    if (_done) return;
    _done = true;
    context.read<FolioCubit>().cancelRename();
  }

  @override
  void dispose() {
    _c.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: CallbackShortcuts(
        bindings: {const SingleActivator(LogicalKeyboardKey.escape): _cancel},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: tk.cobalt, width: 1.5),
            boxShadow: [BoxShadow(color: tk.cobaltSoft, spreadRadius: 3)],
          ),
          child: TextField(
            controller: _c,
            focusNode: _focus,
            maxLength: 120,
            onSubmitted: (_) => _save(),
            style: TkType.sans(fontSize: 14, color: tk.ink),
            cursorColor: tk.cobalt,
            decoration: InputDecoration(
              isDense: true,
              filled: false,
              counterText: '',
              hintText: context.t.folio.chats.titleHint,
              hintStyle: TkType.sans(fontSize: 14, color: tk.inkMuted),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 11),
              semanticCounterText: '',
            ),
          ),
        ),
      ),
    );
  }
}
