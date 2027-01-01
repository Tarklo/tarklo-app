import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'state/draft_saver.dart';
import 'state/work_cubit.dart';
import 'state/work_items.dart';
import 'state/work_state.dart';
import 'state/work_text.dart';
import 'widgets/attempt_navigator.dart';
import 'widgets/handed_in_view.dart';
import 'widgets/question_card.dart';
import 'widgets/result_view.dart';
import 'widgets/review_step.dart';
import 'widgets/work_header.dart';

/// One piece of the student's work. Marks released → the result; handed in → a calm wait;
/// otherwise the attempt, one question per step (`?step=q1…qN`, `review`, `done`).
class StudentWorkPage extends StatefulWidget {
  const StudentWorkPage({super.key, required this.assignmentId, this.step});

  final int assignmentId;

  /// q1…qN, review or done while attempting; ignored once marks are out.
  final String? step;

  /// Tests swap in a cubit on a fake API.
  @visibleForTesting
  static WorkCubit Function(int assignmentId)? debugCreateCubit;

  @override
  State<StudentWorkPage> createState() => _StudentWorkPageState();
}

class _StudentWorkPageState extends State<StudentWorkPage> {
  late final WorkCubit _cubit = (StudentWorkPage.debugCreateCubit ?? (id) => WorkCubit(assignmentId: id))(widget.assignmentId)..load();
  final _scroll = ScrollController();

  @override
  void didUpdateWidget(covariant StudentWorkPage old) {
    super.didUpdateWidget(old);
    if (old.step != widget.step && _scroll.hasClients) _scroll.jumpTo(0);
  }

  @override
  void dispose() {
    _cubit.close();
    _scroll.dispose();
    super.dispose();
  }

  void _go(WorkStep step) => context.go('/student/assignments/${widget.assignmentId}?step=${stepParam(step)}');

  Future<void> _submit() async {
    if (await _cubit.submit() && mounted) {
      TkToast.show(context, context.t.student.work.page.handedIn);
      _go(const DoneStep());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<WorkCubit, WorkState>(
        builder: (context, s) => SingleChildScrollView(
          controller: _scroll,
          padding: const EdgeInsets.only(top: 8),
          child: TkPageFrame(
            child: switch (s.load) {
              WorkLoad.loading => TkLoading(label: context.t.student.work.page.loading),
              WorkLoad.error => TkErrorState(message: s.loadError ?? loadFailed, onRetry: _cubit.load),
              WorkLoad.loaded => _loaded(context, s),
            },
          ),
        ),
      ),
    );
  }

  Widget _loaded(BuildContext context, WorkState s) {
    final d = s.detail!;
    final l = context.t.student.work.page;
    final subject = subjectOf(d);
    final teacher = teacherOf(d, capital: true);
    switch (s.view) {
      case WorkView.result:
        final at = d.submission?.submittedAt;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WorkHeader(
              title: d.title,
              subtitle: [subject, teacher, if (at != null) l.handedInOn(date: tkDate(at))].join(' · '),
            ),
            ResultView(state: s, onAsk: _cubit.askAboutMark),
          ],
        );
      case WorkView.handedIn:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WorkHeader(title: d.title, subtitle: [subject, teacher, questionsText(s.items.length), marksText(d.points)].join(' · ')),
            HandedInView(state: s, justNow: widget.step == 'done'),
          ],
        );
      case WorkView.attempt:
        return _attempt(context, s);
    }
  }

  Widget _attempt(BuildContext context, WorkState s) {
    final tk = context.tk;
    final l = context.t.student.work.page;
    final d = s.detail!;
    if (s.items.isEmpty) {
      return Column(
        children: [
          WorkHeader(title: d.title, subtitle: subjectOf(d)),
          TkEmptyState(title: l.noQuestionsTitle, body: l.noQuestionsBody),
        ],
      );
    }
    var step = parseStep(widget.step, s.items, s.responses);
    if (step is DoneStep) step = const ReviewStep();
    final missed = d.status == StudentAssignmentStatus.missing;
    final late = d.lateUntil;
    final subtitle = [
      subjectOf(d),
      teacherOf(d, capital: true),
      questionsText(s.items.length),
      marksText(d.points),
      if (missed) late != null && late.isAfter(DateTime.now()) ? l.missedUntil(teacher: teacherOf(d, capital: true), date: tkDate(late)) : l.missedStill else dueText(d.dueAt),
    ].join(' · ');
    final header = WorkHeader(
      title: d.title,
      subtitle: subtitle,
      trailing: [
        if (!d.doodleHints)
          TkPill(
            icon: LucideIcons.lock,
            label: l.doodleOff(kind: kindText(d.kind).toLowerCase()),
          ),
        SaveIndicator(status: s.save, anySaved: s.responses.isNotEmpty, onRetry: _cubit.saveNow),
      ],
    );
    final Widget main = switch (step) {
      QuestionStep(:final index) => QuestionCard(
        key: ValueKey('q$index'),
        item: s.items[index],
        state: s,
        isLast: index == s.items.length - 1,
        actions: AnswerActions(
          answer: _cubit.answer,
          addPhoto: (id, name, bytes) => _cubit.addPhoto(id, bytes: bytes, name: name),
          removePhoto: _cubit.removePhoto,
        ),
        onPrev: index == 0 ? null : () => _go(QuestionStep(index - 1)),
        onNext: () => _go(index == s.items.length - 1 ? const ReviewStep() : QuestionStep(index + 1)),
        onFlag: () => _cubit.toggleFlag(s.items[index]),
        onHint: d.doodleHints ? (qid) => context.go('/student/doodle/question?assignment=${d.id}&question=$qid&mode=chat') : null,
      ),
      _ => ReviewStepView(key: const ValueKey('review'), state: s, onGo: (i) => _go(QuestionStep(i)), onSubmit: _submit),
    };
    final saveProblem = s.save == SaveStatus.failed && s.saveError != null
        ? Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TkShake(
              trigger: s.saveError,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(color: tk.dangerSoft, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    Icon(LucideIcons.cloudOff, size: 18, color: tk.danger),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(s.saveError!, style: TkType.sans(fontSize: 14, color: tk.ink)),
                    ),
                    TkLink(label: context.t.student.work.save.tryAgain, fontSize: 14, onPressed: _cubit.saveNow),
                  ],
                ),
              ),
            ),
          )
        : const SizedBox.shrink();
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        saveProblem,
        AnimatedSwitcher(
          duration: TkMotion.of(context, const Duration(milliseconds: 260)),
          switchInCurve: TkMotion.easeOut,
          transitionBuilder: (child, a) => FadeTransition(
            opacity: a,
            child: SlideTransition(
              position: Tween(begin: const Offset(0, .02), end: Offset.zero).animate(a),
              child: child,
            ),
          ),
          layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [?current]),
          child: main,
        ),
      ],
    );
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 860;
        final nav = AttemptNavigator(state: s, step: step, compact: !wide, onGo: (i) => _go(QuestionStep(i)), onReview: () => _go(const ReviewStep()));
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            if (wide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 230, child: TkEntrance(index: 1, child: nav)),
                  const SizedBox(width: 20),
                  Expanded(child: TkEntrance(index: 2, child: body)),
                ],
              )
            else ...[
              TkEntrance(index: 1, child: nav),
              const SizedBox(height: 14),
              TkEntrance(index: 2, child: body),
            ],
          ],
        );
      },
    );
  }
}
