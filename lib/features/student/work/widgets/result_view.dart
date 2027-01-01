import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/work_items.dart';
import '../state/work_state.dart';
import '../state/work_text.dart';
import '../../progress/progress_logic.dart';
import 'result_question.dart';
import 'work_header.dart';

/// Rows for every question (group parts on their own), with the student's released answer.
List<ResultRow> resultRows(WorkState s) {
  final answers = {for (final a in s.detail?.submission?.answers ?? const <StudentAnswer>[]) a.questionId: a};
  return [
    for (final item in s.items)
      for (var p = 0; p < item.parts.length; p++)
        ResultRow(
          label: item.isGroup ? 'Q${item.number}${item.parts[p].part.isEmpty ? String.fromCharCode(97 + p) : item.parts[p].part}' : 'Q${item.number}',
          question: item.parts[p],
          answer: answers[item.parts[p].id],
        ),
  ];
}

/// Marked work: the score ring with the student's last three, the teacher's note with where the
/// marks went, Doodle's offer, and question by question. No class ranking anywhere.
class ResultView extends StatefulWidget {
  const ResultView({super.key, required this.state, required this.onAsk});

  final WorkState state;
  final void Function(int questionId, String text) onAsk;

  @override
  State<ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends State<ResultView> {
  bool _lostOnly = false;
  bool _practice = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.result.list;
    final s = widget.state;
    final rows = resultRows(s);
    final lostRows = rows.where((r) => r.lost > 0).toList();
    final totalLost = lostRows.fold<double>(0, (sum, r) => sum + r.lost);
    final shown = _lostOnly ? lostRows : rows;
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 1000;
        final score = _ScoreBox(state: s);
        final note = _NoteBox(state: s, lostRows: lostRows, totalLost: totalLost);
        final doodle = totalLost > 0 ? _DoodleBox(lost: totalLost, open: _practice, onPractise: () => setState(() => _practice = !_practice)) : null;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (wide)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(width: 250, child: TkEntrance(index: 1, child: score)),
                    const SizedBox(width: 16),
                    Expanded(child: TkEntrance(index: 2, child: note)),
                    if (doodle != null) ...[const SizedBox(width: 16), SizedBox(width: 300, child: TkEntrance(index: 3, child: doodle))],
                  ],
                ),
              )
            else ...[
              TkEntrance(index: 1, child: score),
              const SizedBox(height: 12),
              TkEntrance(index: 2, child: note),
              if (doodle != null) ...[const SizedBox(height: 12), TkEntrance(index: 3, child: doodle)],
            ],
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l.title,
                  style: TkType.sans(fontSize: 18, fontWeight: FontWeight.w600, color: tk.ink),
                ),
                TkTabs<bool>(
                  dense: true,
                  selected: _lostOnly,
                  onChanged: (v) => setState(() => _lostOnly = v),
                  tabs: [
                    TkTab(value: false, label: l.all(n: rows.length)),
                    TkTab(value: true, label: l.lostOnly),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (shown.isEmpty)
              WorkBox(
                child: TkEmptyState(title: l.noLostTitle, body: l.noLostBody, padding: const EdgeInsets.all(20)),
              ),
            for (var i = 0; i < shown.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TkEntrance(
                  key: ValueKey('r-$_lostOnly-${shown[i].question.id}'),
                  index: i.clamp(0, 6),
                  child: ResultQuestion(row: shown[i], state: s, onAsk: widget.onAsk),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ScoreBox extends StatelessWidget {
  const _ScoreBox({required this.state});

  final WorkState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.result.box;
    final d = state.detail!;
    final score = d.score ?? d.submission?.answers.fold<double>(0, (sum, a) => sum + (a.score ?? 0)) ?? 0;
    final pct = d.percent ?? (d.points == 0 ? 0 : score / d.points * 100);
    final last = state.lastThree;
    return WorkBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TkProgressRing(
            value: d.points == 0 ? 0 : score / d.points,
            size: 120,
            stroke: 12,
            color: scoreColor(tk, pct.toDouble()),
            center: Text(
              '${tkMarks(score)} / ${d.points}',
              style: TkType.mono(fontSize: 22, fontWeight: FontWeight.w600, color: tk.ink),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tkPct(pct),
            style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          if (last.length >= 2) ...[
            const SizedBox(height: 2),
            Text(
              l.lastN(n: last.length, subject: subjectOf(d)),
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 13, color: tk.inkMuted),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              alignment: WrapAlignment.center,
              children: [
                for (final p in last)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(8)),
                    child: Text(
                      tkPct(p),
                      style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _NoteBox extends StatelessWidget {
  const _NoteBox({required this.state, required this.lostRows, required this.totalLost});

  final WorkState state;
  final List<ResultRow> lostRows;
  final double totalLost;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.result.box;
    final d = state.detail!;
    final note = (d.submission?.note.trim().isNotEmpty == true ? d.submission!.note : d.note).trim();
    final teacher = teacherOf(d, capital: true);
    final initials = teacher.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).map((w) => w[0].toUpperCase()).take(2).join();
    return WorkBox(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: tk.paperSunk, shape: BoxShape.circle),
            child: Text(
              initials,
              style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w700, color: tk.ink),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (note.isNotEmpty) ...[
                  Text(
                    l.noteFrom(teacher: teacherOf(d, capital: true)),
                    style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '“$note”',
                    style: TkType.sans(fontSize: 19, fontWeight: FontWeight.w500, color: tk.ink).copyWith(height: 28 / 19),
                  ),
                  const SizedBox(height: 12),
                ],
                if (totalLost == 0)
                  Text(
                    l.fullMarks,
                    style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.mintInk),
                  )
                else ...[
                  Text(
                    l.whereWent(marks: marksText(totalLost)),
                    style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                  ),
                  const SizedBox(height: 6),
                  for (final r in lostRows.take(6))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width < 720 ? 120 : 150,
                            child: Text(
                              '${r.label} · ${typeLabelOf(r.question)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TkType.sans(fontSize: 13.5, color: tk.ink),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TkMeter(value: r.lost / totalLost, height: 8, color: tk.coral),
                          ),
                          const SizedBox(width: 10),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 90),
                            child: Text(
                              marksText(r.lost),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TkType.mono(fontSize: 12.5, color: tk.inkMuted),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DoodleBox extends StatelessWidget {
  const _DoodleBox({required this.lost, required this.open, required this.onPractise});

  final double lost;
  final bool open;
  final VoidCallback onPractise;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.result.box;
    return WorkBox(
      color: tk.marigoldSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DoodleMascot(state: open ? MascotState.waiting : MascotState.ready, size: 48),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l.getBack(marks: marksText(lost)),
                  style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.marigoldInk),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(l.doodleOffer, style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 1.45)),
          const SizedBox(height: 12),
          TkButton(label: l.practise, variant: TkButtonVariant.ink, size: TkButtonSize.sm, onPressed: onPractise),
          RevealSize(
            child: open
                ? Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: DoodleNotConnected(compact: true, message: l.doodleOff),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
