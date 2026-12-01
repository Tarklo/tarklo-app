// The type-specific parts of the question editor: options with the right answer, marking
// points for written answers.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/bank_logic.dart';
import 'bits.dart';
import 'form_bits.dart';

int _nextRowId = 0;

/// One option being edited.
class OptionRow {
  OptionRow({String text = '', this.correct = false}) : controller = TextEditingController(text: text), id = _nextRowId++;

  final TextEditingController controller;
  final int id;
  bool correct;
}

/// One marking point being edited.
class PointRow {
  PointRow({String text = '', this.marks = 1}) : controller = TextEditingController(text: text), id = _nextRowId++;

  final TextEditingController controller;
  final int id;
  int marks;
}

/// Options A–H. For MCQ ticking one clears the others; for MSQ any number can be ticked.
class OptionsEditor extends StatelessWidget {
  const OptionsEditor({super.key, required this.rows, required this.multi, required this.onChanged, this.error, this.shake});

  final List<OptionRow> rows;
  final bool multi;

  /// Called after [rows] changed in place.
  final VoidCallback onChanged;
  final String? error;
  final Object? shake;

  static const maxOptions = 8;

  void _toggle(int i) {
    if (multi) {
      rows[i].correct = !rows[i].correct;
    } else {
      for (var k = 0; k < rows.length; k++) {
        rows[k].correct = k == i;
      }
    }
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.editor.choice;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.options,
          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
        ),
        const SizedBox(height: 2),
        Text(multi ? l.tickMany : l.tickOne, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
        const SizedBox(height: 8),
        TkShake(
          trigger: shake,
          child: AnimatedSize(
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
                            width: 22,
                            child: Text(
                              String.fromCharCode(65 + i),
                              textAlign: TextAlign.center,
                              style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TkTextField(
                              controller: rows[i].controller,
                              hint: l.option(letter: String.fromCharCode(65 + i)),
                              dense: true,
                              textInputAction: TextInputAction.next,
                            ),
                          ),
                          const SizedBox(width: 6),
                          _RightToggle(
                            on: rows[i].correct,
                            multi: multi,
                            label: l.optionRight(letter: String.fromCharCode(65 + i)),
                            onTap: () => _toggle(i),
                          ),
                          TkIconButton(
                            icon: LucideIcons.x,
                            label: l.removeOption(letter: String.fromCharCode(65 + i)),
                            onPressed: rows.length <= 2
                                ? null
                                : () {
                                    rows.removeAt(i);
                                    onChanged();
                                  },
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        _ErrorLine(error),
        if (rows.length < maxOptions)
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: TkButton(
                label: l.addOption,
                icon: LucideIcons.plus,
                variant: TkButtonVariant.outline,
                size: TkButtonSize.sm,
                onPressed: () {
                  rows.add(OptionRow());
                  onChanged();
                },
              ),
            ),
          ),
      ],
    );
  }
}

/// Marks an option right: a mint-ink tick on mint-soft when on.
class _RightToggle extends StatelessWidget {
  const _RightToggle({required this.on, required this.multi, required this.label, required this.onTap});

  final bool on;
  final bool multi;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      checked: on,
      child: Tooltip(
        message: on ? context.t.banks.editor.choice.rightAnswer : context.t.banks.editor.choice.markRight,
        waitDuration: const Duration(milliseconds: 600),
        child: TkPressable(
          onTap: onTap,
          semanticLabel: label,
          pressScale: .92,
          focusRadius: 10,
          builder: (context, s) => AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            width: 34,
            height: 34,
            decoration: BoxDecoration(color: on ? tk.mintSoft : (s.hovered ? tk.paperSunk : Colors.transparent), borderRadius: BorderRadius.circular(10)),
            child: AnimatedSwitcher(
              duration: TkMotion.of(context, const Duration(milliseconds: 160)),
              child: Icon(on ? LucideIcons.check : (multi ? LucideIcons.square : LucideIcons.circle), key: ValueKey(on), size: 18, color: on ? tk.mintInk : tk.inkMuted),
            ),
          ),
        ),
      ),
    );
  }
}

/// Marking points for a written answer, each with its marks.
class MarkingPointsEditor extends StatelessWidget {
  const MarkingPointsEditor({super.key, required this.rows, required this.totalMarks, required this.onChanged});

  final List<PointRow> rows;
  final int totalMarks;
  final VoidCallback onChanged;

  static const maxPoints = 12;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.editor.points;
    final sum = rows.where((r) => r.controller.text.trim().isNotEmpty).fold<int>(0, (n, r) => n + r.marks);
    final muted = TkType.sans(fontSize: 12, color: tk.inkMuted);
    final mono = TkType.mono(fontSize: 12, color: tk.ink);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.title,
          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
        ),
        const SizedBox(height: 2),
        Text(l.help, style: muted),
        const SizedBox(height: 8),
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
                          width: 22,
                          child: Text(
                            '${i + 1}',
                            textAlign: TextAlign.center,
                            style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: TkTextField(controller: rows[i].controller, hint: l.placeholder, dense: true, onChanged: (_) => onChanged()),
                        ),
                        const SizedBox(width: 6),
                        IntStepper(
                          value: rows[i].marks,
                          min: 0,
                          max: 100,
                          label: context.t.banks.tags.marksNoun,
                          onChanged: (v) {
                            rows[i].marks = v;
                            onChanged();
                          },
                        ),
                        TkIconButton(
                          icon: LucideIcons.x,
                          label: l.remove(n: i + 1),
                          onPressed: () {
                            rows.removeAt(i);
                            onChanged();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (rows.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text.rich(
              TextSpan(
                style: muted,
                children: runSpans(valueRuns(l.sum(n: totalMarks, sum: mark1, total: mark2), ['$sum', '$totalMarks']), mono),
              ),
            ),
          ),
        if (rows.length < maxPoints)
          Align(
            alignment: Alignment.centerLeft,
            child: TkButton(
              label: l.add,
              icon: LucideIcons.plus,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              onPressed: () {
                rows.add(PointRow());
                onChanged();
              },
            ),
          ),
      ],
    );
  }
}

class _ErrorLine extends StatelessWidget {
  const _ErrorLine(this.error);

  final String? error;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return AnimatedSize(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      curve: TkMotion.easeOut,
      alignment: Alignment.topLeft,
      child: error == null
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(error!, style: TkType.sans(fontSize: 13, color: tk.danger)),
                  ),
                ],
              ),
            ),
    );
  }
}
