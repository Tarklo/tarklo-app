import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assign_text.dart';
import '../state/assignment_draft.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';

/// The sticky footer: Back, the running summary, Save as draft, and Continue (or Assign on Review).
class AssignFooter extends StatelessWidget {
  const AssignFooter({super.key, required this.step, required this.state, required this.onBack, required this.onDraft, required this.onNext});

  final AssignStep step;
  final NewAssignmentState state;
  final VoidCallback onBack;
  final VoidCallback onDraft;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.assignments.footer;
    final review = step == AssignStep.review;
    final s = state;
    final primary = TkButton(
      label: review ? assignLabel(s.pickedClassNames) : l.next,
      icon: review ? LucideIcons.send : null,
      trailingIcon: review ? null : LucideIcons.arrowRight,
      busy: review && s.assignStatus == SubmitStatus.busy,
      busyLabel: l.assigning,
      success: review && s.assignStatus == SubmitStatus.success,
      successLabel: l.assigned,
      onPressed: s.booting || s.draftStatus != SubmitStatus.idle ? null : onNext,
    );
    final draft = TkButton(
      label: l.saveDraft,
      variant: TkButtonVariant.outline,
      busy: s.draftStatus == SubmitStatus.busy,
      busyLabel: l.saving,
      success: s.draftStatus == SubmitStatus.success,
      successLabel: l.saved,
      onPressed: s.booting || s.assignStatus != SubmitStatus.idle ? null : onDraft,
    );
    final canGoBack = step != AssignStep.classes;

    return TkPageFrame(
      bottom: 16,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InlineError(message: s.submitError, top: 8),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 860;
              final narrow = c.maxWidth < 620;
              final back = wide || !narrow
                  ? TkButton(label: l.back, icon: LucideIcons.arrowLeft, variant: TkButtonVariant.outline, onPressed: canGoBack ? onBack : null)
                  : TkIconButton(icon: LucideIcons.arrowLeft, label: l.back, onPressed: canGoBack ? onBack : null);
              final backSlot = Visibility(visible: canGoBack, maintainSize: true, maintainAnimation: true, maintainState: true, child: back);
              return Container(
                padding: EdgeInsets.symmetric(horizontal: wide ? 18 : 14, vertical: wide ? 14 : 12),
                decoration: BoxDecoration(
                  color: tk.paperRaised,
                  borderRadius: BorderRadius.circular(wide ? TkSize.radiusPill : 24),
                  border: Border.all(color: tk.rule),
                  boxShadow: TkShadow.raise(context),
                ),
                child: wide
                    ? Row(
                        children: [
                          backSlot,
                          const SizedBox(width: 12),
                          Expanded(
                            child: _Summary(step: step, state: s),
                          ),
                          const SizedBox(width: 12),
                          draft,
                          const SizedBox(width: 12),
                          primary,
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _Summary(step: step, state: s),
                          const SizedBox(height: 10),
                          if (narrow) ...[
                            Row(
                              children: [
                                backSlot,
                                const Spacer(),
                                Flexible(child: draft),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TkButton(
                              label: primary.label,
                              icon: primary.icon,
                              trailingIcon: primary.trailingIcon,
                              busy: primary.busy,
                              busyLabel: primary.busyLabel,
                              success: primary.success,
                              successLabel: primary.successLabel,
                              onPressed: primary.onPressed,
                              expand: true,
                            ),
                          ] else
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                backSlot,
                                Flexible(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(child: draft),
                                      const SizedBox(width: 10),
                                      Flexible(child: primary),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// "10 B, 10 A · 12 questions · 40 marks · due Fri, 27 Nov".
class _Summary extends StatelessWidget {
  const _Summary({required this.step, required this.state});

  final AssignStep step;
  final NewAssignmentState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.assignments.footer;
    final d = state.draft;
    final names = state.pickedClassNames;
    final muted = TkType.sans(fontSize: 14, color: tk.inkMuted);
    final mono = TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink);
    final n = d.questionCount;
    final due = d.dueAt;
    return Text.rich(
      TextSpan(
        style: muted,
        children: [
          TextSpan(
            text: names.isEmpty ? l.noClass : names.join(', '),
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          const TextSpan(text: ' · '),
          ...countSpans(questionsLine(n), '$n', mono),
          const TextSpan(text: ' · '),
          ...countSpans(marksLine(d.totalMarks), '${d.totalMarks}', mono),
          if (step.index >= AssignStep.settings.index && due != null) TextSpan(text: ' · ${l.due(date: tkDate(due))}'),
        ],
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
