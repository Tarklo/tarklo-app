import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assign_text.dart';
import '../state/assignment_draft.dart';
import 'parts.dart';

/// A question you can tick into the assignment: tick box, text, and a muted meta line
/// ("MCQ · Easy · 1 mark · Ohm's law"; a group: "Group · 3 parts · 6 marks", with its parts
/// under it). [note] replaces the bank name (past assignments put how many got it right
/// there). A part of a group that is already picked ([heldBy]) is dimmed and can't be ticked.
class PickRow extends StatelessWidget {
  const PickRow({super.key, required this.question, required this.selected, required this.onTap, this.note, this.heldBy, this.index = 0});

  final PickedQuestion question;
  final bool selected;
  final VoidCallback onTap;
  final InlineSpan? note;
  final PickedQuestion? heldBy;

  /// Position in the list, for the staggered entrance.
  final int index;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    final muted = TkType.sans(fontSize: 12, color: tk.inkMuted);
    final held = heldBy != null && !selected;
    return Rise(
      delay: Duration(milliseconds: 25 * index.clamp(0, 12)),
      offset: 8,
      duration: const Duration(milliseconds: 280),
      child: Semantics(
        checked: selected,
        enabled: !held,
        child: TkPressable(
          onTap: held ? null : onTap,
          semanticLabel: q.isGroup ? '${q.text}, ${groupLine(q)}' : q.text,
          pressScale: .99,
          focusRadius: 14,
          builder: (context, s) => AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            curve: TkMotion.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: selected ? Color.alphaBlend(tk.cobaltSoft.withValues(alpha: .35), tk.paperRaised) : tk.paperRaised,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: selected ? tk.cobalt : (s.hovered ? tk.ruleStrong.withValues(alpha: .6) : tk.rule), width: 1.5),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Opacity(
                  opacity: held ? .4 : 1,
                  child: TickBox(checked: selected || held),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.text,
                        style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                      ),
                      const SizedBox(height: 4),
                      Text.rich(
                        TextSpan(
                          style: muted,
                          children: [
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: Icon(TkQuestionTypes.icon(q.type.wire), size: 13, color: tk.inkMuted),
                              ),
                            ),
                            if (q.isGroup) TextSpan(text: groupLine(q)) else TextSpan(text: typeLabel(q.type)),
                            if (q.difficulty != Difficulty.none) TextSpan(text: ' · ${difficultyLabel(q.difficulty)}'),
                            if (!q.isGroup) ...[const TextSpan(text: ' · '), TextSpan(text: marksText(q.points))],
                            if (note != null) ...[const TextSpan(text: ' · '), note!] else if (q.bankName.isNotEmpty) TextSpan(text: ' · ${q.bankName}'),
                            if (held) TextSpan(text: ' · ${context.t.assignments.pick.inGroup}'),
                          ],
                        ),
                      ),
                      if (q.isGroup) GroupPartLines(parts: q.parts),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A group's parts, one muted line each: "(a) Find the potential difference… · Numerical · 2 marks".
class GroupPartLines extends StatelessWidget {
  const GroupPartLines({super.key, required this.parts, this.maxLines = 1});

  final List<QuestionSummary> parts;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    if (parts.isEmpty) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: tk.rule, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, c) in parts.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '(${String.fromCharCode(97 + i % 26)}) ',
                      style: TkType.mono(fontSize: 12, color: tk.inkMuted),
                    ),
                    TextSpan(
                      text: plainText(c.text),
                      style: TkType.sans(fontSize: 12.5, color: tk.ink),
                    ),
                    TextSpan(
                      text: ' · ${typeLabel(c.type)} · ${marksText(c.points)}',
                      style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                    ),
                  ],
                ),
                maxLines: maxLines,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}

/// A short empty or no-match line inside a list area.
class ListNote extends StatelessWidget {
  const ListNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TkType.sans(fontSize: 14, color: context.tk.inkMuted),
      ),
    );
  }
}

/// "12 questions · 40 marks".
String countLine(int questions, int marks) => '${questionCount(questions)} · ${marksText(marks)}';
