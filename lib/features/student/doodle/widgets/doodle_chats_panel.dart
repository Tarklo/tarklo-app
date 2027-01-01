import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/doodle_home_cubit.dart';
import '../state/doodle_home_logic.dart';
import '../state/doodle_home_state.dart';

/// Past chats, typed and spoken, grouped by day, each with what came of it.
class DoodleChatsPane extends StatelessWidget {
  const DoodleChatsPane({super.key, required this.onOpen, required this.onNewChat, this.scrolls = true});

  final ValueChanged<int> onOpen;
  final VoidCallback onNewChat;

  /// False inside a drawer that scrolls for us.
  final bool scrolls;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return BlocBuilder<DoodleHomeCubit, DoodleHomeState>(
      buildWhen: (a, b) => a.chats != b.chats || a.chatsStatus != b.chatsStatus || a.selectedChatId != b.selectedChatId,
      builder: (context, state) {
        final Widget list;
        if (state.chatsStatus == DoodleLoad.loading && state.chats.isEmpty) {
          list = const TkLoading(padding: EdgeInsets.all(24));
        } else if (state.chatsStatus == DoodleLoad.error && state.chats.isEmpty) {
          list = TkErrorState(message: state.chatsError ?? doodleChatsError, onRetry: context.read<DoodleHomeCubit>().loadChats, padding: const EdgeInsets.all(12));
        } else if (state.chats.isEmpty) {
          list = Padding(
            padding: const EdgeInsets.fromLTRB(6, 16, 6, 8),
            child: Text(context.t.student.doodle.chats.empty, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
          );
        } else {
          final groups = groupChats(state.chats);
          list = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (label, chats) in groups) ...[
                Padding(padding: const EdgeInsets.fromLTRB(6, 12, 6, 4), child: TkOverline(label)),
                for (final c in chats)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: _ChatRow(chat: c, selected: c.id == state.selectedChatId, onTap: () => onOpen(c.id)),
                  ),
              ],
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TkButton(label: context.t.student.doodle.chats.newChat, icon: LucideIcons.plus, variant: TkButtonVariant.outline, onPressed: onNewChat, expand: true),
            const SizedBox(height: 4),
            if (scrolls) Expanded(child: SingleChildScrollView(child: list)) else list,
          ],
        );
      },
    );
  }
}

class _ChatRow extends StatelessWidget {
  const _ChatRow({required this.chat, required this.selected, required this.onTap});

  final DoodleChat chat;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final title = chatTitle(chat);
    return TkPressable(
      onTap: onTap,
      semanticLabel: title,
      pressScale: .98,
      focusRadius: 12,
      builder: (context, s) => Semantics(
        selected: selected,
        child: AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(color: selected ? tk.actionSoft : (s.hovered ? tk.paperSunk : tk.paperSunk.clear), borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 14, fontWeight: selected ? FontWeight.w600 : FontWeight.w500, color: selected ? tk.actionInk : tk.ink),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Icon(chatOutcomeIcon(chat), size: 12, color: tk.inkMuted),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      chatOutcome(chat),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                    ),
                  ),
                  if (fromQuestion(chat)) Icon(LucideIcons.fileText, size: 12, color: tk.inkMuted),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
