import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'state/doodle_home_cubit.dart';
import 'state/doodle_home_logic.dart';
import 'state/doodle_home_state.dart';
import 'widgets/doodle_bits.dart';
import 'widgets/doodle_chats_panel.dart';
import 'widgets/doodle_conversation.dart';
import 'widgets/doodle_side_panel.dart';

/// The Doodle tab: the student's own space with Doodle. Past chats on the left, the hello screen or
/// an open chat in the middle, practice sets and how Doodle works on the right. The open chat is
/// `?chat=<id>` in the URL.
class DoodleHomePage extends StatelessWidget {
  const DoodleHomePage({super.key, this.chatId});

  final int? chatId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DoodleHomeCubit()..load(chatId: chatId),
      child: DoodleHomeView(chatId: chatId),
    );
  }
}

enum _Layout { wide, medium, narrow }

/// The screen under a [DoodleHomeCubit] (tests provide their own).
class DoodleHomeView extends StatefulWidget {
  const DoodleHomeView({super.key, this.chatId});

  final int? chatId;

  @override
  State<DoodleHomeView> createState() => _DoodleHomeViewState();
}

class _DoodleHomeViewState extends State<DoodleHomeView> {
  final _composer = TextEditingController();
  final _composerFocus = FocusNode();

  DoodleHomeCubit get _cubit => context.read<DoodleHomeCubit>();

  @override
  void didUpdateWidget(covariant DoodleHomeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Back, forward or a link changed ?chat=.
    if (widget.chatId != oldWidget.chatId) _cubit.openChat(widget.chatId);
  }

  @override
  void dispose() {
    _composer.dispose();
    _composerFocus.dispose();
    super.dispose();
  }

  void _go(int? chatId) => GoRouter.maybeOf(context)?.go(chatId == null ? '/student/doodle' : '/student/doodle?chat=$chatId');

  void _open(int chatId) => _cubit.openChat(chatId);

  void _newChat() {
    _cubit.openChat(null, force: true);
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) _composerFocus.requestFocus();
    });
  }

  void _pick(DoodleSuggestion s) {
    _composer.value = TextEditingValue(
      text: s.prompt,
      selection: TextSelection.collapsed(offset: s.prompt.length),
    );
    _composerFocus.requestFocus();
  }

  void _openQuestion(DoodleChat chat) => GoRouter.maybeOf(context)?.go('/student/doodle/question?assignment=${chat.assignmentId}&question=${chat.questionId}');

  void _chatsDrawer() {
    final cubit = _cubit;
    showTkDrawer<void>(
      context,
      width: 360,
      builder: (drawer) => BlocProvider.value(
        value: cubit,
        child: TkDrawerScaffold(
          title: drawer.t.student.doodle.page.chatsTitle,
          subtitle: drawer.t.student.doodle.page.chatsSub,
          body: DoodleChatsPane(
            scrolls: false,
            onOpen: (id) {
              Navigator.of(drawer).maybePop();
              _open(id);
            },
            onNewChat: () {
              Navigator.of(drawer).maybePop();
              _newChat();
            },
          ),
        ),
      ),
    );
  }

  void _sideDrawer() {
    final cubit = _cubit;
    showTkDrawer<void>(
      context,
      width: 380,
      builder: (drawer) => BlocProvider.value(
        value: cubit,
        child: TkDrawerScaffold(
          title: drawer.t.student.doodle.page.sideTitle,
          subtitle: drawer.t.student.doodle.page.sideSub,
          leading: const DoodleMascot(size: 32, disc: true),
          body: const DoodleSidePane(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DoodleHomeCubit, DoodleHomeState>(
      // Keep ?chat= in step when the cubit opens a chat itself (the first message made one).
      listenWhen: (a, b) => a.selectedChatId != b.selectedChatId,
      listener: (context, state) {
        if (state.selectedChatId != widget.chatId) _go(state.selectedChatId);
      },
      child: LayoutBuilder(
        builder: (context, c) {
          final phone = c.maxWidth < 720;
          final gutter = phone ? 12.0 : (c.maxWidth < 1100 ? 24.0 : 40.0);
          final inner = math.min(c.maxWidth, 1280.0) - gutter * 2;
          final layout = inner >= 1100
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
                child: _panes(layout, compact: phone),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _conversation({Widget? leading, Widget? trailing, bool compact = false}) => DoodlePanel(
    child: DoodleConversation(controller: _composer, focusNode: _composerFocus, onPick: _pick, onOpenQuestion: _openQuestion, leading: leading, trailing: trailing, compact: compact),
  );

  Widget _chats() => DoodlePanel(
    padding: const EdgeInsets.all(16),
    child: DoodleChatsPane(onOpen: _open, onNewChat: _newChat),
  );

  Widget get _sideButton => TkIconButton(icon: LucideIcons.panelRight, label: context.t.student.doodle.page.sideButton, onPressed: _sideDrawer);

  Widget _panes(_Layout layout, {required bool compact}) {
    switch (layout) {
      case _Layout.wide:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: 250, child: TkEntrance(child: _chats())),
            const SizedBox(width: 16),
            Expanded(child: TkEntrance(index: 1, child: _conversation())),
            const SizedBox(width: 16),
            SizedBox(
              width: 290,
              child: TkEntrance(
                index: 2,
                child: const DoodlePanel(
                  child: SingleChildScrollView(padding: EdgeInsets.all(16), child: DoodleSidePane()),
                ),
              ),
            ),
          ],
        );
      case _Layout.medium:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: 240, child: TkEntrance(child: _chats())),
            const SizedBox(width: 16),
            Expanded(
              child: TkEntrance(index: 1, child: _conversation(trailing: _sideButton)),
            ),
          ],
        );
      case _Layout.narrow:
        return TkEntrance(
          child: _conversation(
            compact: compact,
            leading: TkIconButton(icon: LucideIcons.history, label: context.t.student.doodle.page.chatsTitle, onPressed: _chatsDrawer),
            trailing: _sideButton,
          ),
        );
    }
  }
}
