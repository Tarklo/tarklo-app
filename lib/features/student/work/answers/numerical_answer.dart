import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'answer_field.dart';
import 'answer_logic.dart';

/// A number and a unit picked from a list. The stored value is "24 Ω": the server marks the
/// leading number, so the unit is there for the teacher to read.
class NumericalAnswer extends StatefulWidget {
  const NumericalAnswer({super.key, required this.question, required this.response, required this.onChanged, this.readOnly = false, this.onSubmitted});

  final StudentQuestion question;
  final Json? response;
  final ValueChanged<Json> onChanged;
  final bool readOnly;

  /// Enter in the number box (the Doodle page's Check).
  final VoidCallback? onSubmitted;

  @override
  State<NumericalAnswer> createState() => _NumericalAnswerState();
}

class _NumericalAnswerState extends State<NumericalAnswer> {
  late final TextEditingController _number;
  late String _unit;

  /// The value this box last sent, so a rebuild with it doesn't rewrite what is being typed.
  String _sent = '';

  String get _stored => AnswerResponse(widget.response ?? const {}).value ?? '';

  @override
  void initState() {
    super.initState();
    _sent = _stored;
    final (n, u) = splitNumeric(_sent);
    _number = TextEditingController(text: n);
    _unit = u;
  }

  @override
  void didUpdateWidget(covariant NumericalAnswer old) {
    super.didUpdateWidget(old);
    final stored = _stored;
    if (stored != _sent) {
      _sent = stored;
      final (n, u) = splitNumeric(stored);
      syncController(_number, n);
      _unit = u;
    }
  }

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  void _emit() {
    _sent = joinNumeric(_number.text, _unit);
    widget.onChanged({'value': _sent});
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.answers.numerical;
    final units = unitsFor(widget.question.text, current: _unit);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 200,
              child: AnswerField(
                controller: _number,
                label: l.label,
                hint: l.hint,
                mono: true,
                fontSize: 18,
                readOnly: widget.readOnly,
                keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                onChanged: (_) => _emit(),
                onSubmitted: (_) => widget.onSubmitted?.call(),
              ),
            ),
            if (!widget.readOnly)
              TkMenu(
                alignRight: false,
                width: 180,
                items: [
                  TkMenuItem(label: l.noUnit, checked: _unit.isEmpty, onTap: () => _pick('')),
                  for (final u in units) TkMenuItem(label: u, checked: u == _unit, onTap: () => _pick(u)),
                ],
                builder: (context, open, isOpen) => TkPressable(
                  onTap: open,
                  semanticLabel: _unit.isEmpty ? l.unitNone : l.unitSome(unit: _unit),
                  pressScale: .97,
                  focusRadius: 14,
                  builder: (context, s) => AnimatedContainer(
                    duration: TkMotion.of(context, TkMotion.hover),
                    height: 48,
                    constraints: const BoxConstraints(minWidth: 96),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: s.hovered ? tk.paperSunk : tk.paperRaised,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: isOpen ? tk.actionInk : tk.ruleStrong, width: 1.5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _unit.isEmpty ? l.unit : _unit,
                          style: _unit.isEmpty ? TkType.sans(fontSize: 15, color: tk.inkMuted) : TkType.mono(fontSize: 18, color: tk.ink),
                        ),
                        const SizedBox(width: 8),
                        AnimatedRotation(
                          turns: isOpen ? .5 : 0,
                          duration: TkMotion.of(context, TkMotion.menuOpen),
                          child: Icon(LucideIcons.chevronDown, size: 18, color: tk.inkMuted),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else if (_unit.isNotEmpty)
              Text(_unit, style: TkType.mono(fontSize: 18, color: tk.ink)),
          ],
        ),
        if (!widget.readOnly) ...[const SizedBox(height: 10), Text(l.help, style: TkType.sans(fontSize: 14, color: tk.inkMuted))],
      ],
    );
  }

  void _pick(String unit) {
    setState(() => _unit = unit);
    if (_number.text.trim().isNotEmpty) _emit();
  }
}
