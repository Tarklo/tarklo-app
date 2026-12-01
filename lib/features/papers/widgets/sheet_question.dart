import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import '../state/paper_logic.dart';
import '../state/print_logic.dart';

/// The sheet always uses the Day pens: it is a piece of paper, not a screen.
const _pen = TarkloColors.day;

/// One numbered question on the A4 preview, printed the way its type prints: options, blanks,
/// a List I / List II table, a sequence, or a group's stimulus with its parts (a), (b)….
class SheetQuestion extends StatelessWidget {
  const SheetQuestion({super.key, required this.number, required this.q, required this.showKey, required this.setB});

  final int number;
  final QuestionSummary q;
  final bool showKey, setB;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: _NumberedRow(
        label: '$number.',
        labelWidth: 20,
        points: q.points,
        child: SheetQuestionBody(q: q, showKey: showKey, setB: setB),
      ),
    );
  }
}

/// "n." on the left, the question in the middle, "[marks]" on the right.
class _NumberedRow extends StatelessWidget {
  const _NumberedRow({required this.label, required this.labelWidth, required this.points, required this.child});

  final String label;
  final double labelWidth;
  final int points;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context).style;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: labelWidth, child: Text(label)),
        const SizedBox(width: 4),
        Expanded(child: child),
        const SizedBox(width: 4),
        SizedBox(
          width: 22,
          child: Text(
            '[$points]',
            textAlign: TextAlign.right,
            style: base.copyWith(color: _pen.inkMuted),
          ),
        ),
      ],
    );
  }
}

/// What goes under the number for [q], with its working box when it asks for working.
class SheetQuestionBody extends StatelessWidget {
  const SheetQuestionBody({super.key, required this.q, required this.showKey, required this.setB});

  final QuestionSummary q;
  final bool showKey, setB;

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context).style;
    final key = base.copyWith(color: _pen.cobalt, fontWeight: FontWeight.w600);
    final note = base.copyWith(fontSize: 9.5, color: _pen.inkMuted);
    Widget answer(String text) => Text('Answer: $text', style: key); // i18n-ignore

    final children = <Widget>[
      ...switch (q.type) {
        GroupItemType.group => _group(context, base),
        QuestionType.fillBlank => [_blanks(base, key)],
        QuestionType.match => [
          Text(q.text),
          if (isMatrix(q)) Text('Matrix match: a row can match more than one item.', style: note), // i18n-ignore
          _MatchTable(rows: matchRows(q)),
          if (showKey) answer(matchKey(q)),
        ],
        QuestionType.ordering => [
          Text(q.text),
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [for (final t in printedItems(q)) Text(t)]),
          ),
          if (showKey) answer(orderingKey(q)) else const Text(sequenceLine),
        ],
        QuestionType.mcq || QuestionType.msq => [
          Text(q.text),
          if (q.type == QuestionType.msq) Text('Choose every correct option.', style: note), // i18n-ignore
          if (q.options.isNotEmpty) _options(base, key) else if (showKey) answer(answerText(q, setB: setB)),
        ],
        QuestionType.nat || QuestionType.subjective => [Text(q.text), if (showKey) answer(answerText(q, setB: setB))],
      },
      if (!q.isGroup && asksForWorking(q) && !showKey) const _WorkingBox(),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: children);
  }

  Widget _blanks(TextStyle base, TextStyle key) {
    final pieces = blankPieces(q.text);
    return Text.rich(
      TextSpan(
        children: [
          for (final p in pieces)
            if (p.blank == null) TextSpan(text: p.text) else if (showKey) TextSpan(text: blankAnswer(q, p.blank!), style: key) else TextSpan(text: blankGap(p.blank!)),
        ],
      ),
    );
  }

  Widget _options(TextStyle base, TextStyle key) {
    final opts = printedOptions(q, setB: setB);
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: LayoutBuilder(
        builder: (context, c) {
          final half = ((c.maxWidth - 10) / 2).floorToDouble();
          return Wrap(
            spacing: 10,
            runSpacing: 1,
            children: [
              for (var i = 0; i < opts.options.length; i++)
                SizedBox(
                  width: half,
                  child: AnimatedDefaultTextStyle(
                    duration: TkMotion.of(context, const Duration(milliseconds: 160)),
                    style: showKey && opts.isKey(i) ? key : base,
                    child: Text('(${optionLetter(i)}) ${opts.options[i]}'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _group(BuildContext context, TextStyle base) {
    final heading = groupHeading(q);
    return [
      Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: _pen.ruleStrong),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (heading.isNotEmpty) Text(heading, style: base.copyWith(fontWeight: FontWeight.w600)),
            if (q.stimulus.trim().isNotEmpty) Text(q.stimulus.trim()),
          ],
        ),
      ),
      for (final (i, c) in q.children.indexed)
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: _NumberedRow(
            label: '(${partLetter(i)})',
            labelWidth: 18,
            points: c.points,
            child: SheetQuestionBody(q: c, showKey: showKey, setB: setB),
          ),
        ),
    ];
  }
}

/// List I and List II side by side, ruled like a printed table.
class _MatchTable extends StatelessWidget {
  const _MatchTable({required this.rows});

  final List<MatchRow> rows;

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context).style.copyWith(fontSize: 10.5);
    final border = TableBorder.all(color: _pen.ruleStrong, width: 1);
    Widget cell(String text, {bool head = false}) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Text(text, style: head ? base.copyWith(fontWeight: FontWeight.w600) : base),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Table(
        border: border,
        children: [
          TableRow(children: [cell('List I', head: true), cell('List II', head: true)]), // i18n-ignore
          for (final r in rows) TableRow(children: [cell(r.left), cell(r.right)]),
        ],
      ),
    );
  }
}

/// A ruled box under a question that asks for working.
class _WorkingBox extends StatelessWidget {
  const _WorkingBox();

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context).style;
    final line = _pen.rule;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.fromLTRB(6, 2, 6, 6),
      decoration: BoxDecoration(
        border: Border.all(color: _pen.ruleStrong),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(workingLabel, style: base.copyWith(fontSize: 9.5, color: _pen.inkMuted)),
          for (var i = 0; i < 2; i++) ...[const SizedBox(height: 11), Container(height: 1, color: line)],
        ],
      ),
    );
  }
}
