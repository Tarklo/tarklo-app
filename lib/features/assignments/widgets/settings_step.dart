import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';

/// Step 3: title, instructions, due date and time, marks, and the four switches.
class SettingsStep extends StatefulWidget {
  const SettingsStep({super.key});

  @override
  State<SettingsStep> createState() => _SettingsStepState();
}

class _SettingsStepState extends State<SettingsStep> {
  late final TextEditingController _title;
  late final TextEditingController _instructions;
  final _titleFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    final d = context.read<NewAssignmentCubit>().state.draft;
    _title = TextEditingController(text: d.title);
    _instructions = TextEditingController(text: d.instructions);
  }

  @override
  void dispose() {
    _title.dispose();
    _instructions.dispose();
    _titleFocus.dispose();
    super.dispose();
  }

  Future<void> _pickDate(NewAssignmentCubit cubit) async {
    final now = cubit.now();
    final today = DateTime(now.year, now.month, now.day);
    final current = cubit.state.draft.dueDay;
    final picked = await showDatePicker(
      context: context,
      initialDate: current == null || current.isBefore(today) ? presetDay(DuePreset.tomorrow, now) : current,
      firstDate: today,
      lastDate: DateTime(today.year + 1, today.month, today.day),
      helpText: 'Due date',
      confirmText: 'Set due date',
    );
    if (picked != null) cubit.pickDueDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NewAssignmentCubit>();
    return BlocConsumer<NewAssignmentCubit, NewAssignmentState>(
      listenWhen: (a, b) => b.errors.title != null && (a.errors.title == null || a.errors.shake != b.errors.shake),
      listener: (context, s) => _titleFocus.requestFocus(),
      builder: (context, s) {
        final d = s.draft;
        final due = _DueField(state: s, onPickDate: () => _pickDate(cubit));
        final marks = _MarksField(total: d.totalMarks);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepHeading(title: 'When and how?', lead: 'Students see the title, instructions and due date.'),
            Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: LayoutBuilder(
                  builder: (context, c) {
                    final two = c.maxWidth >= 640;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TkTextField(
                          label: 'Title',
                          controller: _title,
                          focusNode: _titleFocus,
                          hint: 'Lens formula practice',
                          error: s.errors.title,
                          onChanged: cubit.setTitle,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 18),
                        TkTextField(
                          label: 'Instructions',
                          controller: _instructions,
                          hint: 'Show your working for numericals.',
                          minLines: 3,
                          maxLines: 8,
                          keyboardType: TextInputType.multiline,
                          onChanged: cubit.setInstructions,
                        ),
                        const SizedBox(height: 18),
                        if (two)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: due),
                              const SizedBox(width: 28),
                              Expanded(child: marks),
                            ],
                          )
                        else ...[
                          due,
                          const SizedBox(height: 18),
                          marks,
                        ],
                        const SizedBox(height: 18),
                        _FieldLabel('Options'),
                        _Options(draft: d),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: context.tk.ink),
    ),
  );
}

class _DueField extends StatelessWidget {
  const _DueField({required this.state, required this.onPickDate});

  final NewAssignmentState state;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<NewAssignmentCubit>();
    final d = state.draft;
    final bad = state.errors.due != null;
    final day = d.dueDay;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _FieldLabel('Due'),
        TkShake(
          trigger: bad ? state.errors.shake : null,
          child: TkPressable(
            onTap: onPickDate,
            semanticLabel: day == null ? 'Pick a due date' : 'Due ${tkDate(day)}, ${d.dueTime.label}. Change the date',
            pressScale: .99,
            focusRadius: 14,
            builder: (context, s) => AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              constraints: const BoxConstraints(minHeight: 46),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: s.hovered ? tk.paperSunk : tk.paperRaised,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: bad ? tk.danger : tk.ruleStrong, width: 1.5),
              ),
              child: Row(
                children: [
                  Icon(LucideIcons.calendar, size: 17, color: bad ? tk.danger : tk.inkMuted),
                  const SizedBox(width: 10),
                  Expanded(
                    child: day == null
                        ? Text('Pick a date', style: TkType.sans(fontSize: 15, color: tk.inkMuted))
                        : Text.rich(
                            TextSpan(
                              style: TkType.sans(fontSize: 15, color: tk.ink),
                              children: [
                                TextSpan(text: tkDate(day)),
                                TextSpan(text: ' · '),
                                TextSpan(
                                  text: d.dueTime.label,
                                  style: TkType.mono(fontSize: 14, color: tk.ink),
                                ),
                              ],
                            ),
                          ),
                  ),
                  Icon(LucideIcons.chevronDown, size: 16, color: tk.inkMuted),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final p in const [DuePreset.tomorrow, DuePreset.monday, DuePreset.week])
              TkChoiceChip(label: p.label, selected: day != null && d.duePreset == p, onTap: () => cubit.pickDuePreset(p)),
            TkChoiceChip(label: 'Pick a date', icon: LucideIcons.calendarDays, selected: day != null && d.duePreset == DuePreset.custom, onTap: onPickDate),
          ],
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [for (final t in DueTime.values) TkChoiceChip(label: t.label, icon: LucideIcons.clock, selected: d.dueTime == t, onTap: () => cubit.setDueTime(t))],
        ),
        InlineError(message: state.errors.due, top: 8),
      ],
    );
  }
}

class _MarksField extends StatelessWidget {
  const _MarksField({required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _FieldLabel('Marks'),
        Semantics(
          label: 'Marks',
          value: tkMarksLabel(total),
          readOnly: true,
          child: Container(
            constraints: const BoxConstraints(minHeight: 46),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: tk.paperSunk,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: tk.rule, width: 1.5),
            ),
            child: Row(
              children: [
                Icon(LucideIcons.hash, size: 17, color: tk.inkMuted),
                const SizedBox(width: 10),
                Text(
                  '$total',
                  style: TkType.mono(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                ),
                Text(total == 1 ? ' mark' : ' marks', style: TkType.sans(fontSize: 15, color: tk.ink)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text('Adds up from the questions you picked.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
      ],
    );
  }
}

class _Options extends StatelessWidget {
  const _Options({required this.draft});

  final AssignmentDraft draft;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<NewAssignmentCubit>();
    final d = draft;
    final evening = Theme.of(context).brightness == Brightness.dark;
    final rows = [
      _OptionRow(
        label: 'Accept late work',
        help: 'Marked late in Classes; students can still hand in.',
        value: d.allowLate,
        onChanged: (v) => cubit.setOptions(allowLate: v),
      ),
      _OptionRow(
        label: 'Shuffle questions and options for each student',
        help: 'Neighbours get different orders.',
        value: d.shuffle,
        onChanged: (v) => cubit.setOptions(shuffle: v),
      ),
      _OptionRow(
        label: 'Let Pilo give hints',
        help: 'Pilo nudges without giving answers. Hints used show up in Reports.',
        value: d.piloHints,
        onChanged: (v) => cubit.setOptions(piloHints: v),
        leading: Container(
          width: 28,
          height: 28,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(color: tk.marigoldSoft, shape: BoxShape.circle),
          child: SvgPicture.asset(TkMascots.pilo(PiloMood.hello, evening: evening), excludeFromSemantics: true),
        ),
      ),
      _OptionRow(
        label: 'Show answers after the due date',
        help: 'Students see the right answers once it closes.',
        value: d.showAnswers,
        onChanged: (v) => cubit.setOptions(showAnswers: v),
      ),
    ];
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[if (i > 0) Divider(height: 1, thickness: 1, color: tk.rule), rows[i]],
        ],
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({required this.label, required this.help, required this.value, required this.onChanged, this.leading});

  final String label;
  final String help;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      toggled: value,
      child: TkPressable(
        onTap: () => onChanged(!value),
        semanticLabel: label,
        pressScale: 1,
        focusRadius: 0,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          color: s.hovered ? tk.paperSunk : Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 14)],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: TkType.sans(fontSize: 14, color: tk.ink)),
                    const SizedBox(height: 1),
                    Text(help, style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              TkSwitch(value: value),
            ],
          ),
        ),
      ),
    );
  }
}
