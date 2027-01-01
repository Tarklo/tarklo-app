import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../answers/answer_input.dart';
import '../answers/answer_logic.dart';
import '../answers/response_view.dart';
import '../state/work_state.dart';
import '../state/work_text.dart';
import 'work_header.dart';

/// One marked question for the result: what the student wrote, the marking points met (mint)
/// and missed (coral), the teacher's comment, and for lost marks Practise with Doodle and Ask about
/// this mark.
class ResultRow {
  const ResultRow({required this.label, required this.question, this.answer});

  /// "Q2", or "Q7a" for a group part.
  final String label;
  final StudentQuestion question;
  final StudentAnswer? answer;

  double? get score => answer?.score;

  double get lost => score == null ? 0 : (question.points - score!).clamp(0, double.infinity).toDouble();
}

class ResultQuestion extends StatefulWidget {
  const ResultQuestion({super.key, required this.row, required this.state, required this.onAsk});

  final ResultRow row;
  final WorkState state;
  final void Function(int questionId, String text) onAsk;

  @override
  State<ResultQuestion> createState() => _ResultQuestionState();
}

class _ResultQuestionState extends State<ResultQuestion> {
  bool _asking = false;
  final _text = TextEditingController(text: t.student.work.result.question.askSeed);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.result.question;
    final row = widget.row;
    final q = row.question;
    final d = widget.state.detail!;
    final teacher = teacherOf(d, capital: true);
    final score = row.score;
    final query = widget.state.queries[q.id];
    final narrow = MediaQuery.sizeOf(context).width < 720;

    final (Color bg, Color fg) = score == null
        ? (tk.paperSunk, tk.inkMuted)
        : score >= q.points
        ? (tk.mintSoft, tk.mintInk)
        : (tk.coralSoft, tk.coralInk);
    final markPill = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 120),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
        child: Text(
          score == null ? l.notMarked : '${tkMarks(score)} / ${q.points}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: fg),
        ),
      ),
    );

    final yours = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkOverline(l.yourAnswer),
        const SizedBox(height: 6),
        ResponseView(question: q, response: row.answer?.response, uploads: widget.state.uploads),
      ],
    );
    final points = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [TkOverline(l.markingPoints), const SizedBox(height: 6), ..._points(context)]);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 42,
                child: Text(
                  row.label,
                  style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(height: 1.7),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (q.stimulus.trim().isNotEmpty && q.part.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(q.stimulus, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
                      ),
                    Text(AnswerInputView.drawsQuestionText(q) ? plainQuestionText(q.text) : q.text, style: TkType.sans(fontSize: 16, color: tk.ink).copyWith(height: 1.5)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              markPill,
            ],
          ),
          const SizedBox(height: 14),
          Padding(
            padding: EdgeInsets.only(left: narrow ? 0 : 42),
            child: narrow
                ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [yours, const SizedBox(height: 14), points])
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: yours),
                      const SizedBox(width: 14),
                      Expanded(child: points),
                    ],
                  ),
          ),
          if ((row.answer?.feedback ?? '').trim().isNotEmpty)
            Padding(
              padding: EdgeInsets.only(left: narrow ? 0 : 42, top: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(LucideIcons.messageSquare, size: 16, color: tk.inkMuted),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 1.45),
                        children: [
                          TextSpan(
                            text: '$teacher: ',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(text: row.answer!.feedback.trim()),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (row.lost > 0)
            Padding(
              padding: EdgeInsets.only(left: narrow ? 0 : 42, top: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      TkButton(
                        label: l.practiseThis,
                        variant: TkButtonVariant.outline,
                        size: TkButtonSize.sm,
                        onPressed: () => context.go('/student/doodle/question?assignment=${d.id}&question=${q.id}&mode=chat'),
                      ),
                      if (query?.sent != true)
                        TkButton(
                          label: l.askAbout,
                          icon: LucideIcons.messageCircleQuestion,
                          variant: TkButtonVariant.outline,
                          size: TkButtonSize.sm,
                          onPressed: () => setState(() => _asking = !_asking),
                        ),
                    ],
                  ),
                  RevealSize(
                    child: query?.sent == true
                        ? _sent(context, teacher, query!.doubtId!)
                        : _asking
                        ? _composer(context, teacher, query)
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Marking points, what went right first.
  List<Widget> _points(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.result.question;
    final row = widget.row;
    final q = row.question;
    final a = row.answer;
    Widget line(bool ok, String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(ok ? LucideIcons.circleCheck : LucideIcons.circleX, size: 17, color: ok ? tk.mintInk : tk.coralInk),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 1.43)),
          ),
        ],
      ),
    );
    final criteria = a?.criteria ?? const <CriterionResult>[];
    if (criteria.isNotEmpty) {
      return [for (final c in criteria.where((c) => c.met)) line(true, c.text), for (final c in criteria.where((c) => !c.met)) line(false, c.text)];
    }
    final score = a?.score;
    final key = widget.state.detail!.answerKey.where((k) => k.questionId == q.id).firstOrNull;
    final keyText = key == null ? null : _keyText(q, key);
    final out = <Widget>[];
    if (score == null) {
      out.add(Text(l.notMarkedYet, style: TkType.sans(fontSize: 14, color: tk.inkMuted)));
    } else if (score >= q.points) {
      out.add(line(true, l.rightAnswer));
    } else if (score > 0) {
      out.add(line(true, l.partRight(marks: marksText(score), points: q.points)));
      out.add(line(false, l.partNotAll));
    } else {
      out.add(line(false, l.noMatch));
    }
    if (keyText != null && keyText.isNotEmpty) {
      out.add(
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            l.answerKey(answer: keyText),
            style: TkType.mono(fontSize: 13.5, color: tk.ink),
          ),
        ),
      );
    }
    return out;
  }

  static String? _keyText(StudentQuestion q, AnswerKeyEntry k) {
    String option(int index) {
      final pos = q.options.indexWhere((o) => o.index == index);
      return pos < 0 ? '' : '${optionLetter(pos)}. ${q.options[pos].text}';
    }

    return switch (q.type) {
      QuestionType.mcq => k.answerIndex == null ? null : option(k.answerIndex!),
      QuestionType.msq => k.answerIndices.map(option).join('; '),
      QuestionType.nat => k.answer,
      _ => null,
    };
  }

  Widget _composer(BuildContext context, String teacher, MarkQuery? query) {
    final tk = context.tk;
    final l = context.t.student.work.result.question;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: tk.ruleStrong, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.askTitle(teacher: teacher, label: widget.row.label),
              style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
            ),
            const SizedBox(height: 4),
            Text(
              l.askBody(teacher: teacher),
              style: TkType.sans(fontSize: 13, color: tk.inkMuted),
            ),
            const SizedBox(height: 10),
            TkTextField(controller: _text, label: null, hint: l.askHint, maxLines: 4, minLines: 2, error: query?.error),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                TkButton(label: l.cancel, variant: TkButtonVariant.ghost, size: TkButtonSize.sm, onPressed: () => setState(() => _asking = false)),
                TkButton(
                  label: l.send(teacher: teacher),
                  icon: LucideIcons.send,
                  size: TkButtonSize.sm,
                  busy: query?.sending == true,
                  busyLabel: l.sending,
                  onPressed: () {
                    if (_text.text.trim().isEmpty) return;
                    widget.onAsk(widget.row.question.id, _text.text);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sent(BuildContext context, String teacher, int doubtId) {
    final tk = context.tk;
    final l = context.t.student.work.result.question;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(color: tk.mintSoft, borderRadius: BorderRadius.circular(14)),
        child: Wrap(
          spacing: 10,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Icon(LucideIcons.circleCheck, size: 17, color: tk.mintInk),
            Text(
              l.sent(teacher: teacher),
              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.mintInk),
            ),
            TkLink(label: l.openDoubts, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: () => context.go('/student/doubts?doubt=$doubtId')),
          ],
        ),
      ),
    );
  }
}
