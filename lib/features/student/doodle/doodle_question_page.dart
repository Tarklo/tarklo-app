import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'question/chat_pane.dart';
import 'question/doodle_question_cubit.dart';
import 'question/doodle_question_state.dart';
import 'question/question_side.dart';
import 'question/voice_pane.dart';

/// A question with Doodle beside it: the question and the answer on the left, Doodle's chat or voice
/// on the right, and asking the teacher inline.
class DoodleQuestionPage extends StatelessWidget {
  const DoodleQuestionPage({super.key, required this.assignmentId, required this.questionId, this.mode = 'chat'});

  final int assignmentId;

  /// The assignment question id.
  final int questionId;

  /// chat or voice.
  final String mode;

  /// Tests swap in a cubit on a fake API.
  @visibleForTesting
  static DoodleQuestionCubit Function(int assignmentId, int questionId)? debugCreateCubit;

  @override
  Widget build(BuildContext context) => _DoodleQuestionView(key: ValueKey('doodle-$assignmentId-$questionId'), assignmentId: assignmentId, questionId: questionId, mode: mode);
}

class _DoodleQuestionView extends StatefulWidget {
  const _DoodleQuestionView({super.key, required this.assignmentId, required this.questionId, required this.mode});

  final int assignmentId;
  final int questionId;
  final String mode;

  @override
  State<_DoodleQuestionView> createState() => _DoodleQuestionViewState();
}

class _DoodleQuestionViewState extends State<_DoodleQuestionView> {
  late final DoodleQuestionCubit _cubit = (DoodleQuestionPage.debugCreateCubit ?? (a, q) => DoodleQuestionCubit(assignmentId: a, questionId: q))(widget.assignmentId, widget.questionId)
    ..load();

  bool get _voice => widget.mode == 'voice';

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _open(int questionId, {String? mode}) =>
      context.go('/student/doodle/question?assignment=${widget.assignmentId}&question=$questionId&mode=${mode ?? (_voice ? 'voice' : 'chat')}');

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<DoodleQuestionCubit, DoodleQuestionState>(
        builder: (context, s) {
          if (s.load == DoodleLoad.loading) return TkLoading(label: context.t.student.doodle.question.page.opening);
          if (s.load == DoodleLoad.error || s.question == null) {
            return TkErrorState(message: s.loadError ?? context.t.student.doodle.errors.questionMissing, onRetry: _cubit.load);
          }
          return LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 1100;
              final viewport = MediaQuery.sizeOf(context).height;
              final panelHeight = wide ? (viewport - 150).clamp(560.0, 830.0) : 620.0;
              final left = QuestionSide(state: s, cubit: _cubit, onOpen: _open);
              final panel = TkEntrance(
                index: 2,
                child: SizedBox(
                  height: panelHeight,
                  child: _DoodlePanel(
                    state: s,
                    cubit: _cubit,
                    voice: _voice,
                    onMode: (m) => _open(s.questionId, mode: m),
                    onOpen: _open,
                  ),
                ),
              );
              return SingleChildScrollView(
                padding: const EdgeInsets.only(top: 8),
                child: TkPageFrame(
                  child: wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: left),
                            const SizedBox(width: 20),
                            SizedBox(width: 460, child: panel),
                          ],
                        )
                      : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [left, const SizedBox(height: 16), panel]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _DoodlePanel extends StatelessWidget {
  const _DoodlePanel({required this.state, required this.cubit, required this.voice, required this.onMode, required this.onOpen});

  final DoodleQuestionState state;
  final DoodleQuestionCubit cubit;
  final bool voice;
  final ValueChanged<String> onMode;
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.doodle.question.page;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: tk.rule)),
            ),
            child: Row(
              children: [
                DoodleMascot(state: state.awaitingReply ? MascotState.waiting : MascotState.ready, size: 40),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Doodle', // i18n-ignore
                        style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                      ),
                      Text(voice ? f.tapTalk : f.hints, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                    ],
                  ),
                ),
                TkTabs<String>(
                  dense: true,
                  selected: voice ? 'voice' : 'chat',
                  onChanged: onMode,
                  tabs: [
                    TkTab(value: 'chat', label: f.chatTab, icon: LucideIcons.messageCircle),
                    TkTab(value: 'voice', label: f.voiceTab, icon: LucideIcons.mic),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: TkMotion.of(context, const Duration(milliseconds: 220)),
              child: voice
                  ? VoicePane(key: const ValueKey('voice'), onUseChat: () => onMode('chat'))
                  : ChatPane(key: const ValueKey('chat'), state: state, cubit: cubit, onOpen: onOpen),
            ),
          ),
        ],
      ),
    );
  }
}
