// Put in order: the items in the correct order (drag, or move up and down), how it is scored,
// and Convert to MCQ.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../../ui/ui.dart';
import '../../state/question_inputs.dart';
import 'type_draft.dart';

const _orderScoring = [Scoring.adjacentPairs, Scoring.perPosition, Scoring.allOrNothing];

String _scoringName(Scoring s) => switch (s) {
  Scoring.adjacentPairs => 'Adjacent pairs',
  Scoring.perPosition => 'Per position',
  _ => 'All or nothing',
};

class OrderingDraft extends TypeDraft {
  OrderingDraft() {
    items.addAll([TextRow(), TextRow(), TextRow(), TextRow()]);
    _all.addAll(items);
  }

  final text = TextEditingController();
  final List<TextRow> items = [];
  final Set<TextRow> _all = {};
  Scoring scoring = Scoring.adjacentPairs;

  /// Convert to MCQ was pressed: an MCQ is made beside it when the question saves.
  bool convert = false;

  static const maxItems = 10;

  @override
  void fill(BankQuestion q) {
    text.text = q.text;
    if (q is! OrderingQuestion) return;
    items
      ..clear()
      ..addAll([for (final t in q.items) TextRow(t)]);
    _all.addAll(items);
    scoring = _orderScoring.contains(q.scoring) ? q.scoring : Scoring.adjacentPairs;
  }

  void _move(int from, int to, FormScope s) {
    if (to < 0 || to >= items.length || from == to) return;
    items.insert(to, items.removeAt(from));
    s.changed();
  }

  @override
  List<Widget> fields(BuildContext context, FormScope s) {
    final tk = context.tk;
    final filled = [for (final r in items) r.text];
    final choices = convert && filled.every((t) => t.isNotEmpty) ? orderingChoices(filled) : null;
    return [
      TkTextField(
        label: 'Question',
        controller: text,
        autofocus: !s.editing,
        minLines: 2,
        maxLines: 6,
        hint: 'Put the stages of the water cycle in order.',
        error: s.error('text'),
        onChanged: (_) => s.clear('text'),
      ),
      const SizedBox(height: 18),
      const FieldLabel('Items, in the correct order'),
      TkShake(
        trigger: s.errors.containsKey('items') ? s.shake : null,
        child: ReorderableListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          proxyDecorator: (child, _, a) => AnimatedBuilder(
            animation: a,
            builder: (context, c) => Material(
              color: Colors.transparent,
              elevation: 0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: tk.ink.withValues(alpha: .12 * a.value),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: c,
              ),
            ),
            child: child,
          ),
          onReorderItem: (from, to) => _move(from, to, s),
          children: [for (var k = 0; k < items.length; k++) _row(context, s, k)],
        ),
      ),
      FieldError(s.error('items')),
      if (items.length < maxItems)
        Align(
          alignment: Alignment.centerLeft,
          child: TkButton(
            label: 'Add an item',
            icon: LucideIcons.plus,
            variant: TkButtonVariant.ghost,
            size: TkButtonSize.sm,
            onPressed: () {
              final r = TextRow();
              items.add(r);
              _all.add(r);
              s.changed();
            },
          ),
        ),
      const HelpLine('The order you type is the answer. Students see them shuffled. Drag the grip, or use the arrows, to reorder.'),
      const SizedBox(height: 18),
      const FieldLabel('Marking'),
      Align(
        alignment: Alignment.centerLeft,
        child: Segments<Scoring>(
          values: _orderScoring,
          selected: scoring,
          label: _scoringName,
          onChanged: (v) {
            scoring = v;
            s.changed();
          },
        ),
      ),
      HelpLine(switch (scoring) {
        Scoring.adjacentPairs => 'Each neighbouring pair in the right order earns a share, so one early slip costs little.',
        Scoring.perPosition => 'Each item in its exact place earns a share.',
        _ => 'Marks only for the whole sequence right.',
      }),
      const SizedBox(height: 18),
      Align(
        alignment: Alignment.centerLeft,
        child: TkButton(
          label: convert ? "Don't convert" : 'Convert to MCQ',
          icon: convert ? LucideIcons.x : LucideIcons.circleDot,
          variant: TkButtonVariant.outline,
          size: TkButtonSize.sm,
          onPressed: () {
            convert = !convert;
            s.clear('convert');
            s.changed();
          },
        ),
      ),
      FieldError(s.error('convert')),
      AnimatedSize(
        duration: TkMotion.of(context, TkMotion.field),
        curve: TkMotion.easeOut,
        alignment: Alignment.topCenter,
        child: !convert ? const SizedBox(width: double.infinity) : Padding(padding: const EdgeInsets.only(top: 10), child: _conversion(context, choices, filled)),
      ),
    ];
  }

  Widget _row(BuildContext context, FormScope s, int k) {
    final tk = context.tk;
    final r = items[k];
    return Padding(
      key: ValueKey(r.id),
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          ReorderableDragStartListener(
            index: k,
            child: MouseRegion(
              cursor: SystemMouseCursors.grab,
              child: Semantics(
                label: 'Drag to reorder',
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Icon(LucideIcons.gripVertical, size: 16, color: tk.inkMuted),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 24,
            child: Text(
              '${k + 1}',
              textAlign: TextAlign.center,
              style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: TkTextField(controller: r.controller, dense: true, hint: 'Item ${k + 1}', onChanged: (_) => s.clear('items')),
          ),
          TkIconButton(icon: LucideIcons.arrowUp, label: 'Move item ${k + 1} up', size: 32, onPressed: k == 0 ? null : () => _move(k, k - 1, s)),
          TkIconButton(icon: LucideIcons.arrowDown, label: 'Move item ${k + 1} down', size: 32, onPressed: k == items.length - 1 ? null : () => _move(k, k + 1, s)),
          TkIconButton(
            icon: LucideIcons.x,
            label: 'Remove item ${k + 1}',
            size: 32,
            onPressed: items.length <= 2
                ? null
                : () {
                    items.removeAt(k);
                    s.changed();
                  },
          ),
        ],
      ),
    );
  }

  Widget _conversion(BuildContext context, OrderingAsMcq? c, List<String> filled) {
    final tk = context.tk;
    final muted = TkType.sans(fontSize: 12, color: tk.inkMuted);
    if (c == null) {
      return Text(
        filled.length < 3 ? 'An MCQ needs at least 3 items to make four different sequences.' : 'Fill in every item to see the four sequences.',
        style: TkType.sans(fontSize: 13, color: tk.inkMuted),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var k = 0; k < c.labelled.length; k++)
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text('${itemLetter(k)}. ${c.labelled[k]}', style: TkType.sans(fontSize: 13, color: tk.ink)),
          ),
        const SizedBox(height: 6),
        for (var k = 0; k < c.options.length; k++)
          TkEntrance(
            index: k,
            offset: 6,
            child: Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: k == c.answerIndex ? tk.mintSoft : tk.paperSunk, borderRadius: BorderRadius.circular(10)),
              child: Text('(${String.fromCharCode(97 + k)}) ${c.options[k]}', style: TkType.mono(fontSize: 13.5, color: k == c.answerIndex ? tk.mintInk : tk.ink)),
            ),
          ),
        Text('Saved as a separate MCQ in this bank when you save. The right sequence is in green.', style: muted),
      ],
    );
  }

  @override
  Map<String, String> validate() {
    final e = <String, String>{};
    if (text.text.trim().isEmpty) e['text'] = 'Write the question.';
    if (items.length < 2) {
      e['items'] = 'Add at least 2 items.';
    } else if (items.any((r) => r.text.isEmpty)) {
      e['items'] = 'Fill in every item, or remove the empty ones.';
    }
    if (convert && items.length < 3) e['convert'] = 'An MCQ needs at least 3 items.';
    return e;
  }

  @override
  QuestionInput input(CommonFields c) => OrderingInput(
    question: text.text.trim(),
    points: c.points,
    difficulty: c.difficulty,
    tags: c.tags,
    working: c.working,
    groupId: c.groupId,
    items: [for (final r in items) r.text],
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
