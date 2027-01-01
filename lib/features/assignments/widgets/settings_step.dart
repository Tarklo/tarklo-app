import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assign_text.dart';
import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';

/// Step 3: title, instructions, kind, due date and time, marks, and the four switches (late
/// work with an optional last day).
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
      helpText: context.t.assignments.due.picker.help,
      confirmText: context.t.assignments.due.picker.confirm,
    );
    if (picked != null) cubit.pickDueDate(picked);
  }

  Future<void> _pickLate(NewAssignmentCubit cubit) async {
    final now = cubit.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = cubit.state.draft;
    final first = d.dueDay != null && d.dueDay!.isAfter(today) ? d.dueDay! : today;
    final current = d.lateUntilDay;
    final picked = await showDatePicker(
      context: context,
      initialDate: current == null || current.isBefore(first) ? DateTime(first.year, first.month, first.day + 7) : current,
      firstDate: first,
      lastDate: DateTime(first.year + 1, first.month, first.day),
      helpText: context.t.assignments.due.latePicker.help,
      confirmText: context.t.assignments.due.latePicker.confirm,
    );
    if (picked != null) cubit.setLateUntil(picked);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NewAssignmentCubit>();
    final l = context.t.assignments.settings;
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
            StepHeading(title: l.title, lead: l.lead),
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
                          label: l.titleLabel,
                          controller: _title,
                          focusNode: _titleFocus,
                          hint: l.titleHint,
                          error: s.errors.title,
                          onChanged: cubit.setTitle,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 18),
                        TkTextField(
                          label: l.instructionsLabel,
                          controller: _instructions,
                          hint: l.instructionsHint,
                          minLines: 3,
                          maxLines: 8,
                          keyboardType: TextInputType.multiline,
                          onChanged: cubit.setInstructions,
                        ),
                        const SizedBox(height: 18),
                        _FieldLabel(l.kind),
                        _KindChips(kind: d.kind),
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
                        _FieldLabel(l.options),
                        _Options(draft: d, lateError: s.errors.late, shake: s.errors.shake, onPickLate: () => _pickLate(cubit)),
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
    final l = context.t.assignments.due;
    final d = state.draft;
    final bad = state.errors.due != null;
    final day = d.dueDay;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FieldLabel(l.label),
        TkShake(
          trigger: bad ? state.errors.shake : null,
          child: TkPressable(
            onTap: onPickDate,
            semanticLabel: day == null ? l.pickDateSemantic : l.semantic(date: tkDate(day), time: d.dueTime.label),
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
                        ? Text(l.pickDate, style: TkType.sans(fontSize: 15, color: tk.inkMuted))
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
            TkChoiceChip(label: l.presets.custom, icon: LucideIcons.calendarDays, selected: day != null && d.duePreset == DuePreset.custom, onTap: onPickDate),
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
    final l = context.t.assignments.settings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FieldLabel(l.marks),
        Semantics(
          label: l.marks,
          value: marksText(total),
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
                Text(
                  ' ${context.t.assignments.counts.markUnit(n: total)}',
                  style: TkType.sans(fontSize: 15, color: tk.ink),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(l.marksHelp, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
      ],
    );
  }
}

class _Options extends StatelessWidget {
  const _Options({required this.draft, required this.lateError, required this.shake, required this.onPickLate});

  final AssignmentDraft draft;
  final String? lateError;
  final int shake;
  final VoidCallback onPickLate;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<NewAssignmentCubit>();
    final l = context.t.assignments.options;
    final d = draft;
    final evening = Theme.of(context).brightness == Brightness.dark;
    final rows = [
      _OptionRow(
        label: l.lateTitle,
        help: l.lateHelp,
        value: d.allowLate,
        onChanged: (v) => cubit.setOptions(allowLate: v),
        below: _LateUntil(draft: d, error: lateError, shake: shake, onPick: onPickLate),
      ),
      _OptionRow(
        label: l.shuffleTitle,
        help: l.shuffleHelp,
        value: d.shuffle,
        onChanged: (v) => cubit.setOptions(shuffle: v),
      ),
      _OptionRow(
        label: l.doodleTitle,
        help: l.doodleHelp,
        value: d.doodleHints,
        onChanged: (v) => cubit.setOptions(doodleHints: v),
        leading: Container(
          width: 28,
          height: 28,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(color: tk.marigoldSoft, shape: BoxShape.circle),
          child: SvgPicture.asset(TkMascots.doodle(DoodleMood.hello, evening: evening), excludeFromSemantics: true),
        ),
      ),
      _OptionRow(
        label: l.answersTitle,
        help: l.answersHelp,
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
  const _OptionRow({required this.label, required this.help, required this.value, required this.onChanged, this.leading, this.below});

  final String label;
  final String help;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget? leading;

  /// More for this option, shown under the row while it is on.
  final Widget? below;

  @override
  Widget build(BuildContext context) {
    final row = _row(context);
    if (below == null) return row;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row,
        AnimatedSize(
          duration: sizeDuration(context, TkMotion.field),
          curve: TkMotion.easeOut,
          alignment: Alignment.topLeft,
          child: AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            child: value ? KeyedSubtree(key: const ValueKey('on'), child: below!) : const SizedBox(key: ValueKey('off'), width: double.infinity),
          ),
        ),
      ],
    );
  }

  Widget _row(BuildContext context) {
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
          color: s.hovered ? tk.paperSunk : tk.paperSunk.clear,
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

/// Practice, Worksheet, Test, Quiz, Practice set.
class _KindChips extends StatelessWidget {
  const _KindChips({required this.kind});

  final AssignmentKind kind;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NewAssignmentCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final k in AssignmentKind.values)
              Semantics(
                selected: k == kind,
                child: TkChoiceChip(label: kindLabel(k), icon: kindIcon(k), selected: k == kind, onTap: () => cubit.setKind(k)),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(kindHelp(kind), style: TkType.sans(fontSize: 12, color: context.tk.inkMuted)),
      ],
    );
  }
}

/// "Accept late work until": any time, or a last day from the picker.
class _LateUntil extends StatelessWidget {
  const _LateUntil({required this.draft, required this.error, required this.shake, required this.onPick});

  final AssignmentDraft draft;
  final String? error;
  final int shake;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<NewAssignmentCubit>();
    final l = context.t.assignments;
    final day = draft.lateUntilDay;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: TkShake(
        trigger: error == null ? null : shake,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.options.lateUntil, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                TkChoiceChip(label: l.options.anyTime, selected: day == null, onTap: () => cubit.setLateUntil(null)),
                TkChoiceChip(label: day == null ? l.due.pickDate : tkDate(day), icon: LucideIcons.calendarDays, selected: day != null, onTap: onPick),
              ],
            ),
            InlineError(message: error, top: 8),
          ],
        ),
      ),
    );
  }
}
