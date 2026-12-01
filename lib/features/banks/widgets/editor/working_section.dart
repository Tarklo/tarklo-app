import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../../ui/ui.dart';
import '../bits.dart';
import '../../state/bank_logic.dart';
import '../form_bits.dart';
import 'type_draft.dart';

/// "Student working": whether students upload their method (not needed, optional, required) and
/// how many of the question's marks are kept for it. The marks row opens below when it applies.
class WorkingSection extends StatelessWidget {
  const WorkingSection({super.key, required this.value, required this.points, required this.onChanged});

  final WorkingPolicy value;

  /// The question's marks; method marks can't go above them.
  final int points;
  final ValueChanged<WorkingPolicy> onChanged;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.editor.working;
    final on = value.asksForWorking;
    final method = value.methodMarks.clamp(0, points < 0 ? 0 : points);
    return Container(
      padding: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tk.rule)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.title,
            style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          const SizedBox(height: 4),
          Text(
            l.help,
            style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 19 / 13),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Segments<WorkingMode>(
              values: WorkingMode.values,
              selected: value.policy,
              label: (m) => switch (m) {
                WorkingMode.none => l.notNeeded,
                WorkingMode.optional => l.optionalLabel,
                WorkingMode.required => l.requiredLabel,
              },
              onChanged: (m) => onChanged(WorkingPolicy(policy: m, methodMarks: m == WorkingMode.none ? 0 : method)),
            ),
          ),
          AnimatedSize(
            duration: TkMotion.of(context, const Duration(milliseconds: 260)),
            curve: TkMotion.easeOut,
            alignment: Alignment.topCenter,
            child: !on
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Wrap(
                      spacing: 18,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(l.marksFor, style: TkType.sans(fontSize: 14, color: tk.ink)),
                            const SizedBox(width: 8),
                            IntStepper(
                              value: method,
                              min: 0,
                              max: points,
                              label: context.t.banks.tags.methodNoun,
                              onChanged: (v) => onChanged(value.copyWith(methodMarks: v)),
                            ),
                            const SizedBox(width: 8),
                            Text.rich(
                              TextSpan(
                                style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                                children: runSpans(valueRuns(l.ofPoints(points: mark1), ['$points']), TkType.mono(fontSize: 14, color: tk.ink)),
                              ),
                            ),
                          ],
                        ),
                        Text(l.files, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
