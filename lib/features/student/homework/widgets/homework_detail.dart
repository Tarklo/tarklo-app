import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../api/api.dart';
import '../../../../i18n/app_locale.dart';
import '../../../../ui/ui.dart';
import '../state/homework_cubit.dart';
import '../state/homework_logic.dart';
import '../state/homework_text.dart';
import 'homework_parts.dart';

/// The chosen piece of homework: what it is, the teacher's words, whether Doodle can help, and what
/// the student can do next. Missed work offers "Do it now" while late work is accepted, and
/// "Ask for more time" as a short message to the teacher, written in a step inside the panel.
class HomeworkDetail extends StatefulWidget {
  const HomeworkDetail({super.key, required this.item, required this.now});

  final StudentAssignment item;
  final DateTime now;

  @override
  State<HomeworkDetail> createState() => _HomeworkDetailState();
}

class _HomeworkDetailState extends State<HomeworkDetail> {
  final _message = TextEditingController();
  bool _asking = false;
  bool _sending = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  @override
  void didUpdateWidget(covariant HomeworkDetail oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id) {
      _fetch();
      _message.clear();
      _asking = false;
      _sending = false;
      _error = null;
    }
  }

  /// After this frame, so the cubit never emits while the tree is building.
  void _fetch() {
    final id = widget.item.id;
    final cubit = context.read<HomeworkCubit>();
    Future.microtask(() => cubit.loadDetail(id));
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  String get _teacher => widget.item.teacherName.trim().isEmpty ? t.student.homework.detail.notes.yourTeacher : widget.item.teacherName.trim();

  Future<void> _send() async {
    if (_sending) return;
    final text = _message.text.trim();
    if (text.isEmpty) {
      setState(() => _error = t.student.homework.errors.writeFirst);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    final error = await context.read<HomeworkCubit>().askForMoreTime(widget.item, text);
    if (!mounted) return;
    if (error != null) {
      setState(() {
        _sending = false;
        _error = error;
      });
      return;
    }
    TkToast.show(context, context.t.student.homework.detail.ask.sent(teacher: _teacher));
    setState(() {
      _sending = false;
      _asking = false;
      _message.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final item = widget.item;
    final state = context.watch<HomeworkCubit>().state;
    final detail = state.details[item.id];
    final asked = state.askedForTime.contains(item.id);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tk.rule),
      ),
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 260)),
        switchInCurve: TkMotion.easeOut,
        transitionBuilder: (child, a) => FadeTransition(
          opacity: a,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, .03), end: Offset.zero).animate(a),
            child: child,
          ),
        ),
        layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
        child: KeyedSubtree(
          key: ValueKey(item.id),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Header(item: item),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: HomeworkStatusPill(item: item),
              ),
              const SizedBox(height: 14),
              _Facts(item: item, now: widget.now),
              ..._notes(context, detail),
              ?_doodle(context, detail),
              if (state.detailFailed.contains(item.id)) _detailFailed(context),
              const SizedBox(height: 16),
              _actions(context, asked),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _notes(BuildContext context, StudentAssignmentDetail? detail) {
    final item = widget.item;
    final l = context.t.student.homework.detail.notes;
    final teacher = item.teacherName.trim().isEmpty ? l.yourTeacher : item.teacherName.trim();
    final instructions = detail?.instructions.trim() ?? '';
    final note = item.note.trim();
    return [
      if (instructions.isNotEmpty) ...[
        const SizedBox(height: 14),
        _Note(
          title: l.from(teacher: teacher),
          text: instructions,
        ),
      ],
      if (item.status == StudentAssignmentStatus.marked && note.isNotEmpty) ...[
        const SizedBox(height: 10),
        _Note(
          title: l.noteFrom(teacher: teacher),
          text: note,
        ),
      ],
    ];
  }

  Widget _detailFailed(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(context.t.student.homework.errors.instructions, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          TkLink(label: context.t.student.homework.errors.tryAgain, fontSize: 13, onPressed: () => context.read<HomeworkCubit>().loadDetail(widget.item.id)),
        ],
      ),
    );
  }

  /// Only for work still to do, once the detail says whether hints are on.
  Widget? _doodle(BuildContext context, StudentAssignmentDetail? detail) {
    if (tabOf(widget.item) != HomeworkTab.todo || detail == null) return null;
    final tk = context.tk;
    final on = detail.doodleHints;
    final l = context.t.student.homework.detail.notes;
    final text = on ? l.doodleOn : (widget.item.kind == AssignmentKind.test ? l.doodleOffTest : l.doodleOff);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(color: on ? tk.marigoldSoft : tk.paperSunk, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            if (on) const DoodleMascot(size: 22) else Icon(LucideIcons.lock, size: 16, color: tk.inkMuted),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: on ? tk.marigoldInk : tk.inkMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actions(BuildContext context, bool asked) {
    final item = widget.item;
    final l = context.t.student.homework.detail.actions;
    void open() => context.go('/student/assignments/${item.id}');
    final Widget buttons = switch (item.status) {
      StudentAssignmentStatus.todo => TkButton(label: item.kind == AssignmentKind.test ? l.startTest : l.start, trailingIcon: LucideIcons.arrowRight, onPressed: open),
      StudentAssignmentStatus.inProgress => TkButton(label: l.continueWork, trailingIcon: LucideIcons.arrowRight, onPressed: open),
      StudentAssignmentStatus.marked => TkButton(label: l.seeMarks, trailingIcon: LucideIcons.arrowRight, onPressed: open),
      StudentAssignmentStatus.handedIn || StudentAssignmentStatus.late => TkButton(label: l.seeAnswers, variant: TkButtonVariant.outline, onPressed: open),
      StudentAssignmentStatus.missing => _missedActions(context, asked, open),
    };
    final step = _asking ? _askStep(context) : buttons;
    final body = Align(alignment: Alignment.centerLeft, child: step);
    if (TkMotion.reduced(context)) return body;
    return AnimatedSize(duration: TkMotion.field, curve: TkMotion.easeOut, alignment: Alignment.topLeft, child: body);
  }

  Widget _missedActions(BuildContext context, bool asked, VoidCallback open) {
    final tk = context.tk;
    final l = context.t.student.homework.detail.actions;
    final canDo = canStillHandIn(widget.item, widget.now);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (canDo) TkButton(label: l.doNow, trailingIcon: LucideIcons.arrowRight, onPressed: open),
            if (!asked)
              TkButton(
                label: l.askMore,
                icon: LucideIcons.calendarClock,
                variant: canDo ? TkButtonVariant.outline : TkButtonVariant.primary,
                onPressed: () => setState(() => _asking = true),
              ),
          ],
        ),
        if (asked) ...[
          if (canDo) const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: tk.mintSoft, borderRadius: BorderRadius.circular(12)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(LucideIcons.check, size: 16, color: tk.mintInk),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.asked(teacher: _teacher),
                        style: TkType.sans(fontSize: 14, color: tk.ink),
                      ),
                      const SizedBox(height: 4),
                      TkLink(label: l.openDoubts, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: () => context.go('/student/doubts')),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _askStep(BuildContext context) {
    final tk = context.tk;
    final item = widget.item;
    final l = context.t.student.homework.detail.ask;
    final body = item.dueAt == null ? l.body(title: item.title) : l.bodyDue(title: item.title, date: tkDate(item.dueAt!.toLocal()));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.title(teacher: _teacher),
          style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
        ),
        const SizedBox(height: 4),
        Text(body, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
        const SizedBox(height: 10),
        TkTextField(
          controller: _message,
          hint: l.hint,
          maxLines: 5,
          minLines: 3,
          autofocus: true,
          enabled: !_sending,
          error: _error,
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.end,
          children: [
            TkButton(
              label: l.cancel,
              variant: TkButtonVariant.ghost,
              onPressed: _sending
                  ? null
                  : () => setState(() {
                      _asking = false;
                      _error = null;
                    }),
            ),
            TkButton(
              label: l.send(teacher: _teacher),
              icon: LucideIcons.send,
              busy: _sending,
              busyLabel: l.sending,
              onPressed: _send,
            ),
          ],
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.item});

  final StudentAssignment item;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final who = [classLabel(item.classSubject, item.className), if (item.teacherName.trim().isNotEmpty) item.teacherName.trim()].join(' · ');
    return Row(
      children: [
        SubjectBadge(item: item, size: 46),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(who, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              Text(item.title, style: TkType.display(fontSize: 24, color: tk.ink).copyWith(height: 1.15)),
            ],
          ),
        ),
      ],
    );
  }
}

/// Type, questions and marks, time, due, and for missed work how long late work is accepted.
class _Facts extends StatelessWidget {
  const _Facts({required this.item, required this.now});

  final StudentAssignment item;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final tab = tabOf(item);
    final l = context.t.student.homework.detail.facts;
    final teacher = item.teacherName.trim().isEmpty ? context.t.student.homework.detail.notes.yourTeacherCap : item.teacherName.trim();
    final score = item.score;
    final rows = <(String, String, bool)>[
      (l.type, kindText(item.kind), false),
      (l.questions, '${item.questionCount} · ${marksText(item.points)}', true),
      if (tab != HomeworkTab.done) (l.time, l.timeValue(n: item.estimatedMinutes), false),
      (tab == HomeworkTab.todo ? context.t.student.homework.row.due : context.t.student.homework.row.wasDue, dueWhen(item.dueAt), true),
      if (item.status == StudentAssignmentStatus.marked && score != null)
        (l.score, '${tkMarks(score)} / ${item.points}${item.percent == null ? '' : ' · ${tkPct(item.percent)}'}', true), // i18n-ignore: numbers only
      if (item.fromDoubtId != null) (l.why, l.whyValue, false),
      if (canStillHandIn(item, now)) (l.lateWork, item.lateUntil == null ? l.lateStill(teacher: teacher) : l.lateUntil(teacher: teacher, date: dueWhen(item.lateUntil)), false),
    ];
    final label = TkType.sans(fontSize: 14, color: tk.inkMuted);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (k, v, mono) in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 100, child: Text(k, style: label)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    v,
                    style: mono ? TkType.mono(fontSize: 14, color: tk.ink) : TkType.sans(fontSize: 14, color: tk.ink),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
          ),
          const SizedBox(height: 2),
          Text(
            text,
            style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
          ),
        ],
      ),
    );
  }
}
