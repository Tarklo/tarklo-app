import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignment_draft.dart';
import 'parts.dart';

/// A question you can tick into the assignment: tick box, text, and a muted meta line
/// ("MCQ · Easy · 1 mark · Ohm's law"). [note] replaces the bank name (past assignments
/// put how many got it right there).
class PickRow extends StatelessWidget {
  const PickRow({super.key, required this.question, required this.selected, required this.onTap, this.note, this.index = 0});

  final PickedQuestion question;
  final bool selected;
  final VoidCallback onTap;
  final InlineSpan? note;

  /// Position in the list, for the staggered entrance.
  final int index;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    final muted = TkType.sans(fontSize: 12, color: tk.inkMuted);
    return Rise(
      delay: Duration(milliseconds: 25 * index.clamp(0, 12)),
      offset: 8,
      duration: const Duration(milliseconds: 280),
      child: Semantics(
        checked: selected,
        child: TkPressable(
          onTap: onTap,
          semanticLabel: q.text,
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
                TickBox(checked: selected),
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
                            TextSpan(text: q.type.label),
                            if (q.difficulty.label.isNotEmpty) TextSpan(text: ' · ${q.difficulty.label}'),
                            const TextSpan(text: ' · '),
                            TextSpan(text: tkMarksLabel(q.points)),
                            if (note != null) ...[const TextSpan(text: ' · '), note!] else if (q.bankName.isNotEmpty) TextSpan(text: ' · ${q.bankName}'),
                          ],
                        ),
                      ),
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
String countLine(int questions, int marks) => '${questionCount(questions)} · ${tkMarksLabel(marks)}';
