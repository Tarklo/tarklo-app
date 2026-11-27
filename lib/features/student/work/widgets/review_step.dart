import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/work_state.dart';
import 'work_header.dart';

/// Review before handing in: every question's status with Go to, a note for blanks, and the
/// confirm step inline ("You answered 7 of 8… you can't change your answers").
class ReviewStepView extends StatefulWidget {
  const ReviewStepView({super.key, required this.state, required this.onGo, required this.onSubmit});

  final WorkState state;
  final ValueChanged<int> onGo;
  final VoidCallback onSubmit;

  @override
  State<ReviewStepView> createState() => _ReviewStepViewState();
}

class _ReviewStepViewState extends State<ReviewStepView> {
  bool _confirming = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = widget.state;
    final items = s.items;
    final blanks = [
      for (final i in items)
        if (!i.answered(s.responses)) i,
    ];
    final kind = s.detail!.kind.label.toLowerCase();
    final submitLabel = 'Submit $kind';
    final narrow = MediaQuery.sizeOf(context).width < 600;

    final table = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
          child: Row(
            children: const [
              SizedBox(width: 90, child: TkOverline('Question')),
              Expanded(child: TkOverline('Type')),
              SizedBox(width: 70, child: TkOverline('Marks')),
              SizedBox(width: 200, child: TkOverline('Status')),
              SizedBox(width: 110),
            ],
          ),
        ),
        for (var i = 0; i < items.length; i++)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: tk.rule)),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 90,
                  child: Text('Q${items[i].number}', style: TkType.mono(fontSize: 14, color: tk.ink)),
                ),
                Expanded(
                  child: Text(items[i].typeLabel, style: TkType.sans(fontSize: 15, color: tk.ink)),
                ),
                SizedBox(
                  width: 70,
                  child: Text(tkMarks(items[i].points), style: TkType.mono(fontSize: 14, color: tk.ink)),
                ),
                SizedBox(
                  width: 200,
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      items[i].answered(s.responses) ? const TkPill(label: 'Answered', icon: LucideIcons.check, tone: TkTone.cobalt) : const TkPill(label: 'Not answered'),
                      if (items[i].flagged(s.flags)) const TkPill(label: 'Flagged', icon: LucideIcons.flag),
                    ],
                  ),
                ),
                SizedBox(
                  width: 110,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TkLink(label: 'Go to Q${items[i].number}', fontSize: 13, onPressed: () => widget.onGo(i)),
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    return Container(
      padding: EdgeInsets.symmetric(horizontal: narrow ? 18 : 26, vertical: narrow ? 18 : 24),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Review before you submit', style: TkType.display(fontSize: 26, color: tk.ink).copyWith(height: 1.2)),
          const SizedBox(height: 4),
          Text("Check anything flagged or blank. After you submit, you can't change your answers.", style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
          const SizedBox(height: 16),
          if (blanks.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: tk.cobaltSoft, borderRadius: BorderRadius.circular(14)),
              child: Row(
                children: [
                  Icon(LucideIcons.triangleAlert, size: 18, color: tk.ink),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${blanks.length} not answered: ${blanks.map((i) => 'Q${i.number}').join(', ')}. You can still submit.',
                      style: TkType.sans(fontSize: 14, color: tk.ink),
                    ),
                  ),
                ],
              ),
            ),
          LayoutBuilder(
            builder: (context, c) => c.maxWidth >= 680
                ? table
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(width: 680, child: table),
                  ),
          ),
          const SizedBox(height: 20),
          RevealSize(
            child: AnimatedSwitcher(
              duration: TkMotion.of(context, const Duration(milliseconds: 240)),
              transitionBuilder: (child, a) => FadeTransition(
                opacity: a,
                child: SlideTransition(
                  position: Tween(begin: const Offset(.03, 0), end: Offset.zero).animate(a),
                  child: child,
                ),
              ),
              child: _confirming ? _confirm(context, submitLabel) : _footer(context, submitLabel),
            ),
          ),
        ],
      ),
    );
  }

  Widget _footer(BuildContext context, String submitLabel) {
    final items = widget.state.items;
    return Wrap(
      key: const ValueKey('footer'),
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.spaceBetween,
      children: [
        TkButton(label: 'Back to questions', icon: LucideIcons.arrowLeft, variant: TkButtonVariant.outline, onPressed: () => widget.onGo(items.length - 1)),
        TkButton(label: submitLabel, icon: LucideIcons.send, onPressed: () => setState(() => _confirming = true)),
      ],
    );
  }

  Widget _confirm(BuildContext context, String submitLabel) {
    final tk = context.tk;
    final s = widget.state;
    final flagged = s.flaggedCount;
    final title = s.detail!.title;
    return Container(
      key: const ValueKey('confirm'),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: tk.paper,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tk.ruleStrong, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Submit $title?', style: TkType.display(fontSize: 22, color: tk.ink).copyWith(height: 1.2)),
          const SizedBox(height: 6),
          Text(
            "You answered ${s.answeredCount} of ${s.items.length} questions${flagged > 0 ? ' and flagged $flagged' : ''}. Once you submit, you can't change your answers.",
            style: TkType.sans(fontSize: 15, color: tk.inkMuted),
          ),
          if (s.submitError != null) ...[
            const SizedBox(height: 10),
            TkShake(
              trigger: s.submitError,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(s.submitError!, style: TkType.sans(fontSize: 14, color: tk.danger)),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            runSpacing: 8,
            children: [
              TkButton(label: 'Keep checking', variant: TkButtonVariant.outline, onPressed: s.submitting ? null : () => setState(() => _confirming = false)),
              TkButton(label: 'Submit', icon: LucideIcons.send, busy: s.submitting, busyLabel: 'Submitting…', onPressed: widget.onSubmit),
            ],
          ),
        ],
      ),
    );
  }
}
