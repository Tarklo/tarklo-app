import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';

/// Six boxes for a class code. Typing moves to the next box, Backspace in an empty box goes back,
/// and pasting a code fills every box. [value] keeps them in step with the outside (a code from
/// a link, a reset).
class CodeBoxes extends StatefulWidget {
  const CodeBoxes({super.key, required this.value, required this.onChanged, this.onSubmit, this.error = false, this.enabled = true, this.height = 42});

  final String value;
  final ValueChanged<String> onChanged;
  final VoidCallback? onSubmit;
  final bool error;
  final bool enabled;
  final double height;

  static const length = 6;

  @override
  State<CodeBoxes> createState() => _CodeBoxesState();
}

class _CodeBoxesState extends State<CodeBoxes> {
  late final List<TextEditingController> _c = List.generate(CodeBoxes.length, (_) => TextEditingController());
  late final List<FocusNode> _f = List.generate(CodeBoxes.length, (i) => FocusNode(debugLabel: 'code $i', onKeyEvent: (node, e) => _key(i, e)));

  @override
  void initState() {
    super.initState();
    _fill(widget.value);
    for (var i = 0; i < CodeBoxes.length; i++) {
      _f[i].addListener(() {
        // Typing into a filled box replaces its letter.
        if (_f[i].hasFocus) _c[i].selection = TextSelection(baseOffset: 0, extentOffset: _c[i].text.length);
        setState(() {});
      });
    }
  }

  @override
  void didUpdateWidget(covariant CodeBoxes oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _code) _fill(widget.value);
  }

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    for (final f in _f) {
      f.dispose();
    }
    super.dispose();
  }

  String get _code => _c.map((c) => c.text).join();

  void _fill(String code) {
    final v = normaliseCode(code);
    for (var i = 0; i < CodeBoxes.length; i++) {
      final ch = i < v.length ? v[i] : '';
      if (_c[i].text != ch) {
        _c[i].value = TextEditingValue(
          text: ch,
          selection: TextSelection.collapsed(offset: ch.length),
        );
      }
    }
  }

  KeyEventResult _key(int i, KeyEvent e) {
    if (e is! KeyDownEvent && e is! KeyRepeatEvent) return KeyEventResult.ignored;
    if (e.logicalKey == LogicalKeyboardKey.backspace && _c[i].text.isEmpty && i > 0) {
      _c[i - 1].clear();
      _f[i - 1].requestFocus();
      widget.onChanged(_code);
      return KeyEventResult.handled;
    }
    if (e.logicalKey == LogicalKeyboardKey.arrowLeft && i > 0) {
      _f[i - 1].requestFocus();
      return KeyEventResult.handled;
    }
    if (e.logicalKey == LogicalKeyboardKey.arrowRight && i < CodeBoxes.length - 1) {
      _f[i + 1].requestFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _changed(int i, String raw) {
    final v = normaliseCode(raw);
    if (v.length <= 1) {
      if (_c[i].text != v) {
        _c[i].value = TextEditingValue(
          text: v,
          selection: TextSelection.collapsed(offset: v.length),
        );
      }
      if (v.isNotEmpty && i < CodeBoxes.length - 1) _f[i + 1].requestFocus();
    } else {
      // A paste (or a second letter typed into a filled box): spread it over the boxes. A whole
      // code starts from the first box.
      final start = v.length >= CodeBoxes.length ? 0 : i;
      var j = start;
      for (final ch in v.split('')) {
        if (j >= CodeBoxes.length) break;
        _c[j].value = TextEditingValue(text: ch, selection: const TextSelection.collapsed(offset: 1));
        j++;
      }
      _f[j >= CodeBoxes.length ? CodeBoxes.length - 1 : j].requestFocus();
    }
    widget.onChanged(_code);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      children: [
        for (var i = 0; i < CodeBoxes.length; i++) ...[if (i > 0) const SizedBox(width: 6), Expanded(child: _box(tk, i))],
      ],
    );
  }

  Widget _box(TarkloColors tk, int i) {
    final focused = _f[i].hasFocus;
    final border = widget.error ? tk.danger : (focused ? tk.actionInk : tk.ruleStrong);
    return Semantics(
      label: context.t.student.classes.join.codeLetter(n: i + 1),
      textField: true,
      child: AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        height: widget.height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: widget.enabled ? tk.paperRaised : tk.paperSunk,
          borderRadius: BorderRadius.circular(TkSize.radiusMd),
          border: Border.all(color: border, width: 1.5),
          boxShadow: focused && !widget.error ? [BoxShadow(color: tk.actionSoft, spreadRadius: 3)] : null,
        ),
        child: TextField(
          controller: _c[i],
          focusNode: _f[i],
          enabled: widget.enabled,
          textAlign: TextAlign.center,
          textCapitalization: TextCapitalization.characters,
          keyboardType: TextInputType.visiblePassword,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: i == CodeBoxes.length - 1 ? TextInputAction.done : TextInputAction.next,
          inputFormatters: [_UpperAlnum()],
          onChanged: (v) => _changed(i, v),
          onSubmitted: (_) => widget.onSubmit?.call(),
          cursorColor: tk.actionInk,
          style: TkType.mono(fontSize: widget.height >= 46 ? 20 : 17, fontWeight: FontWeight.w600, color: tk.ink),
          decoration: const InputDecoration.collapsed(hintText: ''),
        ),
      ),
    );
  }
}

class _UpperAlnum extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final clean = newValue.text.toUpperCase().replaceAll(RegExp('[^A-Z0-9]'), '');
    if (clean == newValue.text) return newValue;
    return TextEditingValue(
      text: clean,
      selection: TextSelection.collapsed(offset: clean.length),
    );
  }
}
