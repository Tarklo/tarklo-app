import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

/// Six code boxes over one hidden field, so typing, backspace, paste and SMS autofill all
/// work as one input. A box pops as its digit lands; the row calls [onCompleted] once all
/// six are in. The row shakes when [errorTick] changes.
class OtpBoxes extends StatefulWidget {
  const OtpBoxes({super.key, required this.controller, required this.onCompleted, required this.label, this.onChanged, this.bad = false, this.errorTick, this.autofocus = false});

  final TextEditingController controller;
  final VoidCallback onCompleted;
  final ValueChanged<String>? onChanged;

  /// The accessible name ("6-digit code").
  final String label;
  final bool bad;
  final Object? errorTick;
  final bool autofocus;

  static const length = 6;

  @override
  State<OtpBoxes> createState() => _OtpBoxesState();
}

class _OtpBoxesState extends State<OtpBoxes> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_changed);
    widget.controller.addListener(_changed);
  }

  @override
  void didUpdateWidget(covariant OtpBoxes old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      old.controller.removeListener(_changed);
      widget.controller.addListener(_changed);
    }
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    _focus
      ..removeListener(_changed)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.controller.text;
    final active = math.min(text.length, OtpBoxes.length - 1);
    return TkShake(
      trigger: widget.errorTick,
      child: SizedBox(
        height: 58,
        child: Stack(
          children: [
            Row(
              children: [
                for (var i = 0; i < OtpBoxes.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(
                    child: _Box(digit: i < text.length ? text[i] : '', active: _focus.hasFocus && i == active, bad: widget.bad),
                  ),
                ],
              ],
            ),
            Positioned.fill(
              child: Semantics(
                label: widget.label,
                child: Opacity(
                  opacity: 0,
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focus,
                    autofocus: widget.autofocus,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.oneTimeCode],
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(OtpBoxes.length)],
                    showCursor: false,
                    enableInteractiveSelection: false,
                    style: const TextStyle(color: Colors.transparent, fontSize: 1),
                    decoration: const InputDecoration.collapsed(hintText: ''),
                    onChanged: (v) {
                      widget.onChanged?.call(v);
                      if (v.length == OtpBoxes.length) widget.onCompleted();
                    },
                    onSubmitted: (_) => widget.onCompleted(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Box extends StatefulWidget {
  const _Box({required this.digit, required this.active, required this.bad});

  final String digit;
  final bool active;
  final bool bad;

  @override
  State<_Box> createState() => _BoxState();
}

class _BoxState extends State<_Box> with SingleTickerProviderStateMixin {
  late final AnimationController _pop = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));

  @override
  void didUpdateWidget(covariant _Box old) {
    super.didUpdateWidget(old);
    if (old.digit.isEmpty && widget.digit.isNotEmpty && !TkMotion.reduced(context)) _pop.forward(from: 0);
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final filled = widget.digit.isNotEmpty;
    final border = widget.bad
        ? tk.danger
        : widget.active
        ? tk.cobalt
        : filled
        ? tk.inkMuted
        : tk.ruleStrong;
    return AnimatedBuilder(
      animation: _pop,
      builder: (context, child) {
        final t = TkMotion.spring.transform(_pop.value).clamp(0.0, 1.0);
        return Transform.scale(scale: 1 + .08 * math.sin(math.pi * t), child: child);
      },
      child: AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border, width: 1.5),
          boxShadow: widget.active && !widget.bad ? [BoxShadow(color: tk.cobaltSoft, spreadRadius: 3)] : const [],
        ),
        child: Text(
          widget.digit,
          style: TkType.mono(fontSize: 24, fontWeight: FontWeight.w600, color: tk.ink),
        ),
      ),
    );
  }
}
