// The contract between the editor drawer and each type's form, and small form pieces they share.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../../ui/ui.dart';

/// What a type's form gets from the drawer when it builds.
class FormScope {
  const FormScope({required this.errors, required this.shake, required this.clear, required this.changed, required this.points, required this.editing});

  /// Field key → message, after a failed Save.
  final Map<String, String> errors;

  /// Bumps on every failed Save, for the shake.
  final int shake;

  /// Drops one field's error as the person fixes it.
  final void Function(String key) clear;

  /// Rebuild after the form changed its own state.
  final VoidCallback changed;

  /// The question's marks as set in the drawer.
  final int points;
  final bool editing;

  String? error(String key) => errors[key];
}

/// The fields every type shares, set in the drawer.
class CommonFields {
  const CommonFields({required this.points, required this.difficulty, required this.tags, required this.working, this.groupId});

  final int points;
  final Difficulty difficulty;
  final List<String> tags;
  final WorkingPolicy working;

  /// The group a new part goes into; null for a question on its own (and on update).
  final int? groupId;
}

/// One type's part of the editor: its own fields, how it checks them and the body it saves.
abstract class TypeDraft {
  /// Fills the form from the saved question.
  void fill(BankQuestion q);

  /// The type's fields, top of the drawer.
  List<Widget> fields(BuildContext context, FormScope scope);

  /// What's missing, by field key; empty when it can be saved.
  Map<String, String> validate();

  /// The create / update body.
  QuestionInput input(CommonFields c);

  void dispose();
}

/// A form label (14px medium) with an optional muted line under it.
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.label, {super.key, this.help, this.trailing});

  final String label;
  final String? help;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
                ),
              ),
              ?trailing,
            ],
          ),
          if (help != null) ...[const SizedBox(height: 2), Text(help!, style: TkType.sans(fontSize: 12, color: tk.inkMuted))],
        ],
      ),
    );
  }
}

/// A muted 12px help line.
class HelpLine extends StatelessWidget {
  const HelpLine(this.text, {super.key, this.top = 6});

  final String text;
  final double top;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: top),
    child: Text(
      text,
      style: TkType.sans(fontSize: 12, color: context.tk.inkMuted).copyWith(height: 18 / 12),
    ),
  );
}

/// A danger line under a group of fields, which opens with a height animation.
class FieldError extends StatelessWidget {
  const FieldError(this.error, {super.key});

  final String? error;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final e = error;
    return AnimatedSize(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      curve: TkMotion.easeOut,
      alignment: Alignment.topLeft,
      child: e == null
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(e, style: TkType.sans(fontSize: 13, color: tk.danger)),
                  ),
                ],
              ),
            ),
    );
  }
}

/// A dense sliding segment control (the kit's TkTabs in segment form).
class Segments<T> extends StatelessWidget {
  const Segments({super.key, required this.values, required this.selected, required this.label, required this.onChanged});

  final List<T> values;
  final T selected;
  final String Function(T value) label;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: TkTabs<T>(
      dense: true,
      selected: selected,
      onChanged: onChanged,
      tabs: [for (final v in values) TkTab(value: v, label: label(v))],
    ),
  );
}

/// The "Students see" box under a form: a sunk panel with an overline.
class PreviewBox extends StatelessWidget {
  const PreviewBox({super.key, required this.child, this.label});

  final Widget child;

  /// The heading; "Students see" when null.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label ?? context.t.banks.editor.fields.studentsSee, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          const SizedBox(height: 4),
          child,
        ],
      ),
    );
  }
}

int _rowIds = 0;

/// A text row in a list editor (List I / List II items, ordering items): a controller and a
/// stable id for its key and entrance.
class TextRow {
  TextRow([String text = '']) : controller = TextEditingController(text: text), id = _rowIds++;

  final TextEditingController controller;
  final int id;

  String get text => controller.text.trim();
}
