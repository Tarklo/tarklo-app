// Fill in the blanks: a sentence with {{1}}, {{2}} placeholders and the answers each blank accepts.

import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../../ui/ui.dart';
import '../../state/bank_logic.dart';
import '../bits.dart';
import 'type_draft.dart';

/// One blank being edited.
class BlankRow {
  BlankRow(this.n, {String accepted = '', this.kind = BlankKind.text, double tolerance = 0, this.caseSensitive = false})
    : accepted = TextEditingController(text: accepted),
      tolerance = TextEditingController(text: tolerance == 0 ? '' : '$tolerance');

  final int n;
  final TextEditingController accepted;
  final TextEditingController tolerance;
  final FocusNode focus = FocusNode();
  BlankKind kind;
  final bool caseSensitive;

  List<String> get answers => [
    for (final a in accepted.text.split(','))
      if (a.trim().isNotEmpty) a.trim(),
  ];

  double? get toleranceValue {
    final raw = tolerance.text.trim();
    final v = raw.isEmpty ? 0.0 : double.tryParse(raw);
    return v == null || v < 0 ? null : v;
  }

  void dispose() {
    accepted.dispose();
    tolerance.dispose();
    focus.dispose();
  }
}

/// The sentence (with Insert blank at cursor), the accepted answers per blank with a Text /
/// Number kind, and a preview of what students see.
class FillBlankDraft extends TypeDraft {
  final text = TextEditingController();

  /// By blank number; rows stay when their placeholder is deleted, so retyping it keeps the answers.
  final Map<int, BlankRow> rows = {};

  List<int> get _numbers => blankNumbers(text.text)..sort();

  @override
  void fill(BankQuestion q) {
    text.text = q.text;
    if (q is FillBlankQuestion) {
      for (final b in q.blanks) {
        rows[b.id] = BlankRow(b.id, accepted: b.accepted.join(', '), kind: b.kind, tolerance: b.tolerance, caseSensitive: b.caseSensitive);
      }
    }
  }

  void _sync() {
    for (final n in _numbers) {
      rows.putIfAbsent(n, () => BlankRow(n));
    }
  }

  /// Puts the next `{{n}}` where the caret was (or at the end) and focuses its answers.
  void insertBlank(FormScope s) {
    final nums = blankNumbers(text.text);
    final n = (nums.isEmpty ? 0 : nums.reduce(math.max)) + 1;
    final token = '{{$n}}';
    final v = text.text;
    final sel = text.selection;
    // At the caret; with a range selected, just after it (the selected words stay).
    final start = sel.isValid ? sel.end.clamp(0, v.length) : v.length;
    final spaced = start > 0 && v[start - 1] != ' ' ? ' $token' : token;
    text.value = TextEditingValue(
      text: v.replaceRange(start, start, spaced),
      selection: TextSelection.collapsed(offset: start + spaced.length),
    );
    _sync();
    s.clear('text');
    s.changed();
    WidgetsBinding.instance.addPostFrameCallback((_) => rows[n]?.focus.requestFocus());
  }

  @override
  List<Widget> fields(BuildContext context, FormScope s) {
    final tk = context.tk;
    final nums = _numbers;
    return [
      TkTextField(
        label: 'Sentence',
        controller: text,
        autofocus: !s.editing,
        minLines: 3,
        maxLines: 8,
        hint: 'The SI unit of charge is the {{1}}.',
        error: s.error('text'),
        onChanged: (_) {
          _sync();
          s.clear('text');
          s.changed();
        },
      ),
      const SizedBox(height: 8),
      Wrap(
        spacing: 10,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          TkButton(label: 'Insert blank at cursor', icon: LucideIcons.plus, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => insertBlank(s)),
          Text('Blanks show as {{1}}, {{2}}. One blank also works as a one-word answer.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
        ],
      ),
      const SizedBox(height: 18),
      const FieldLabel('Accepted answers'),
      if (nums.isEmpty) Text('Add a blank to the sentence to set its answers.', style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
      AnimatedSize(
        duration: TkMotion.of(context, TkMotion.field),
        curve: TkMotion.easeOut,
        alignment: Alignment.topCenter,
        child: Column(
          children: [for (final n in nums) TkEntrance(key: ValueKey('blank-$n'), offset: 8, child: _row(context, s, rows[n]!))],
        ),
      ),
      const HelpLine('Text is matched without case or extra spaces. Numbers accept a tolerance you set.', top: 2),
      const SizedBox(height: 14),
      PreviewBox(
        child: text.text.trim().isEmpty
            ? Text('Your sentence shows here.', style: TkType.sans(fontSize: 14, color: tk.inkMuted))
            : QuestionText(text: text.text, blanks: true, fontSize: 14, height: 24),
      ),
    ];
  }

  Widget _row(BuildContext context, FormScope s, BlankRow r) {
    final key = 'blank${r.n}';
    final kind = SizedBox(
      width: 150,
      child: Segments<BlankKind>(
        values: BlankKind.values,
        selected: r.kind,
        label: (k) => k == BlankKind.text ? 'Text' : 'Number',
        onChanged: (k) {
          r.kind = k;
          s.clear(key);
          s.changed();
        },
      ),
    );
    final answers = TkTextField(
      controller: r.accepted,
      focusNode: r.focus,
      dense: true,
      mono: r.kind == BlankKind.number,
      hint: r.kind == BlankKind.number ? '4, 4.0' : 'Separate answers with commas',
      error: s.error(key),
      onChanged: (_) => s.clear(key),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: LayoutBuilder(
        builder: (context, c) {
          final narrow = c.maxWidth < 420;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: SizedBox(
                      width: 48,
                      child: Align(alignment: Alignment.centerLeft, child: BlankChip('(${r.n})')),
                    ),
                  ),
                  Expanded(child: answers),
                  if (!narrow) ...[const SizedBox(width: 8), Padding(padding: const EdgeInsets.only(top: 4), child: kind)],
                ],
              ),
              if (narrow || r.kind == BlankKind.number)
                Padding(
                  padding: const EdgeInsets.only(left: 48, top: 6),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (narrow) kind,
                      if (r.kind == BlankKind.number)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Tolerance ±', style: TkType.sans(fontSize: 13, color: context.tk.inkMuted)),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 90,
                              child: TkTextField(
                                controller: r.tolerance,
                                dense: true,
                                mono: true,
                                hint: '0',
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                onChanged: (_) => s.clear(key),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  @override
  Map<String, String> validate() {
    final e = <String, String>{};
    final nums = _numbers;
    if (text.text.trim().isEmpty) {
      e['text'] = 'Write the sentence.';
    } else if (nums.isEmpty) {
      e['text'] = 'Add at least one blank with Insert blank at cursor.';
    } else if (nums.last != nums.length) {
      e['text'] = 'Number the blanks {{1}} to {{${nums.length}}} with no gaps.';
    }
    for (final n in nums) {
      final r = rows[n];
      if (r == null) continue;
      final answers = r.answers;
      if (answers.isEmpty) {
        e['blank$n'] = 'Give at least one accepted answer.';
      } else if (r.kind == BlankKind.number && answers.any((a) => double.tryParse(a) == null)) {
        e['blank$n'] = 'A number blank accepts numbers only.';
      } else if (r.kind == BlankKind.number && r.toleranceValue == null) {
        e['blank$n'] = 'Use a tolerance of 0 or more.';
      }
    }
    return e;
  }

  @override
  QuestionInput input(CommonFields c) => FillBlankInput(
    question: text.text.trim(),
    points: c.points,
    difficulty: c.difficulty,
    tags: c.tags,
    working: c.working,
    groupId: c.groupId,
    blanks: [
      for (final n in _numbers)
        Blank(
          id: n,
          kind: rows[n]!.kind,
          accepted: rows[n]!.answers,
          caseSensitive: rows[n]!.caseSensitive,
          tolerance: rows[n]!.kind == BlankKind.number ? (rows[n]!.toleranceValue ?? 0) : 0,
        ),
    ],
  );

  @override
  void dispose() {
    text.dispose();
    for (final r in rows.values) {
      r.dispose();
    }
  }
}
