// Pieces the Profile sections share: the section box, the per-field save note, a text field
// that saves when you leave it, a dropdown select, and a switch row with its save note.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../profile_fields.dart';
import '../state/profile_cubit.dart';

class SectionBox extends StatelessWidget {
  const SectionBox({super.key, this.title, this.sub, required this.child});

  final String? title;
  final String? sub;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusLg),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Semantics(
              header: true,
              child: Text(
                title!,
                style: TkType.sans(fontSize: 18, fontWeight: FontWeight.w600, color: tk.ink),
              ),
            ),
            if (sub != null) ...[const SizedBox(height: 4), Text(sub!, style: TkType.sans(fontSize: 14, color: tk.inkMuted))],
            const SizedBox(height: 12),
          ],
          child,
        ],
      ),
    );
  }
}

/// "Saving…", a mint "Saved" tick, or the inline error, under the field it belongs to.
class SaveNote extends StatelessWidget {
  const SaveNote({super.key, required this.save});

  final FieldSave save;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final Widget child = switch (save.status) {
      SaveStatus.idle => const SizedBox(key: ValueKey('idle'), width: double.infinity),
      SaveStatus.saving => Padding(
        key: const ValueKey('saving'),
        padding: const EdgeInsets.only(top: 4, bottom: 2),
        child: Row(
          children: [
            SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 1.75, color: tk.inkMuted)),
            const SizedBox(width: 6),
            Text(context.t.student.profile.shared.saving, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          ],
        ),
      ),
      SaveStatus.saved => Padding(
        key: const ValueKey('saved'),
        padding: const EdgeInsets.only(top: 4, bottom: 2),
        child: Row(
          children: [
            Icon(LucideIcons.check, size: 15, color: tk.mintInk),
            const SizedBox(width: 6),
            Text(
              context.t.student.profile.shared.saved,
              style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: tk.mintInk),
            ),
          ],
        ),
      ),
      SaveStatus.failed => TkShake(
        key: const ValueKey('failed'),
        trigger: save.error,
        child: Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 2),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
              const SizedBox(width: 6),
              Expanded(
                child: Text(save.error ?? ProfileCubit.saveErrorText, style: TkType.sans(fontSize: 13, color: tk.danger)),
              ),
            ],
          ),
        ),
      ),
    };
    final switcher = AnimatedSwitcher(duration: TkMotion.of(context, const Duration(milliseconds: 200)), child: child);
    if (TkMotion.reduced(context)) return switcher;
    return AnimatedSize(duration: const Duration(milliseconds: 220), curve: TkMotion.easeOut, alignment: Alignment.topLeft, child: switcher);
  }
}

/// A labelled text field that saves [field] when focus leaves it or Enter is pressed, if the
/// value changed and [validate] passes. A local problem shows under it and shakes the box.
class SavingTextField extends StatefulWidget {
  const SavingTextField({
    super.key,
    required this.field,
    required this.label,
    required this.value,
    required this.apply,
    this.validate,
    this.help,
    this.hint,
    this.icon,
    this.keyboardType,
    this.mono = false,
  });

  final ProfileField field;
  final String label;

  /// The saved value (from settings).
  final String value;

  /// Puts the typed value into settings.
  final UserSettings Function(UserSettings s, String v) apply;
  final String? Function(String v)? validate;
  final String? help;
  final String? hint;
  final IconData? icon;
  final TextInputType? keyboardType;
  final bool mono;

  @override
  State<SavingTextField> createState() => _SavingTextFieldState();
}

class _SavingTextFieldState extends State<SavingTextField> {
  late final TextEditingController _c = TextEditingController(text: widget.value);
  final _focus = FocusNode();
  String? _problem;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (!_focus.hasFocus) _commit();
    });
  }

  @override
  void didUpdateWidget(covariant SavingTextField old) {
    super.didUpdateWidget(old);
    // A rollback or a server value: follow it unless the student is typing.
    if (widget.value != old.value && !_focus.hasFocus && _c.text != widget.value) _c.text = widget.value;
  }

  @override
  void dispose() {
    _c.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _commit() {
    if (!mounted) return;
    final v = _c.text.trim();
    if (v == widget.value.trim()) {
      if (_problem != null) setState(() => _problem = null);
      return;
    }
    final problem = widget.validate?.call(v);
    setState(() => _problem = problem);
    if (problem != null) return;
    final cubit = context.read<ProfileCubit>();
    cubit.save(widget.field, widget.apply(cubit.state.settings, v));
  }

  @override
  Widget build(BuildContext context) {
    final save = context.select<ProfileCubit, FieldSave>((c) => c.state.saveOf(widget.field));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TkTextField(
          label: widget.label,
          controller: _c,
          focusNode: _focus,
          hint: widget.hint,
          help: widget.help,
          icon: widget.icon,
          mono: widget.mono,
          keyboardType: widget.keyboardType,
          error: _problem,
          textInputAction: TextInputAction.done,
          onChanged: (_) {
            if (_problem != null) setState(() => _problem = null);
            context.read<ProfileCubit>().clearError(widget.field);
          },
          onSubmitted: (_) => _commit(),
        ),
        SaveNote(save: save),
      ],
    );
  }
}

/// A select that opens a [TkMenu] of [choices]. The chevron turns while open.
class SelectField extends StatelessWidget {
  const SelectField({super.key, required this.label, required this.value, required this.choices, required this.onChanged, this.mono = false, this.width = 240, this.display});

  final String label;
  final String value;
  final List<String> choices;
  final ValueChanged<String> onChanged;
  final bool mono;
  final double width;
  final String Function(String v)? display;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    String show(String v) => display?.call(v) ?? v;
    return TkMenu(
      alignRight: false,
      width: width,
      items: [for (final c in choices) TkMenuItem(label: show(c), checked: c == value, onTap: () => onChanged(c))],
      builder: (context, open, isOpen) => TkPressable(
        onTap: open,
        semanticLabel: context.t.student.profile.shared.selectLabel(label: label, value: value.isEmpty ? context.t.student.profile.shared.notSet : show(value)),
        focusRadius: 14,
        pressScale: .99,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: s.hovered ? tk.paperSunk : tk.paperRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: isOpen ? tk.actionInk : tk.ruleStrong, width: 1.5),
            boxShadow: isOpen ? [BoxShadow(color: tk.actionSoft, spreadRadius: 3)] : null,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value.isEmpty ? context.t.student.profile.shared.choose : show(value),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: (mono ? TkType.mono(fontSize: 15, color: tk.ink) : TkType.sans(fontSize: 15, color: tk.ink)).copyWith(color: value.isEmpty ? tk.inkMuted : tk.ink),
                ),
              ),
              AnimatedRotation(
                turns: isOpen ? .5 : 0,
                duration: TkMotion.of(context, TkMotion.menuOpen),
                curve: TkMotion.spring,
                child: Icon(LucideIcons.chevronDown, size: 18, color: tk.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A labelled [SelectField] that saves [field] with its own note.
class SavingSelect extends StatelessWidget {
  const SavingSelect({super.key, required this.field, required this.label, required this.value, required this.choices, required this.apply, this.mono = false, this.display});

  final ProfileField field;
  final String label;
  final String value;
  final List<String> choices;
  final UserSettings Function(UserSettings s, String v) apply;
  final bool mono;

  /// How a stored choice reads (when it is not shown as it is stored).
  final String Function(String v)? display;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final save = context.select<ProfileCubit, FieldSave>((c) => c.state.saveOf(field));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
        ),
        const SizedBox(height: 6),
        SelectField(
          label: label,
          value: value,
          choices: choices,
          mono: mono,
          display: display,
          onChanged: (v) {
            if (v == value) return;
            final cubit = context.read<ProfileCubit>();
            cubit.save(field, apply(cubit.state.settings, v));
          },
        ),
        SaveNote(save: save),
      ],
    );
  }
}

/// A switch row that saves [field], with its save note under it.
class SavingSwitch extends StatelessWidget {
  const SavingSwitch({super.key, required this.field, required this.label, required this.value, required this.apply, this.help});

  final ProfileField field;
  final String label;
  final String? help;
  final bool value;
  final UserSettings Function(UserSettings s, bool v) apply;

  @override
  Widget build(BuildContext context) {
    final save = context.select<ProfileCubit, FieldSave>((c) => c.state.saveOf(field));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TkSwitchRow(
          label: label,
          help: help,
          value: value,
          onChanged: (v) {
            final cubit = context.read<ProfileCubit>();
            cubit.save(field, apply(cubit.state.settings, v));
          },
        ),
        SaveNote(save: save),
      ],
    );
  }
}

/// A hairline between rows.
class RowRule extends StatelessWidget {
  const RowRule({super.key});

  @override
  Widget build(BuildContext context) => Divider(height: 1, thickness: 1, color: context.tk.rule);
}
