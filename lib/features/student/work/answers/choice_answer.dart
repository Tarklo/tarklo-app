import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'answer_logic.dart';

/// Multiple choice (one option) and pick-all-that-apply (several). True or false and short group
/// parts sit in a row.
class ChoiceAnswer extends StatelessWidget {
  const ChoiceAnswer({super.key, required this.question, required this.response, required this.onChanged, this.readOnly = false, this.row = false});

  final StudentQuestion question;
  final Json? response;
  final ValueChanged<Json> onChanged;
  final bool readOnly;

  /// Options side by side (true or false, short group parts).
  final bool row;

  bool get _multi => question.type == QuestionType.msq;

  @override
  Widget build(BuildContext context) {
    final r = AnswerResponse(response ?? const {});
    final chosen = _multi ? r.choices.toSet() : {?r.choice};
    final tiles = [
      for (var i = 0; i < question.options.length; i++)
        _OptionTile(
          letter: optionLetter(i),
          text: question.options[i].text,
          selected: chosen.contains(question.options[i].index),
          multi: _multi,
          compact: row,
          onTap: readOnly
              ? null
              : () {
                  final index = question.options[i].index;
                  if (_multi) {
                    final next = {...chosen};
                    next.contains(index) ? next.remove(index) : next.add(index);
                    onChanged({'choices': next.toList()..sort()});
                  } else {
                    onChanged({'choice': index});
                  }
                },
        ),
    ];
    final hint = _multi && !readOnly
        ? Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(context.t.student.work.answers.choice.pickEvery, style: TkType.sans(fontSize: 14, color: context.tk.inkMuted)),
          )
        : const SizedBox.shrink();
    if (row) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          hint,
          LayoutBuilder(
            builder: (context, c) {
              final perRow = c.maxWidth < 480 ? 1 : (tiles.length <= 2 ? 2 : 3);
              final w = (c.maxWidth - 10 * (perRow - 1)) / perRow;
              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [for (final t in tiles) SizedBox(width: w, child: t)],
              );
            },
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        hint,
        for (var i = 0; i < tiles.length; i++) ...[if (i > 0) const SizedBox(height: 10), tiles[i]],
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({required this.letter, required this.text, required this.selected, required this.multi, required this.compact, required this.onTap});

  final String letter;
  final String text;
  final bool selected;
  final bool multi;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: !multi,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: context.t.student.work.answers.choice.option(letter: letter, text: text),
        pressScale: .98,
        focusRadius: 16,
        cursor: onTap == null ? SystemMouseCursors.basic : null,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: compact ? 10 : 12),
          decoration: BoxDecoration(
            color: selected ? tk.actionSoft : tk.paperRaised,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? tk.actionInk : (s.hovered ? tk.inkMuted : tk.ruleStrong), width: 1.5),
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: TkMotion.of(context, TkMotion.hover),
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? tk.action : tk.action.clear,
                  shape: multi ? BoxShape.rectangle : BoxShape.circle,
                  borderRadius: multi ? BorderRadius.circular(8) : null,
                  border: Border.all(color: selected ? tk.actionInk : tk.ruleStrong, width: 1.5),
                ),
                child: multi && selected
                    ? Icon(LucideIcons.check, size: 16, color: tk.onAction)
                    : Text(
                        letter,
                        style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: selected ? tk.onAction : tk.ink),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: TkType.sans(fontSize: compact ? 15 : 16, color: tk.ink).copyWith(height: 1.45),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
