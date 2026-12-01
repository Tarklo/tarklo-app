// Form pieces for the bank and question editors: the tag chip input and a whole-number stepper.

import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';

/// Tags as removable chips in one box. Enter or a comma adds the typed tag (lower case, no
/// repeats); Backspace in an empty box removes the last one. Past [max] the box shakes and the
/// help line turns into an error.
class TagInput extends StatefulWidget {
  const TagInput({super.key, required this.tags, required this.onChanged, this.label, this.max = 5, this.help, this.focusNode, this.autofocus = false});

  final List<String> tags;
  final ValueChanged<List<String>> onChanged;

  /// The heading; "Tags" when null.
  final String? label;
  final int max;
  final String? help;
  final FocusNode? focusNode;
  final bool autofocus;

  @override
  State<TagInput> createState() => _TagInputState();
}

class _TagInputState extends State<TagInput> {
  final _controller = TextEditingController();
  late final FocusNode _focus = widget.focusNode ?? FocusNode();
  bool _focused = false;
  bool _tooMany = false;
  int _shake = 0;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocus);
  }

  void _onFocus() {
    if (!mounted) return;
    setState(() => _focused = _focus.hasFocus);
    // A tag left in the box counts when the person moves on.
    if (!_focus.hasFocus) _commit(_controller.text);
  }

  @override
  void dispose() {
    _focus.removeListener(_onFocus);
    if (widget.focusNode == null) _focus.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _commit(String raw) {
    final tag = raw.replaceAll(',', '').trim().toLowerCase();
    if (tag.isEmpty) {
      _controller.clear();
      return;
    }
    if (widget.tags.contains(tag)) {
      _controller.clear();
      return;
    }
    if (widget.tags.length >= widget.max) {
      setState(() {
        _tooMany = true;
        _shake++;
      });
      return;
    }
    _controller.clear();
    setState(() => _tooMany = false);
    widget.onChanged([...widget.tags, tag]);
  }

  void _remove(int i) {
    setState(() => _tooMany = false);
    widget.onChanged([...widget.tags]..removeAt(i));
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is! KeyDownEvent) return KeyEventResult.ignored;
    if (e.logicalKey == LogicalKeyboardKey.backspace && _controller.text.isEmpty && widget.tags.isNotEmpty) {
      _remove(widget.tags.length - 1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.tags;
    final bad = _tooMany;
    final full = widget.tags.length >= widget.max;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label ?? l.label,
          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
        ),
        const SizedBox(height: 6),
        TkShake(
          trigger: _shake == 0 ? null : _shake,
          child: GestureDetector(
            onTap: _focus.requestFocus,
            child: AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              constraints: const BoxConstraints(minHeight: 46),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: tk.paperRaised,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: bad ? tk.danger : (_focused ? tk.cobalt : tk.ruleStrong), width: 1.5),
                boxShadow: _focused && !bad ? [BoxShadow(color: tk.cobaltSoft, spreadRadius: 3)] : null,
              ),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (var i = 0; i < widget.tags.length; i++) TkRemovableChip(key: ValueKey(widget.tags[i]), label: widget.tags[i], onRemove: () => _remove(i)),
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 120, maxWidth: 260),
                    child: IntrinsicWidth(
                      child: Focus(
                        onKeyEvent: _onKey,
                        child: TextField(
                          controller: _controller,
                          focusNode: _focus,
                          autofocus: widget.autofocus,
                          style: TkType.sans(fontSize: 15, color: tk.ink),
                          cursorColor: tk.cobalt,
                          textInputAction: TextInputAction.done,
                          onChanged: (v) {
                            if (v.contains(',')) _commit(v);
                          },
                          onSubmitted: (v) {
                            _commit(v);
                            _focus.requestFocus();
                          },
                          decoration: InputDecoration(
                            isDense: true,
                            filled: false,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(vertical: 8),
                            hintText: full ? '' : (widget.tags.isEmpty ? l.typeOne : l.another),
                            hintStyle: TkType.sans(fontSize: 15, color: tk.inkMuted),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: TkMotion.of(context, const Duration(milliseconds: 200)),
          curve: TkMotion.easeOut,
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: bad
                ? Row(
                    children: [
                      Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          l.tooMany(max: widget.max),
                          style: TkType.sans(fontSize: 13, color: tk.danger),
                        ),
                      ),
                    ],
                  )
                : Text(
                    widget.help ?? l.upTo(max: widget.max),
                    style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                  ),
          ),
        ),
      ],
    );
  }
}

/// − value + for whole numbers, value in mono.
class IntStepper extends StatelessWidget {
  const IntStepper({super.key, required this.value, required this.onChanged, this.min = 0, this.max = 100, required this.label, this.suffix});

  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;

  /// What is being counted, for the buttons' names ("marks").
  final String label;

  /// Muted text after the value (" marks").
  final String? suffix;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget btn(IconData icon, String name, int? next) => TkPressable(
      onTap: next == null ? null : () => onChanged(next),
      semanticLabel: name,
      pressScale: .9,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        width: 28,
        height: 28,
        decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : Colors.transparent, shape: BoxShape.circle),
        child: Icon(icon, size: 15, color: next == null ? tk.ruleStrong : tk.ink),
      ),
    );
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        border: Border.all(color: tk.ruleStrong, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          btn(LucideIcons.minus, context.t.banks.tags.fewer(what: label), value > min ? value - 1 : null),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 30),
            child: Semantics(
              value: '$value $label',
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '$value',
                      style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                    if (suffix != null)
                      TextSpan(
                        text: suffix,
                        style: TkType.mono(fontSize: 12, color: tk.inkMuted),
                      ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          btn(LucideIcons.plus, context.t.banks.tags.more(what: label), value < max ? value + 1 : null),
        ],
      ),
    );
  }
}

/// A one-line inline error (danger, with the alert icon) that opens with a height animation.
class InlineError extends StatelessWidget {
  const InlineError(this.message, {super.key, this.onDismiss});

  final String? message;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = message;
    return AnimatedSize(
      duration: TkMotion.of(context, TkMotion.field),
      curve: TkMotion.easeOut,
      alignment: Alignment.topCenter,
      child: m == null
          ? const SizedBox(width: double.infinity)
          : Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
              decoration: BoxDecoration(color: tk.dangerSoft, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
              child: Row(
                children: [
                  Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(m, style: TkType.sans(fontSize: 14, color: tk.ink)),
                  ),
                  if (onDismiss != null) TkIconButton(icon: LucideIcons.x, label: context.t.banks.common.dismiss, size: 30, onPressed: onDismiss),
                ],
              ),
            ),
    );
  }
}
