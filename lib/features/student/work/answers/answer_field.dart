import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

/// The box a student types an answer into: rule-strong outline, cobalt border and a 3px
/// cobalt-soft halo on focus. Mono for values, Lexend for written answers.
class AnswerField extends StatefulWidget {
  const AnswerField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.onChanged,
    this.onSubmitted,
    this.mono = false,
    this.fontSize = 16,
    this.minLines = 1,
    this.maxLines = 1,
    this.readOnly = false,
    this.keyboardType,
    this.inputFormatters,
    this.radius = 14,
    this.focusNode,
  });

  final TextEditingController controller;

  /// The accessible name ("Your answer").
  final String label;
  final String? hint;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool mono;
  final double fontSize;
  final int minLines;
  final int? maxLines;
  final bool readOnly;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final double radius;
  final FocusNode? focusNode;

  @override
  State<AnswerField> createState() => _AnswerFieldState();
}

class _AnswerFieldState extends State<AnswerField> {
  late final FocusNode _focus = widget.focusNode ?? FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocus);
  }

  void _onFocus() => setState(() => _focused = _focus.hasFocus);

  @override
  void dispose() {
    _focus.removeListener(_onFocus);
    if (widget.focusNode == null) _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final style = widget.mono ? TkType.mono(fontSize: widget.fontSize, color: tk.ink) : TkType.sans(fontSize: widget.fontSize, color: tk.ink).copyWith(height: 1.55);
    final multi = widget.maxLines != 1;
    return Semantics(
      textField: true,
      label: widget.label,
      child: AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: multi ? 10 : 0),
        constraints: const BoxConstraints(minHeight: 48),
        alignment: multi ? Alignment.topLeft : Alignment.centerLeft,
        decoration: BoxDecoration(
          color: widget.readOnly ? tk.paperSunk : tk.paperRaised,
          borderRadius: BorderRadius.circular(widget.radius),
          border: Border.all(color: _focused ? tk.actionInk : tk.ruleStrong, width: 1.5),
          boxShadow: _focused ? [BoxShadow(color: tk.actionSoft, spreadRadius: 3)] : null,
        ),
        child: TextField(
          controller: widget.controller,
          focusNode: _focus,
          readOnly: widget.readOnly,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          keyboardType: widget.keyboardType ?? (multi ? TextInputType.multiline : null),
          inputFormatters: widget.inputFormatters,
          style: style,
          cursorColor: tk.actionInk,
          decoration: InputDecoration(
            isDense: true,
            filled: false,
            hintText: widget.hint,
            hintStyle: style.copyWith(color: tk.inkMuted),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: multi ? 4 : 13),
          ),
        ),
      ),
    );
  }
}

/// Keeps a controller in step with a value from outside (a reload) without fighting the typist.
void syncController(TextEditingController c, String value) {
  if (c.text == value) return;
  c.value = TextEditingValue(
    text: value,
    selection: TextSelection.collapsed(offset: value.length),
  );
}
