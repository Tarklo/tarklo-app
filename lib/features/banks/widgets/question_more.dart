import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/bank_logic.dart';
import '../state/question_inputs.dart';
import 'bits.dart';

/// The opened part of a card: variables, marking points or the answer, and a word on what Folio
/// can do with it. Two columns when there is room.
class QuestionMore extends StatelessWidget {
  const QuestionMore({super.key, required this.q, this.details, this.loading = false, this.failed = false, required this.onRetry});

  final QuestionSummary q;
  final BankQuestion? details;
  final bool loading;
  final bool failed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final (left, right) = _columns(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(54, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DashedRule(),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, c) {
              if (c.maxWidth < 460) return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [left, const SizedBox(height: 16), right]);
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: left),
                  const SizedBox(width: 16),
                  Expanded(child: right),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  (Widget, Widget) _columns(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.more;
    final how = context.t.banks.moreHow;
    final muted = TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 22 / 14);
    Widget block(String heading, Widget child) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [MiniHeading(heading), child]);

    if (q.isGroup) {
      final parts = [for (var i = 0; i < q.children.length; i++) partLabel(i)].join(' ');
      return (
        block(l.passage, Text(q.children.isEmpty ? l.passageEmpty : l.passageParts(parts: parts), style: muted)),
        block(
          l.marks,
          Text(
            q.children.isEmpty ? l.marksEmpty : l.marksSum(sum: q.children.map((c) => c.points).join(' + '), total: q.points),
            style: muted,
          ),
        ),
      );
    }
    if (q.hasVariables) {
      return (block(l.variables, _variables(context)), block(l.howVariants, Text(l.howVariantsBody, style: muted)));
    }
    switch (q.type) {
      case QuestionType.subjective:
        return (
          block(
            l.markingPoints,
            q.criteria.isEmpty
                ? Text(l.noMarkingPoints, style: muted)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < q.criteria.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 22,
                                child: Text('${i + 1}.', style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
                              ),
                              Expanded(
                                child: Text(
                                  q.criteria[i],
                                  style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 22 / 14),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
          block(l.idealAnswer, Text((q.idealAnswer ?? '').isEmpty ? l.notWritten : q.idealAnswer!, style: muted)),
        );
      case QuestionType.mcq:
      case QuestionType.msq:
        final right = [
          for (var i = 0; i < q.options.length; i++)
            if (q.type == QuestionType.msq ? q.answerIndices.contains(i) : q.answerIndex == i) q.options[i],
        ];
        return (
          block(
            l.answer,
            Text(
              right.isEmpty ? l.noAnswer : right.join(', '),
              style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 22 / 14),
            ),
          ),
          block(l.variants, Text(l.reshuffle, style: muted)),
        );
      case QuestionType.nat:
        return (
          block(l.answer, Text((q.answer ?? '').isEmpty ? '–' : q.answer!, style: TkType.mono(fontSize: 14, color: tk.ink))),
          block(context.t.banks.tags.label, q.tags.isEmpty ? Text(l.noTags, style: muted) : Wrap(spacing: 6, runSpacing: 6, children: [for (final t in q.tags) TkTag(t)])),
        );
      case QuestionType.fillBlank:
        return (
          block(
            l.blanks,
            Column(
              children: [
                for (final b in q.blanks)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: tk.rule)),
                    ),
                    child: Row(
                      children: [
                        BlankChip('(${b.id})'),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(b.accepted.join(', '), style: TkType.sans(fontSize: 14, color: tk.ink)),
                        ),
                        Text(
                          b.kind == BlankKind.number
                              ? (b.tolerance > 0 ? l.kindNumberTol(tol: _num(b.tolerance)) : l.kindNumber)
                              : (b.caseSensitive ? l.kindTextCase : l.kindTextNoCase),
                          style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          block(l.marking, Text(l.blanksMarking, style: muted)),
        );
      case QuestionType.match:
        final many = q.matchMode == MatchMode.manyToMany;
        return (
          block(
            how.howMarked,
            Text(
              '${many ? how.matchMany : how.matchOne} ${switch (q.scoring) {
                Scoring.perRow => context.t.banks.scoring.matchRule.perRow,
                Scoring.allOrNothing => context.t.banks.scoring.matchRule.allOrNothing,
                _ => context.t.banks.scoring.matchRule.perPair,
              }}',
              style: muted,
            ),
          ),
          block(how.onPaper, Text(many ? how.printedGrid : how.printedTable, style: muted)),
        );
      case QuestionType.ordering:
        return (
          block(
            how.howMarked,
            Text(switch (q.scoring) {
              Scoring.perPosition => how.perPosition,
              Scoring.allOrNothing => how.allOrNothing,
              _ => how.adjacent,
            }, style: muted),
          ),
          block(how.examStyle, Text(how.examStyleBody, style: muted)),
        );
      case GroupItemType.group:
        return (const SizedBox.shrink(), const SizedBox.shrink());
    }
  }

  static String _num(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  Widget _variables(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.more;
    if (failed) {
      return Row(
        children: [
          Flexible(
            child: Text(l.loadFailed, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
          ),
          const SizedBox(width: 8),
          TkLink(label: context.t.banks.common.tryAgain, onPressed: onRetry),
        ],
      );
    }
    final vars = details == null ? null : variablesOf(details!);
    if (vars == null || loading) {
      return Row(
        children: [
          SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: tk.cobalt)),
          const SizedBox(width: 8),
          Text(l.loadingVars, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
        ],
      );
    }
    if (vars.isEmpty) return Text(l.noVariables, style: TkType.sans(fontSize: 14, color: tk.inkMuted));
    return Column(
      children: [
        for (final v in vars)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: tk.rule)),
            ),
            child: Row(
              children: [
                VariableChip(v.name, fontSize: 13),
                Text(' = ', style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
                Flexible(
                  child: Text(v.value.isEmpty ? '–' : v.value, style: TkType.mono(fontSize: 14, color: tk.ink)),
                ),
                const Spacer(),
                if (v.description.isNotEmpty)
                  Flexible(
                    child: Text(
                      v.description,
                      textAlign: TextAlign.right,
                      style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
