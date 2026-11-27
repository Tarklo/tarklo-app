// Match the following: List I and List II, one to one or matrix match, a grid for the key and
// how it is scored.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../../ui/ui.dart';
import '../../state/bank_logic.dart';
import 'type_draft.dart';

const _matchScoring = [Scoring.perPair, Scoring.perRow, Scoring.allOrNothing];

String _scoringName(Scoring s) => switch (s) {
  Scoring.perPair => 'Per pair',
  Scoring.perRow => 'Per row',
  _ => 'All or nothing',
};

/// The key-pair rules of a match question, kept apart from the widgets so they can be tested.
class MatchKey {
  MatchKey({this.mode = MatchMode.oneToOne, List<MatchPair>? pairs}) : pairs = [...?pairs];

  MatchMode mode;
  final List<MatchPair> pairs;

  bool has(int i, int j) => pairs.contains(MatchPair(i, j));

  /// Ticks or clears a cell. One to one: ticking clears the rest of its row and column.
  void toggle(int i, int j) {
    final p = MatchPair(i, j);
    if (pairs.remove(p)) return;
    if (mode == MatchMode.oneToOne) pairs.removeWhere((q) => q.left == i || q.right == j);
    pairs.add(p);
  }

  /// Switching to one to one keeps the first match in each row and column.
  void setMode(MatchMode m) {
    mode = m;
    if (m != MatchMode.oneToOne) return;
    final seenL = <int>{}, seenR = <int>{};
    pairs.retainWhere((p) => !seenL.contains(p.left) && !seenR.contains(p.right) && seenL.add(p.left) && seenR.add(p.right));
  }

  /// A List I (left) or List II row was removed: its pairs go, later rows move up one.
  void removeRow({required bool left, required int index}) {
    final next = <MatchPair>[];
    for (final p in pairs) {
      final at = left ? p.left : p.right;
      if (at == index) continue;
      final moved = at > index ? at - 1 : at;
      next.add(left ? MatchPair(moved, p.right) : MatchPair(p.left, moved));
    }
    pairs
      ..clear()
      ..addAll(next);
  }

  /// In row order, then column order.
  List<MatchPair> get sorted => [...pairs]..sort((a, b) => a.left != b.left ? a.left - b.left : a.right - b.right);
}

class MatchDraft extends TypeDraft {
  MatchDraft() {
    left.addAll([TextRow(), TextRow(), TextRow()]);
    right.addAll([TextRow(), TextRow(), TextRow(), TextRow()]);
    _all.addAll([...left, ...right]);
  }

  final text = TextEditingController();
  final List<TextRow> left = [];
  final List<TextRow> right = [];
  final Set<TextRow> _all = {};
  final key = MatchKey();
  Scoring scoring = Scoring.perPair;

  static const maxRows = 8;

  @override
  void fill(BankQuestion q) {
    text.text = q.text;
    if (q is! MatchQuestion) return;
    left
      ..clear()
      ..addAll([for (final l in q.left) TextRow(l)]);
    right
      ..clear()
      ..addAll([for (final r in q.right) TextRow(r)]);
    _all.addAll([...left, ...right]);
    key.mode = q.matchMode;
    key.pairs
      ..clear()
      ..addAll(q.pairs);
    scoring = _matchScoring.contains(q.scoring) ? q.scoring : Scoring.perPair;
  }

  void _setMode(MatchMode m, FormScope s) {
    key.setMode(m);
    if (m == MatchMode.oneToOne && scoring == Scoring.perRow) scoring = Scoring.perPair;
    if (m == MatchMode.manyToMany) scoring = Scoring.perRow;
    s.clear('pairs');
    s.changed();
  }

  @override
  List<Widget> fields(BuildContext context, FormScope s) {
    final tk = context.tk;
    return [
      TkTextField(
        label: 'Question',
        controller: text,
        autofocus: !s.editing,
        minLines: 2,
        maxLines: 6,
        hint: 'Match each quantity in List I with its SI unit in List II.',
        error: s.error('text'),
        onChanged: (_) => s.clear('text'),
      ),
      const SizedBox(height: 18),
      const FieldLabel('Kind'),
      Align(
        alignment: Alignment.centerLeft,
        child: Segments<MatchMode>(
          values: MatchMode.values,
          selected: key.mode,
          label: (m) => m == MatchMode.oneToOne ? 'One to one' : 'Matrix match',
          onChanged: (m) => _setMode(m, s),
        ),
      ),
      HelpLine(key.mode == MatchMode.oneToOne ? 'Each item in List II is used once, like most board papers.' : 'A row can match several items, like JEE matrix match.'),
      const SizedBox(height: 18),
      LayoutBuilder(
        builder: (context, c) {
          final one = _list(context, s, left: true);
          final two = _list(context, s, left: false);
          if (c.maxWidth < 440) return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [one, const SizedBox(height: 14), two]);
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: one),
              const SizedBox(width: 12),
              Expanded(child: two),
            ],
          );
        },
      ),
      const HelpLine('Lists can be different lengths.'),
      const SizedBox(height: 18),
      const FieldLabel('Answer key', help: 'Tick where a List I row matches a List II item.'),
      TkShake(
        trigger: s.errors.containsKey('pairs') ? s.shake : null,
        child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: _grid(context, s)),
      ),
      FieldError(s.error('pairs')),
      const SizedBox(height: 18),
      const FieldLabel('Marking'),
      Align(
        alignment: Alignment.centerLeft,
        child: Segments<Scoring>(
          values: key.mode == MatchMode.oneToOne ? const [Scoring.perPair, Scoring.allOrNothing] : _matchScoring,
          selected: scoring,
          label: _scoringName,
          onChanged: (v) {
            scoring = v;
            s.changed();
          },
        ),
      ),
      HelpLine(switch (scoring) {
        Scoring.perPair => 'Every correct pair earns its share.',
        Scoring.perRow => 'A row earns its marks only if every match in it is right.',
        _ => 'Marks only if every match is right.',
      }),
      if (key.mode == MatchMode.manyToMany) Text('A wrong extra tick cancels one right one.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
    ];
  }

  Widget _list(BuildContext context, FormScope s, {required bool left}) {
    final tk = context.tk;
    final rows = left ? this.left : right;
    final errorKey = left ? 'left' : 'right';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FieldLabel(left ? 'List I' : 'List II'),
        AnimatedSize(
          duration: TkMotion.of(context, TkMotion.field),
          curve: TkMotion.easeOut,
          alignment: Alignment.topCenter,
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++)
                TkEntrance(
                  key: ValueKey(rows[i].id),
                  offset: 8,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 28,
                          child: Text(
                            left ? itemLabel(i) : roman(i),
                            textAlign: TextAlign.center,
                            style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
                          ),
                        ),
                        Expanded(
                          child: TkTextField(
                            controller: rows[i].controller,
                            dense: true,
                            hint: left ? 'Item ${itemLabel(i)}' : 'Item ${roman(i)}',
                            onChanged: (_) => s.clear(errorKey),
                          ),
                        ),
                        TkIconButton(
                          icon: LucideIcons.x,
                          label: 'Remove ${left ? itemLabel(i) : roman(i)}',
                          size: 34,
                          onPressed: rows.length <= 1
                              ? null
                              : () {
                                  rows.removeAt(i);
                                  key.removeRow(left: left, index: i);
                                  s.changed();
                                },
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        FieldError(s.error(errorKey)),
        if (rows.length < maxRows)
          Align(
            alignment: Alignment.centerLeft,
            child: TkButton(
              label: left ? 'Add to List I' : 'Add to List II',
              icon: LucideIcons.plus,
              variant: TkButtonVariant.ghost,
              size: TkButtonSize.sm,
              onPressed: () {
                final r = TextRow();
                rows.add(r);
                _all.add(r);
                s.changed();
              },
            ),
          ),
      ],
    );
  }

  static String itemLabel(int i) => String.fromCharCode(65 + i);

  Widget _grid(BuildContext context, FormScope s) {
    final tk = context.tk;
    final head = TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SizedBox(width: 28),
            for (var j = 0; j < right.length; j++)
              SizedBox(
                width: 42,
                child: Text(roman(j), textAlign: TextAlign.center, style: head),
              ),
          ],
        ),
        const SizedBox(height: 4),
        for (var i = 0; i < left.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                SizedBox(width: 28, child: Text(itemLabel(i), style: head)),
                for (var j = 0; j < right.length; j++)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _Cell(
                      on: key.has(i, j),
                      label: '${itemLabel(i)} matches ${roman(j)}',
                      onTap: () {
                        key.toggle(i, j);
                        s.clear('pairs');
                        s.changed();
                      },
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  @override
  Map<String, String> validate() {
    final e = <String, String>{};
    if (text.text.trim().isEmpty) e['text'] = 'Write the question.';
    if (left.any((r) => r.text.isEmpty)) e['left'] = 'Fill in every item, or remove the empty ones.';
    if (right.any((r) => r.text.isEmpty)) e['right'] = 'Fill in every item, or remove the empty ones.';
    if (key.pairs.isEmpty) e['pairs'] = 'Tick at least one match in the answer key.';
    return e;
  }

  @override
  QuestionInput input(CommonFields c) => MatchInput(
    question: text.text.trim(),
    points: c.points,
    difficulty: c.difficulty,
    tags: c.tags,
    working: c.working,
    groupId: c.groupId,
    left: [for (final r in left) r.text],
    right: [for (final r in right) r.text],
    pairs: key.sorted,
    matchMode: key.mode,
    scoring: scoring,
  );

  @override
  void dispose() {
    text.dispose();
    for (final r in _all) {
      r.controller.dispose();
    }
  }
}

/// One cell of the key grid: cobalt with a tick when it matches.
class _Cell extends StatelessWidget {
  const _Cell({required this.on, required this.label, required this.onTap});

  final bool on;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      checked: on,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: label,
        pressScale: .9,
        focusRadius: 8,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, const Duration(milliseconds: 150)),
          width: 34,
          height: 30,
          decoration: BoxDecoration(
            color: on ? tk.cobalt : (s.hovered ? tk.paperSunk : tk.paperRaised),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: on ? tk.cobalt : tk.ruleStrong, width: 1.5),
          ),
          child: AnimatedScale(
            scale: on ? 1 : .4,
            duration: TkMotion.of(context, const Duration(milliseconds: 180)),
            curve: TkMotion.spring,
            child: AnimatedOpacity(
              opacity: on ? 1 : 0,
              duration: TkMotion.of(context, const Duration(milliseconds: 120)),
              child: Icon(LucideIcons.check, size: 14, color: tk.onCobalt),
            ),
          ),
        ),
      ),
    );
  }
}
