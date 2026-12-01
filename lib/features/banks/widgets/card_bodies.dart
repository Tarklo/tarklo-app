// What a question card shows under its meta row, per type: options, the answer, blanks with
// what they accept, List I / List II with the key, the sequence, or a group's passage and parts.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/bank_logic.dart';
import 'bits.dart';

/// The meta row: type, difficulty, marks, preset, working and New.
class CardMeta extends StatelessWidget {
  const CardMeta({super.key, required this.q, this.fresh = false});

  final QuestionSummary q;
  final bool fresh;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final working = workingLabel(q.working);
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        TypeBadge(q.type),
        DifficultyPill(q.difficulty),
        Text(marksLabel(q.points), style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
        if (q.preset != Preset.none) PresetPill(q.preset),
        ?(working == null ? null : WorkingBadge(working)),
        if (fresh) TkPill(label: context.t.banks.card.isNew, tone: TkTone.mint),
      ],
    );
  }
}

/// A ready-made format's name, outlined.
class PresetPill extends StatelessWidget {
  const PresetPill(this.preset, {super.key});

  final Preset preset;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        border: Border.all(color: tk.ruleStrong),
      ),
      child: Text(
        presetLabel(preset),
        style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: tk.inkMuted),
      ),
    );
  }
}

/// "Working required · 1 mark" with a paperclip, on paper-sunk.
class WorkingBadge extends StatelessWidget {
  const WorkingBadge(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.paperclip, size: 12, color: tk.ink),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 11.5, fontWeight: FontWeight.w500, color: tk.ink),
            ),
          ),
        ],
      ),
    );
  }
}

/// A muted line with a mono, mint-ink value: "Key A–iii … · scored per pair".
class KeyLine extends StatelessWidget {
  const KeyLine({super.key, required this.spans});

  /// (text, isValue) runs.
  final List<(String, bool)> spans;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text.rich(
        TextSpan(
          style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 20 / 13),
          children: [
            for (final (t, v) in spans)
              TextSpan(
                text: t,
                style: v ? TkType.mono(fontSize: 13, fontWeight: FontWeight.w500, color: tk.mintInk) : null,
              ),
          ],
        ),
      ),
    );
  }
}

/// The question text and what follows it on the card, by type.
class CardBody extends StatelessWidget {
  const CardBody({super.key, required this.q, this.values, this.query = ''});

  final QuestionSummary q;
  final Map<String, String>? values;
  final String query;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.card;
    final muted = TkType.sans(fontSize: 14, color: tk.inkMuted);
    if (q.isGroup) return _group(context);
    final text = QuestionText(text: q.text, hasVariables: q.hasVariables, values: values, query: query, blanks: q.type == QuestionType.fillBlank);
    final below = switch (q.type) {
      QuestionType.mcq || QuestionType.msq => Padding(
        padding: const EdgeInsets.only(top: 10),
        child: OptionsGrid(q: q, query: query),
      ),
      QuestionType.nat => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text.rich(
          TextSpan(
            style: muted,
            children: runSpans(valueRuns(l.answer(value: mark1), [(q.answer ?? '').isEmpty ? '–' : q.answer!]), TkType.mono(fontSize: 14, color: tk.ink)),
          ),
        ),
      ),
      QuestionType.subjective => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text.rich(
          TextSpan(
            style: muted,
            children: [
              if (q.criteria.isEmpty)
                TextSpan(text: l.markedIdeal)
              else
                ...runSpans(valueRuns(l.markedPoints(n: q.criteria.length, count: mark1), ['${q.criteria.length}']), TkType.mono(fontSize: 14, color: tk.ink)),
              if (q.expectedWords case final w? when w.max > 0) ...[
                const TextSpan(text: ' · '),
                ...runSpans(valueRuns(l.words(range: mark1), ['${w.min}–${w.max}']), TkType.mono(fontSize: 14, color: tk.ink)),
              ],
            ],
          ),
        ),
      ),
      QuestionType.fillBlank => KeyLine(
        spans: [
          ('${l.accepts} ', false),
          for (var k = 0; k < q.blanks.length; k++) ...[if (k > 0) (' · ', false), ('(${q.blanks[k].id}) ', false), (q.blanks[k].accepted.join(' / '), true)],
        ],
      ),
      QuestionType.match => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: MatchLists(left: q.left, right: q.right, query: query),
          ),
          KeyLine(
            spans: [
              if (q.matchMode == MatchMode.manyToMany) ('${l.matrixMatch} · ', false),
              ('${l.key} ', false),
              (matchKey(q.left, q.pairs), true),
              (' · ${l.scored(how: scoringLabel(q.scoring ?? Scoring.perPair))}', false),
            ],
          ),
        ],
      ),
      QuestionType.ordering => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: OrderList(items: q.items, query: query),
          ),
          KeyLine(spans: [(l.orderingNote(how: scoringLabel(q.scoring ?? Scoring.adjacentPairs)), false)]),
        ],
      ),
      _ => const SizedBox.shrink(),
    };
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [text, below]);
  }

  Widget _group(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.card;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (q.title.isNotEmpty)
          HighlightText(
            q.title,
            query: query,
            style: TkType.sans(fontSize: 15.5, fontWeight: FontWeight.w600, color: tk.ink),
          ),
        if (q.stimulus.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(12)),
            child: HighlightText(
              q.stimulus,
              query: query,
              style: TkType.sans(fontSize: 14.5, color: tk.ink).copyWith(height: 22 / 14.5),
            ),
          ),
        const SizedBox(height: 8),
        if (q.children.isEmpty) Text(l.noParts, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
        for (var k = 0; k < q.children.length; k++)
          Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tk.rule),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 30,
                  child: Text(
                    partLabel(k),
                    style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
                  ),
                ),
                Expanded(
                  child: QuestionText(text: q.children[k].text, query: query, fontSize: 14, height: 20, blanks: q.children[k].type == QuestionType.fillBlank),
                ),
                const SizedBox(width: 8),
                Icon(TkQuestionTypes.icon(q.children[k].type.wire), size: 13, color: tk.inkMuted),
                const SizedBox(width: 4),
                // A longer line (another language) wraps instead of pushing the part off the card.
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 120),
                  child: Text(
                    _partMeta(q.children[k], l.working),
                    textAlign: TextAlign.end,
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

/// "2 marks", or "2 marks · working" when the part asks for the student's working.
String _partMeta(QuestionSummary part, String working) => part.working.asksForWorking ? '${marksLabel(part.points)} · $working' : marksLabel(part.points);

/// List I (A, B, C …) beside List II (i, ii, iii …).
class MatchLists extends StatelessWidget {
  const MatchLists({super.key, required this.left, required this.right, this.query = ''});

  final List<String> left;
  final List<String> right;
  final String query;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.common;
    final style = TkType.sans(fontSize: 14, color: tk.inkMuted);
    Widget col(String head, List<String> items, String Function(int) key) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          head,
          style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(letterSpacing: .9),
        ),
        const SizedBox(height: 4),
        for (var k = 0; k < items.length; k++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                KeySquare(key(k)),
                const SizedBox(width: 8),
                Expanded(
                  child: HighlightText(items[k], query: query, style: style),
                ),
              ],
            ),
          ),
      ],
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: col(l.listI.toUpperCase(), left, (k) => String.fromCharCode(65 + k))),
        const SizedBox(width: 20),
        Expanded(child: col(l.listII.toUpperCase(), right, roman)),
      ],
    );
  }
}

/// The items in the correct order, numbered on mint-soft.
class OrderList extends StatelessWidget {
  const OrderList({super.key, required this.items, this.query = ''});

  final List<String> items;
  final String query;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var k = 0; k < items.length; k++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                KeySquare('${k + 1}', background: tk.mintSoft, color: tk.mintInk),
                const SizedBox(width: 8),
                Expanded(
                  child: HighlightText(
                    items[k],
                    query: query,
                    style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Options in two columns, A–H, with the right ones ticked in mint-ink.
class OptionsGrid extends StatelessWidget {
  const OptionsGrid({super.key, required this.q, this.query = ''});

  final QuestionSummary q;
  final String query;

  bool _right(int i) => q.type == QuestionType.msq ? q.answerIndices.contains(i) : q.answerIndex == i;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return LayoutBuilder(
      builder: (context, c) {
        final two = c.maxWidth >= 420;
        final w = two ? (c.maxWidth - 16) / 2 : c.maxWidth;
        return Wrap(
          spacing: 16,
          runSpacing: 6,
          children: [
            for (var i = 0; i < q.options.length; i++)
              SizedBox(
                width: w,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    KeySquare(String.fromCharCode(65 + i), background: _right(i) ? tk.mintInk : tk.paperSunk, color: _right(i) ? tk.paperRaised : tk.ink),
                    const SizedBox(width: 8),
                    Flexible(
                      child: HighlightText(
                        q.options[i],
                        query: query,
                        style: TkType.sans(fontSize: 14, color: _right(i) ? tk.ink : tk.inkMuted),
                      ),
                    ),
                    if (_right(i)) ...[
                      const SizedBox(width: 6),
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Semantics(
                          label: context.t.banks.card.rightAnswer,
                          child: Icon(LucideIcons.check, size: 15, color: tk.mintInk),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
