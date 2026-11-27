import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../ui/ui.dart';
import '../state/bank_logic.dart';
import '../state/question_inputs.dart';
import 'bits.dart';

/// The opened part of a card: variables, marking points or the answer, and a word on what Zuro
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
    final muted = TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 22 / 14);
    Widget block(String heading, Widget child) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [MiniHeading(heading), child]);

    if (q.isGroup) {
      final parts = [for (var i = 0; i < q.children.length; i++) partLabel(i)].join(' ');
      return (
        block('Passage', Text(q.children.isEmpty ? 'Printed once, then the parts under one number.' : 'Printed once, then the parts as $parts under one number.', style: muted)),
        block(
          'Marks',
          Text(q.children.isEmpty ? 'Added up from the parts.' : '${q.children.map((c) => c.points).join(' + ')} = ${q.points}, added up from the parts.', style: muted),
        ),
      );
    }
    if (q.hasVariables) {
      return (
        block('Variables', _variables(context)),
        block('How variants work', Text('Zuro changes only the values in blue and works out the new answer, so the method stays the same.', style: muted)),
      );
    }
    switch (q.type) {
      case QuestionType.subjective:
        return (
          block(
            'Marking points',
            q.criteria.isEmpty
                ? Text('No marking points yet. Add them with Edit.', style: muted)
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
          block('Ideal answer', Text((q.idealAnswer ?? '').isEmpty ? 'Not written yet.' : q.idealAnswer!, style: muted)),
        );
      case QuestionType.mcq:
      case QuestionType.msq:
        final right = [
          for (var i = 0; i < q.options.length; i++)
            if (q.type == QuestionType.msq ? q.answerIndices.contains(i) : q.answerIndex == i) q.options[i],
        ];
        return (
          block(
            'Answer',
            Text(
              right.isEmpty ? 'No answer set.' : right.join(', '),
              style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 22 / 14),
            ),
          ),
          block('Variants', Text("Zuro reshuffles the options so neighbours don't share answers.", style: muted)),
        );
      case QuestionType.nat:
        return (
          block('Answer', Text((q.answer ?? '').isEmpty ? '–' : q.answer!, style: TkType.mono(fontSize: 14, color: tk.ink))),
          block('Tags', q.tags.isEmpty ? Text('No tags yet.', style: muted) : Wrap(spacing: 6, runSpacing: 6, children: [for (final t in q.tags) TkTag(t)])),
        );
      case QuestionType.fillBlank:
        return (
          block(
            'Blanks',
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
                              ? 'Number${b.tolerance > 0 ? ' · ± ${_num(b.tolerance)}' : ''}'
                              : 'Text · ${b.caseSensitive ? 'case sensitive' : 'not case sensitive'}',
                          style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          block('Marking', Text('Marks split evenly across blanks. Answers are trimmed and matched without case.', style: muted)),
        );
      case QuestionType.match:
        final many = q.matchMode == MatchMode.manyToMany;
        return (
          block(
            "How it's marked",
            Text(
              '${many ? 'Each row can match several items. ' : 'Each item in List II is used once. '}${switch (q.scoring) {
                Scoring.perRow => 'A row earns its marks only if every match in it is right.',
                Scoring.allOrNothing => 'Marks only if every match is right.',
                _ => 'Every correct pair earns its share.',
              }}',
              style: muted,
            ),
          ),
          block('On the paper', Text('Printed as a List I / List II table${many ? ' with a grid to tick' : ''}.', style: muted)),
        );
      case QuestionType.ordering:
        return (
          block(
            "How it's marked",
            Text(switch (q.scoring) {
              Scoring.perPosition => 'Per position: each item in its exact place earns a share.',
              Scoring.allOrNothing => 'All or nothing: marks only for the whole sequence right.',
              _ => "Adjacent pairs: each pair in the right order earns a share, so one early slip doesn't cost everything.",
            }, style: muted),
          ),
          block('Exam style', Text('Convert to MCQ makes four sequences to choose from.', style: muted)),
        );
      case GroupItemType.group:
        return (const SizedBox.shrink(), const SizedBox.shrink());
    }
  }

  static String _num(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  Widget _variables(BuildContext context) {
    final tk = context.tk;
    if (failed) {
      return Row(
        children: [
          Flexible(
            child: Text("Couldn't load the variables.", style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
          ),
          const SizedBox(width: 8),
          TkLink(label: 'Try again', onPressed: onRetry),
        ],
      );
    }
    final vars = details == null ? null : variablesOf(details!);
    if (vars == null || loading) {
      return Row(
        children: [
          SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: tk.cobalt)),
          const SizedBox(width: 8),
          Text('Loading the variables…', style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
        ],
      );
    }
    if (vars.isEmpty) return Text('No variables.', style: TkType.sans(fontSize: 14, color: tk.inkMuted));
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
