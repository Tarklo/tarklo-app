// Pieces the teacher's Profile sections share: a text field that saves when you leave it, a
// select, a segmented choice and a switch (each with its own save note), a settings row, and the
// block for a part that is not connected yet.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/profile/state/profile_cubit.dart' show FieldSave;
import 'package:tarklo/features/student/profile/widgets/profile_parts.dart' show SaveNote, SelectField;
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/teacher_profile_cubit.dart';
import '../teacher_profile_fields.dart';

export 'package:tarklo/features/student/profile/widgets/profile_parts.dart' show SectionBox, SelectField;

/// A labelled text field that saves [field] when focus leaves it or Enter is pressed, if the
/// value changed and [validate] passes. A local problem shows under it and shakes the box.
class TeacherTextField extends StatefulWidget {
  const TeacherTextField({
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
    this.maxLines = 1,
    this.minLines,
    this.readOnly = false,
  });

  final TeacherField field;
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
  final int maxLines;
  final int? minLines;
  final bool readOnly;

  @override
  State<TeacherTextField> createState() => _TeacherTextFieldState();
}

class _TeacherTextFieldState extends State<TeacherTextField> {
  late final TextEditingController _c = TextEditingController(text: widget.value);
  final _focus = FocusNode();
  String? _problem;

  /// The value last sent, so pressing Enter (which also leaves the field) saves it once.
  String? _sent;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (!_focus.hasFocus) _commit();
    });
  }

  @override
  void didUpdateWidget(covariant TeacherTextField old) {
    super.didUpdateWidget(old);
    // A rollback, a server value or a tapped suggestion: follow it unless the teacher is typing.
    if (widget.value != old.value) {
      _sent = null;
      if (!_focus.hasFocus && _c.text != widget.value) _c.text = widget.value;
    }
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
    if (v == widget.value.trim() || v == _sent) {
      if (_problem != null) setState(() => _problem = null);
      return;
    }
    final problem = widget.validate?.call(v);
    setState(() => _problem = problem);
    if (problem != null) return;
    _sent = v;
    final cubit = context.read<TeacherProfileCubit>();
    cubit.save(widget.field, widget.apply(cubit.state.settings, v));
  }

  @override
  Widget build(BuildContext context) {
    final save = context.select<TeacherProfileCubit, FieldSave>((c) => c.state.saveOf(widget.field));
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
          keyboardType: widget.keyboardType,
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          enabled: !widget.readOnly,
          error: _problem,
          textInputAction: widget.maxLines > 1 ? TextInputAction.newline : TextInputAction.done,
          onChanged: (_) {
            if (_problem != null) setState(() => _problem = null);
            context.read<TeacherProfileCubit>().clearError(widget.field);
          },
          onSubmitted: (_) => _commit(),
        ),
        SaveNote(save: save),
      ],
    );
  }
}

/// A labelled [SelectField] that saves [field] with its own note.
class TeacherSelect extends StatelessWidget {
  const TeacherSelect({
    super.key,
    required this.field,
    required this.label,
    required this.value,
    required this.choices,
    required this.apply,
    this.display,
    this.mono = false,
    this.onPicked,
  });

  final TeacherField field;
  final String label;
  final String value;
  final List<String> choices;
  final UserSettings Function(UserSettings s, String v) apply;
  final String Function(String v)? display;
  final bool mono;

  /// Called with the new value as it is picked, before it saves.
  final ValueChanged<String>? onPicked;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final save = context.select<TeacherProfileCubit, FieldSave>((c) => c.state.saveOf(field));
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
            onPicked?.call(v);
            final cubit = context.read<TeacherProfileCubit>();
            cubit.save(field, apply(cubit.state.settings, v));
          },
        ),
        SaveNote(save: save),
      ],
    );
  }
}

/// A settings row: a title and a line of help on the left, the control on the right (under them
/// on a narrow screen), with the save note under it.
class SettingRow extends StatelessWidget {
  const SettingRow({super.key, required this.title, this.help, required this.control, this.save, this.first = false, this.icon});

  final String title;
  final String? help;
  final Widget control;
  final FieldSave? save;
  final bool first;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final text = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (icon != null) ...[
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 18, color: tk.inkMuted),
          ),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TkType.sans(fontSize: 14.5, color: tk.ink)),
              if (help != null) ...[
                const SizedBox(height: 2),
                Text(
                  help!,
                  style: TkType.sans(fontSize: 12.5, color: tk.inkMuted).copyWith(height: 17 / 12.5),
                ),
              ],
            ],
          ),
        ),
      ],
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        border: first ? null : Border(top: BorderSide(color: tk.rule)),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final narrow = c.maxWidth < 560;
          final row = narrow
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    text,
                    const SizedBox(height: 10),
                    Align(alignment: Alignment.centerLeft, child: control),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: text),
                    const SizedBox(width: 16),
                    control,
                  ],
                );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              row,
              if (save != null)
                Align(
                  alignment: Alignment.centerRight,
                  child: SaveNote(save: save!),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// A row whose control is a few choices in a sliding pill. Saves [field] with its note.
class TeacherSegmented<T> extends StatelessWidget {
  const TeacherSegmented({super.key, required this.field, required this.title, this.help, required this.value, required this.choices, required this.onPick, this.first = false});

  final TeacherField field;
  final String title;
  final String? help;
  final T value;

  /// The choices, with the words each shows.
  final List<(T, String)> choices;
  final void Function(TeacherProfileCubit cubit, T value) onPick;
  final bool first;

  @override
  Widget build(BuildContext context) {
    final save = context.select<TeacherProfileCubit, FieldSave>((c) => c.state.saveOf(field));
    return SettingRow(
      title: title,
      help: help,
      first: first,
      save: save,
      control: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: TkTabs<T>(
          dense: true,
          selected: value,
          onChanged: (v) {
            if (v != value) onPick(context.read<TeacherProfileCubit>(), v);
          },
          tabs: [for (final (v, label) in choices) TkTab<T>(value: v, label: label)],
        ),
      ),
    );
  }
}

/// A switch row that saves [field], with its save note under it. [locked] shows it on and
/// unchangeable.
class TeacherToggle extends StatelessWidget {
  const TeacherToggle({super.key, this.field, required this.title, this.help, required this.value, required this.apply, this.first = false, this.locked = false});

  /// Null for a row that never saves (the locked one).
  final TeacherField? field;
  final String title;
  final String? help;
  final bool value;
  final UserSettings Function(UserSettings s, bool v) apply;
  final bool first;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = field;
    final save = context.select<TeacherProfileCubit, FieldSave>((c) => f == null ? FieldSave.idle : c.state.saveOf(f));
    return Container(
      decoration: BoxDecoration(
        border: first ? null : Border(top: BorderSide(color: tk.rule)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          TkSwitchRow(
            label: title,
            help: help,
            value: value,
            onChanged: locked
                ? null
                : (v) {
                    final cubit = context.read<TeacherProfileCubit>();
                    if (f != null) cubit.save(f, apply(cubit.state.settings, v));
                  },
          ),
          SaveNote(save: save),
        ],
      ),
    );
  }
}

/// A part of the page the app cannot do yet: a calm note with what it will hold, never made-up
/// numbers (billing, schools).
class NotConnectedBlock extends StatelessWidget {
  const NotConnectedBlock({super.key, required this.icon, required this.title, required this.body, this.points = const []});

  final IconData icon;
  final String title;
  final String body;
  final List<String> points;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(18)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: tk.paperRaised, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 20, color: tk.inkMuted),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TkType.sans(fontSize: 15.5, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                    TkSoonPill(label: context.t.teacherProfile.page.soon),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 21 / 14),
                ),
                if (points.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  for (final p in points)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          Icon(LucideIcons.minus, size: 14, color: tk.inkMuted),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(p, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
                          ),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A greyed field that shows a value the teacher cannot change here (the email address).
class ReadOnlyField extends StatefulWidget {
  const ReadOnlyField({super.key, required this.label, required this.value, this.icon, this.help});

  final String label;
  final String value;
  final IconData? icon;
  final String? help;

  @override
  State<ReadOnlyField> createState() => _ReadOnlyFieldState();
}

class _ReadOnlyFieldState extends State<ReadOnlyField> {
  late final TextEditingController _c = TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(covariant ReadOnlyField old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) _c.text = widget.value;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TkTextField(label: widget.label, controller: _c, icon: widget.icon, help: widget.help, enabled: false);
}
