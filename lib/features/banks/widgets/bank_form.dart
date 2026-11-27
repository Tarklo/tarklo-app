import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../ui/ui.dart';
import 'form_bits.dart';

/// What the bank form hands back.
class BankFormValue {
  const BankFormValue({required this.name, required this.subject, required this.grade, required this.tags});

  final String name;
  final String subject;
  final String grade;
  final List<String> tags;
}

/// New bank (or editing one) as an inline step: name, subject and class, tag chips. Not a popup.
/// [onSubmit] returns an error to show, or null when it saved.
class BankForm extends StatefulWidget {
  const BankForm({super.key, this.initial, required this.onSubmit, required this.onCancel, this.focusTags = false});

  final Bank? initial;
  final Future<String?> Function(BankFormValue value) onSubmit;
  final VoidCallback onCancel;

  /// Opened from "Edit tags": put the caret in the tags box.
  final bool focusTags;

  @override
  State<BankForm> createState() => _BankFormState();
}

class _BankFormState extends State<BankForm> {
  late final _name = TextEditingController(text: widget.initial?.name ?? '');
  late final _subject = TextEditingController(text: widget.initial?.subject ?? '');
  late final _grade = TextEditingController(text: widget.initial?.grade ?? '');
  late List<String> _tags = [...?widget.initial?.tags];
  String? _nameError;
  String? _serverError;
  bool _busy = false;

  bool get _editing => widget.initial != null;

  @override
  void dispose() {
    _name.dispose();
    _subject.dispose();
    _grade.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = 'Give the bank a name.');
      return;
    }
    if (name.length > 120) {
      setState(() => _nameError = 'Keep the name under 120 characters.');
      return;
    }
    setState(() {
      _busy = true;
      _serverError = null;
    });
    final error = await widget.onSubmit(BankFormValue(name: name, subject: _subject.text.trim(), grade: _grade.text.trim(), tags: _tags));
    if (!mounted) return;
    setState(() {
      _busy = false;
      _serverError = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return CallbackShortcutsEscape(
      onEscape: widget.onCancel,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: tk.cobalt, width: 1.5),
          boxShadow: [BoxShadow(color: tk.cobaltSoft, spreadRadius: 3)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_editing ? 'Edit bank' : 'New question bank', style: TkType.display(fontSize: 22, color: tk.ink)),
            const SizedBox(height: 4),
            Text(
              _editing ? 'Change its name, subject, class or tags.' : 'A bank holds questions on one topic. You can add questions now or later.',
              style: TkType.sans(fontSize: 14, color: tk.inkMuted),
            ),
            const SizedBox(height: 16),
            TkTextField(
              label: 'Name',
              controller: _name,
              hint: 'Current electricity',
              autofocus: !widget.focusTags,
              error: _nameError,
              textInputAction: TextInputAction.next,
              onChanged: (_) {
                if (_nameError != null) setState(() => _nameError = null);
              },
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 14),
            LayoutBuilder(
              builder: (context, c) {
                final subject = TkTextField(label: 'Subject', controller: _subject, hint: 'Physics', textInputAction: TextInputAction.next);
                final grade = TkTextField(label: 'Class', controller: _grade, hint: '10', textInputAction: TextInputAction.next);
                if (c.maxWidth < 260) return Column(children: [subject, const SizedBox(height: 14), grade]);
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: subject),
                    const SizedBox(width: 12),
                    Expanded(flex: 2, child: grade),
                  ],
                );
              },
            ),
            const SizedBox(height: 14),
            TagInput(tags: _tags, autofocus: widget.focusTags, help: 'Up to 5 tags. They help you and Zuro find questions later.', onChanged: (t) => setState(() => _tags = t)),
            const SizedBox(height: 8),
            InlineError(_serverError),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 10,
              runSpacing: 10,
              children: [
                TkButton(label: 'Cancel', variant: TkButtonVariant.outline, onPressed: _busy ? null : widget.onCancel),
                TkButton(label: _editing ? 'Save changes' : 'Create bank', busy: _busy, busyLabel: _editing ? 'Saving…' : 'Creating…', onPressed: _submit),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Escape anywhere inside closes the step.
class CallbackShortcutsEscape extends StatelessWidget {
  const CallbackShortcutsEscape({super.key, required this.onEscape, required this.child});

  final VoidCallback onEscape;
  final Widget child;

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onKeyEvent: (node, e) {
      if (e is KeyDownEvent && e.logicalKey == LogicalKeyboardKey.escape) {
        onEscape();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child: child,
  );
}
