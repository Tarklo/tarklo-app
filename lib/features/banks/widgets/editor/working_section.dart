import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../../ui/ui.dart';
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
            'Student working',
            style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          const SizedBox(height: 4),
          Text(
            'Ask students to upload a photo or PDF of their method. The auto-marked answer is unaffected.',
            style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 19 / 13),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Segments<WorkingMode>(
              values: WorkingMode.values,
              selected: value.policy,
              label: (m) => switch (m) {
                WorkingMode.none => 'Not needed',
                WorkingMode.optional => 'Optional',
                WorkingMode.required => 'Required',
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
                            Text('Marks for working', style: TkType.sans(fontSize: 14, color: tk.ink)),
                            const SizedBox(width: 8),
                            IntStepper(
                              value: method,
                              min: 0,
                              max: points,
                              label: 'method marks',
                              onChanged: (v) => onChanged(value.copyWith(methodMarks: v)),
                            ),
                            const SizedBox(width: 8),
                            Text.rich(
                              TextSpan(
                                style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                                children: [
                                  const TextSpan(text: 'of '),
                                  TextSpan(
                                    text: '$points',
                                    style: TkType.mono(fontSize: 14, color: tk.ink),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Text('Images or PDF · up to 3 files · you mark the working', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
