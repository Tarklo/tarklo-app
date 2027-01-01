import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'answer_logic.dart';

/// Match the following: a picker beside each List I item. Many-to-many questions let a row take
/// several List II items.
class MatchAnswer extends StatelessWidget {
  const MatchAnswer({super.key, required this.question, required this.response, required this.onChanged, this.readOnly = false});

  final StudentQuestion question;
  final Json? response;
  final ValueChanged<Json> onChanged;
  final bool readOnly;

  bool get _many => question.matchMode == MatchMode.manyToMany;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.answers.match;
    final pairs = AnswerResponse(response ?? const {}).pairs;
    final listOne = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ListHead(l.listOne),
        for (var i = 0; i < question.left.length; i++)
          _Row(
            label: rowLetter(i),
            text: question.left[i],
            trailing: _Picker(
              question: question,
              row: i,
              chosen: [for (final p in pairs.where((p) => p.left == i)) p.right],
              many: _many,
              readOnly: readOnly,
              onPick: (right) => onChanged({'pairs': MatchPair.listToJson(pickMatch(pairs, i, right, many: _many))}),
            ),
          ),
      ],
    );
    final listTwo = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ListHead(l.listTwo),
        for (var k = 0; k < question.right.length; k++) _Row(label: roman(k), text: question.right[k].text),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_many && !readOnly)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(l.many, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
          ),
        LayoutBuilder(
          builder: (context, c) => c.maxWidth < 560
              ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [listOne, const SizedBox(height: 16), listTwo])
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: listOne),
                    const SizedBox(width: 24),
                    Expanded(child: listTwo),
                  ],
                ),
        ),
      ],
    );
  }
}

class _ListHead extends StatelessWidget {
  const _ListHead(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 8), child: TkOverline(text));
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.text, this.trailing});

  final String label;
  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tk.rule),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              label,
              style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
            ),
          ),
          Expanded(
            child: Text(text, style: TkType.sans(fontSize: 15, color: tk.ink)),
          ),
          if (trailing != null) ...[const SizedBox(width: 10), trailing!],
        ],
      ),
    );
  }
}

class _Picker extends StatelessWidget {
  const _Picker({required this.question, required this.row, required this.chosen, required this.many, required this.readOnly, required this.onPick});

  final StudentQuestion question;
  final int row;
  final List<int> chosen;
  final bool many;
  final bool readOnly;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.answers.match;
    final labels = [for (final r in chosen) rightLabel(question, r)]..sort();
    final shown = labels.isEmpty ? l.pick : labels.join(', ');
    final rowName = question.left[row];
    if (readOnly) {
      return Text(
        shown,
        style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
      );
    }
    return TkMenu(
      width: 240,
      items: [
        if (many) TkMenuItem.header(l.pickAll),
        for (var k = 0; k < question.right.length; k++)
          TkMenuItem(label: '${roman(k)}   ${question.right[k].text}', checked: chosen.contains(question.right[k].index), onTap: () => onPick(question.right[k].index)),
      ],
      builder: (context, open, isOpen) => TkPressable(
        onTap: open,
        semanticLabel: labels.isEmpty ? l.matchNone(row: rowName) : l.matchSome(row: rowName, picked: shown),
        focusRadius: 10,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          height: 36,
          constraints: const BoxConstraints(minWidth: 78),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: labels.isEmpty ? (s.hovered ? tk.paperSunk : tk.paperRaised) : tk.actionSoft,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isOpen || labels.isNotEmpty ? tk.actionInk : tk.ruleStrong, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                shown,
                style: labels.isEmpty ? TkType.sans(fontSize: 14, color: tk.inkMuted) : TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.actionInk),
              ),
              const SizedBox(width: 6),
              AnimatedRotation(
                turns: isOpen ? .5 : 0,
                duration: TkMotion.of(context, TkMotion.menuOpen),
                child: Icon(LucideIcons.chevronDown, size: 16, color: labels.isEmpty ? tk.inkMuted : tk.actionInk),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
