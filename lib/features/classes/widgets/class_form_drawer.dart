import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_cubit.dart';
import 'common.dart';
import 'invite_drawer.dart';

/// New class (name, subject, tags → then the join code as the next step) or Edit class.
/// [onSaved] runs as soon as the class is made or saved, while the drawer may still be open.
Future<void> showClassFormDrawer(BuildContext context, {ClassesCubit? cubit, ClassSummary? editing, required ValueChanged<ClassSummary> onSaved}) {
  final classes = cubit ?? context.read<ClassesCubit>();
  return showTkDrawer<void>(
    context,
    builder: (_) => BlocProvider.value(
      value: classes,
      child: ClassFormDrawer(editing: editing, onSaved: onSaved),
    ),
  );
}

class ClassFormDrawer extends StatefulWidget {
  const ClassFormDrawer({super.key, this.editing, required this.onSaved});

  final ClassSummary? editing;
  final ValueChanged<ClassSummary> onSaved;

  @override
  State<ClassFormDrawer> createState() => _ClassFormDrawerState();
}

class _ClassFormDrawerState extends State<ClassFormDrawer> {
  late final _name = TextEditingController(text: widget.editing?.name ?? '');
  late final _subject = TextEditingController(text: widget.editing?.subject ?? '');
  final _tag = TextEditingController();
  final _tagFocus = FocusNode();
  late final List<String> _tags = [...?widget.editing?.tags];
  String? _nameError;
  String? _formError;
  bool _busy = false;
  ClassSummary? _created;

  bool get _editing => widget.editing != null;

  @override
  void dispose() {
    _name.dispose();
    _subject.dispose();
    _tag.dispose();
    _tagFocus.dispose();
    super.dispose();
  }

  void _addTag(String raw) {
    final parts = raw.split(',').map((t) => t.trim()).where((t) => t.isNotEmpty);
    setState(() {
      for (final t in parts) {
        if (!_tags.any((x) => x.toLowerCase() == t.toLowerCase())) _tags.add(t);
      }
      _tag.clear();
    });
    _tagFocus.requestFocus();
  }

  Future<void> _submit() async {
    if (_tag.text.trim().isNotEmpty) _addTag(_tag.text);
    final name = _name.text.trim();
    final error = name.isEmpty
        ? 'Give the class a name, like 10 B.'
        : name.length > 120
        ? 'Keep the name under 120 characters.'
        : null;
    setState(() {
      _nameError = error;
      _formError = null;
    });
    if (error != null) return;
    setState(() => _busy = true);
    final cubit = context.read<ClassesCubit>();
    try {
      if (_editing) {
        final saved = await cubit.updateClass(widget.editing!.id, ClassPatch(name: name, subject: _subject.text.trim(), tags: _tags));
        widget.onSaved(saved);
        if (!mounted) return;
        TkToast.show(context, 'Saved changes to ${saved.name}');
        Navigator.of(context).maybePop();
      } else {
        final created = await cubit.createClass(name: name, subject: _subject.text.trim().isEmpty ? null : _subject.text.trim(), tags: _tags.isEmpty ? null : _tags);
        widget.onSaved(created);
        if (mounted) setState(() => _created = created);
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _formError = e.message);
    } catch (_) {
      final message = _editing ? "Couldn't save the class. Check your connection and try again." : "Couldn't make the class. Check your connection and try again.";
      if (mounted) setState(() => _formError = message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final live = context.select<ClassesCubit, ClassSummary?>((c) => c.state.byId(_created?.id));
    final created = _created == null ? null : (live ?? _created);
    final step = created == null ? 0 : 1;
    return TkDrawerScaffold(
      title: created != null
          ? 'Invite students'
          : _editing
          ? 'Edit class'
          : 'New class',
      subtitle: created != null
          ? '${created.name} is ready. Students join with this code.'
          : _editing
          ? 'Change the name, subject or tags.'
          : 'Name it the way you say it in the staff room.',
      body: _StepSwitcher(
        step: step,
        child: created != null
            ? KeyedSubtree(
                key: const ValueKey('code'),
                child: JoinCodePanel(klass: created, showNewCode: false),
              )
            : KeyedSubtree(key: const ValueKey('form'), child: _form(context)),
      ),
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: created != null
            ? [TkButton(label: 'Done', onPressed: () => Navigator.of(context).maybePop())]
            : [
                TkButton(label: 'Cancel', variant: TkButtonVariant.ghost, onPressed: _busy ? null : () => Navigator.of(context).maybePop()),
                const SizedBox(width: 8),
                TkButton(
                  label: _editing ? 'Save changes' : 'Make class',
                  icon: _editing ? null : LucideIcons.plus,
                  busy: _busy,
                  busyLabel: _editing ? 'Saving…' : 'Making…',
                  onPressed: _submit,
                ),
              ],
      ),
    );
  }

  Widget _form(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkTextField(
          label: 'Name',
          controller: _name,
          hint: '10 B',
          error: _nameError,
          autofocus: true,
          textInputAction: TextInputAction.next,
          onChanged: (_) {
            if (_nameError != null) setState(() => _nameError = null);
          },
        ),
        const SizedBox(height: 14),
        TkTextField(label: 'Subject', controller: _subject, hint: 'Physics', textInputAction: TextInputAction.next),
        const SizedBox(height: 14),
        TkTextField(
          label: 'Tags',
          controller: _tag,
          focusNode: _tagFocus,
          hint: 'Add a tag and press Enter',
          help: 'Tags help you tell classes apart: board exam, section B.',
          onSubmitted: _addTag,
          onChanged: (v) {
            if (v.endsWith(',')) _addTag(v);
          },
        ),
        SmoothSize(
          duration: TkMotion.of(context, TkMotion.field),
          curve: TkMotion.easeOut,
          alignment: Alignment.topLeft,
          child: _tags.isEmpty
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [for (final t in _tags) TkRemovableChip(key: ValueKey(t), label: t, onRemove: () => setState(() => _tags.remove(t)))],
                  ),
                ),
        ),
        SmoothSize(
          duration: TkMotion.of(context, TkMotion.field),
          curve: TkMotion.easeOut,
          alignment: Alignment.topLeft,
          child: _formError == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(LucideIcons.circleAlert, size: 15, color: context.tk.danger),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(_formError!, style: TkType.sans(fontSize: 13, color: context.tk.danger)),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

/// One step to the next: slides 16px in the direction of travel (140ms out, 240ms in).
class _StepSwitcher extends StatelessWidget {
  const _StepSwitcher({required this.step, required this.child});

  final int step;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 240)),
      reverseDuration: TkMotion.of(context, const Duration(milliseconds: 140)),
      switchInCurve: TkMotion.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
      transitionBuilder: (child, animation) {
        final incoming = child.key == ValueKey(step == 0 ? 'form' : 'code');
        final dx = incoming ? 16.0 : -16.0;
        return FadeTransition(
          opacity: animation,
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, c) => Transform.translate(offset: Offset(dx * (1 - animation.value), 0), child: c),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
