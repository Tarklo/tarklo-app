import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import 'paper_bits.dart';

/// What the New paper step collects.
class NewPaperValues {
  const NewPaperValues({required this.title, required this.classLabel, required this.durationMinutes, required this.targetMarks, required this.folioDraft});

  final String title;
  final String classLabel;
  final int durationMinutes;
  final int targetMarks;
  final bool folioDraft;
}

/// The New paper step, inline in the list column: title, class, time and marks.
/// Sections A–C are made empty by the server.
class NewPaperForm extends StatefulWidget {
  const NewPaperForm({super.key, required this.busy, required this.error, required this.onCreate, required this.onCancel, required this.onEdit});

  final bool busy;
  final String? error;
  final ValueChanged<NewPaperValues> onCreate;
  final VoidCallback onCancel;

  /// Called when the person types, so a server error can clear.
  final VoidCallback onEdit;

  @override
  State<NewPaperForm> createState() => _NewPaperFormState();
}

class _NewPaperFormState extends State<NewPaperForm> {
  final _title = TextEditingController();
  final _class = TextEditingController();
  final _minutes = TextEditingController(text: '60');
  final _marks = TextEditingController(text: '40');
  String? _titleError, _minutesError, _marksError;
  int _tries = 0;
  bool _folio = false;

  @override
  void dispose() {
    _title.dispose();
    _class.dispose();
    _minutes.dispose();
    _marks.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.busy) return;
    final l = context.t.papers.form;
    final title = _title.text.trim();
    final minutes = int.tryParse(_minutes.text.trim());
    final marks = int.tryParse(_marks.text.trim());
    _tries++;
    setState(() {
      // A fresh string each try, so the field shakes again.
      String err(String m) => _tries.isEven ? '$m ' : m;
      _titleError = title.isEmpty ? err(l.titleMissing) : null;
      _minutesError = minutes == null || minutes < 1 || minutes > 600 ? err(l.minutesInvalid) : null;
      _marksError = marks == null || marks < 1 || marks > 1000 ? err(l.marksInvalid) : null;
    });
    if (_titleError != null || _minutesError != null || _marksError != null) return;
    widget.onCreate(NewPaperValues(title: title, classLabel: _class.text.trim(), durationMinutes: minutes!, targetMarks: marks!, folioDraft: _folio));
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.papers.form;
    final digits = [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)];
    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): widget.onCancel},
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
            Text(l.title, style: TkType.display(fontSize: 22, color: tk.ink)),
            const SizedBox(height: 2),
            Text(l.lead, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            const SizedBox(height: 14),
            TkTextField(
              label: l.titleLabel,
              controller: _title,
              hint: l.titleHint,
              autofocus: true,
              error: _titleError,
              textInputAction: TextInputAction.next,
              onChanged: (_) {
                widget.onEdit();
                if (_titleError != null) setState(() => _titleError = null);
              },
            ),
            const SizedBox(height: 12),
            TkTextField(
              label: l.classLabel,
              controller: _class,
              hint: '10 B', // i18n-ignore
              textInputAction: TextInputAction.next,
              onChanged: (_) => widget.onEdit(),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TkTextField(
                    label: l.time,
                    controller: _minutes,
                    mono: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: digits,
                    error: _minutesError,
                    onChanged: (_) {
                      if (_minutesError != null) setState(() => _minutesError = null);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TkTextField(
                    label: l.marks,
                    controller: _marks,
                    mono: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: digits,
                    error: _marksError,
                    onSubmitted: (_) => _submit(),
                    onChanged: (_) {
                      if (_marksError != null) setState(() => _marksError = null);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _FolioCheck(value: _folio, onChanged: (v) => setState(() => _folio = v)),
            AppearSize(
              visible: widget.error != null,
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: InlineError(message: widget.error ?? ''),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                TkButton(label: context.t.papers.common.cancel, variant: TkButtonVariant.ghost, onPressed: widget.busy ? null : widget.onCancel),
                TkButton(label: l.create, icon: LucideIcons.filePlus, busy: widget.busy, busyLabel: l.creating, onPressed: _submit),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// "Let Folio draft it": Folio's marigold-soft offer with a checkbox.
class _FolioCheck extends StatelessWidget {
  const _FolioCheck({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.papers.form;
    return Semantics(
      checked: value,
      child: TkPressable(
        onTap: () => onChanged(!value),
        semanticLabel: l.folioTitle,
        pressScale: .99,
        focusRadius: 14,
        builder: (context, s) => Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: tk.folioSoft, borderRadius: BorderRadius.circular(14)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: TkMotion.of(context, TkMotion.hover),
                width: 20,
                height: 20,
                margin: const EdgeInsets.only(top: 1),
                decoration: BoxDecoration(
                  color: value ? tk.folioInk : tk.paperRaised,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: value ? tk.folioInk : tk.ruleStrong, width: 1.5),
                ),
                child: AnimatedScale(
                  scale: value ? 1 : .5,
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  curve: TkMotion.spring,
                  child: AnimatedOpacity(
                    opacity: value ? 1 : 0,
                    duration: TkMotion.of(context, TkMotion.hover),
                    child: Icon(LucideIcons.check, size: 14, color: tk.paperRaised),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.folioTitle,
                      style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.folioInk),
                    ),
                    const SizedBox(height: 2),
                    Text(l.folioBody, style: TkType.sans(fontSize: 13, color: tk.ink)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
