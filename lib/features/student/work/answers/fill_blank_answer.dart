import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'answer_field.dart';
import 'answer_logic.dart';

/// Fill in the blanks: the question text with a box in place of each `{{n}}`.
class FillBlankAnswer extends StatefulWidget {
  const FillBlankAnswer({super.key, required this.question, required this.response, required this.onChanged, this.readOnly = false, this.fontSize = 19});

  final StudentQuestion question;
  final Json? response;
  final ValueChanged<Json> onChanged;
  final bool readOnly;
  final double fontSize;

  @override
  State<FillBlankAnswer> createState() => _FillBlankAnswerState();
}

class _FillBlankAnswerState extends State<FillBlankAnswer> {
  final Map<int, TextEditingController> _boxes = {};
  Map<int, String> _sent = {};

  Map<int, String> get _stored => AnswerResponse(widget.response ?? const {}).blanks;

  TextEditingController _box(int id) => _boxes.putIfAbsent(id, () => TextEditingController(text: _stored[id] ?? ''));

  @override
  void initState() {
    super.initState();
    _sent = _stored;
  }

  @override
  void didUpdateWidget(covariant FillBlankAnswer old) {
    super.didUpdateWidget(old);
    final stored = _stored;
    if (!_same(stored, _sent)) {
      _sent = stored;
      for (final e in _boxes.entries) {
        syncController(e.value, stored[e.key] ?? '');
      }
    }
  }

  static bool _same(Map<int, String> a, Map<int, String> b) => a.length == b.length && a.entries.every((e) => b[e.key] == e.value);

  @override
  void dispose() {
    for (final c in _boxes.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _emit() {
    _sent = {for (final e in _boxes.entries) e.key: e.value.text};
    widget.onChanged({
      'blanks': {for (final e in _sent.entries) '${e.key}': e.value},
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final pieces = blankPieces(widget.question.text);
    final style = TkType.sans(fontSize: widget.fontSize, color: tk.ink).copyWith(height: 52 / widget.fontSize);
    var n = 0;
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          for (final p in pieces)
            if (!p.isBlank)
              TextSpan(text: p.text)
            else
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _BlankBox(
                    controller: _box(p.blankId!),
                    label: context.t.student.work.answers.fill.blank(n: ++n),
                    readOnly: widget.readOnly,
                    fontSize: widget.fontSize - 2,
                    onChanged: _emit,
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _BlankBox extends StatefulWidget {
  const _BlankBox({required this.controller, required this.label, required this.readOnly, required this.fontSize, required this.onChanged});

  final TextEditingController controller;
  final String label;
  final bool readOnly;
  final double fontSize;
  final VoidCallback onChanged;

  @override
  State<_BlankBox> createState() => _BlankBoxState();
}

class _BlankBoxState extends State<_BlankBox> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final on = _focus.hasFocus;
    return Semantics(
      textField: true,
      label: widget.label,
      child: AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        width: 150,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: on ? tk.actionSoft : tk.paperSunk,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
          border: Border(bottom: BorderSide(color: on ? tk.actionInk : tk.inkMuted, width: 2)),
        ),
        child: TextField(
          controller: widget.controller,
          focusNode: _focus,
          readOnly: widget.readOnly,
          textAlign: TextAlign.center,
          onChanged: (_) => widget.onChanged(),
          style: TkType.sans(fontSize: widget.fontSize, fontWeight: FontWeight.w500, color: tk.ink),
          cursorColor: tk.actionInk,
          decoration: const InputDecoration(
            isDense: true,
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          ),
        ),
      ),
    );
  }
}
