import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../i18n/app_locale.dart';
import '../theme/tarklo_theme.dart';
import 'tk_motion.dart';

/// A labelled text field. Focus: cobalt border plus a 3px cobalt-soft halo. An [error] shows
/// in danger under the field, opens with a height animation and shakes the box once.
class TkTextField extends StatefulWidget {
  const TkTextField({
    super.key,
    this.label,
    this.controller,
    this.hint,
    this.error,
    this.help,
    this.icon,
    this.onChanged,
    this.onSubmitted,
    this.maxLines = 1,
    this.minLines,
    this.mono = false,
    this.autofocus = false,
    this.focusNode,
    this.keyboardType,
    this.obscureText = false,
    this.suffix,
    this.textInputAction,
    this.inputFormatters,
    this.enabled = true,
    this.dense = false,
  });

  final String? label;
  final TextEditingController? controller;
  final String? hint;
  final String? error;
  final String? help;
  final IconData? icon;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final int? maxLines;
  final int? minLines;
  final bool mono;
  final bool autofocus;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffix;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;
  final bool dense;

  @override
  State<TkTextField> createState() => _TkTextFieldState();
}

class _TkTextFieldState extends State<TkTextField> {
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
    final bad = widget.error != null && widget.error!.isNotEmpty;
    final borderColor = bad ? tk.danger : (_focused ? tk.actionInk : tk.ruleStrong);
    final iconColor = bad ? tk.danger : (_focused ? tk.actionInk : tk.inkMuted);
    final textStyle = widget.mono ? TkType.mono(fontSize: 15, color: tk.ink) : TkType.sans(fontSize: 15, color: tk.ink);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
          ),
          const SizedBox(height: 6),
        ],
        TkShake(
          trigger: bad ? widget.error : null,
          child: AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            constraints: BoxConstraints(minHeight: widget.dense ? 40 : 46),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: widget.maxLines == 1 ? 0 : 8),
            decoration: BoxDecoration(
              color: widget.enabled ? tk.paperRaised : tk.paperSunk,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: borderColor, width: 1.5),
              boxShadow: _focused && !bad ? [BoxShadow(color: tk.actionSoft, spreadRadius: 3)] : null,
            ),
            child: Row(
              crossAxisAlignment: widget.maxLines == 1 ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              children: [
                if (widget.icon != null) ...[
                  Padding(
                    padding: EdgeInsets.only(top: widget.maxLines == 1 ? 0 : 4),
                    child: Icon(widget.icon, size: 18, color: iconColor),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focus,
                    autofocus: widget.autofocus,
                    onChanged: widget.onChanged,
                    onSubmitted: widget.onSubmitted,
                    maxLines: widget.obscureText ? 1 : widget.maxLines,
                    minLines: widget.minLines,
                    keyboardType: widget.keyboardType,
                    obscureText: widget.obscureText,
                    textInputAction: widget.textInputAction,
                    inputFormatters: widget.inputFormatters,
                    enabled: widget.enabled,
                    style: textStyle,
                    cursorColor: tk.actionInk,
                    decoration: InputDecoration(
                      isDense: true,
                      filled: false,
                      hintText: widget.hint,
                      hintStyle: textStyle.copyWith(color: tk.inkMuted),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: widget.dense ? 10 : 13),
                    ),
                  ),
                ),
                if (widget.suffix != null) widget.suffix!,
              ],
            ),
          ),
        ),
        _below(
          context,
          bad
              ? Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(widget.error!, style: TkType.sans(fontSize: 13, color: tk.danger)),
                      ),
                    ],
                  ),
                )
              : widget.help != null
              ? Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(widget.help!, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }

  /// The error or help line. Opens with a height animation; under reduced motion it switches
  /// instantly (AnimatedSize with a zero duration can assert when its child changes mid-layout).
  Widget _below(BuildContext context, Widget child) {
    if (TkMotion.reduced(context)) return child;
    return AnimatedSize(duration: const Duration(milliseconds: 200), curve: TkMotion.easeOut, alignment: Alignment.topLeft, child: child);
  }
}

/// A search box: magnifier, placeholder, and an optional `/` key hint.
class TkSearchField extends StatelessWidget {
  const TkSearchField({super.key, this.controller, this.hint, this.onChanged, this.focusNode, this.shortcutHint = false});

  final TextEditingController? controller;

  /// Defaults to "Search" in the language showing.
  final String? hint;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final bool shortcutHint;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkTextField(
      controller: controller,
      focusNode: focusNode,
      hint: hint ?? context.t.common.ui.search,
      icon: LucideIcons.search,
      onChanged: onChanged,
      dense: true,
      suffix: shortcutHint
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: tk.rule),
              ),
              child: Text('/', style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
            )
          : null,
    );
  }
}

/// A pill switch with a label and an optional help line under it.
class TkSwitchRow extends StatelessWidget {
  const TkSwitchRow({super.key, required this.label, required this.value, required this.onChanged, this.help});

  final String label;
  final String? help;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onChanged == null ? null : () => onChanged!(!value),
      semanticLabel: label,
      pressScale: 1,
      focusRadius: TkSize.radiusSm,
      builder: (context, s) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
                  ),
                  if (help != null) ...[const SizedBox(height: 2), Text(help!, style: TkType.sans(fontSize: 13, color: tk.inkMuted))],
                ],
              ),
            ),
            const SizedBox(width: 16),
            TkSwitch(value: value),
          ],
        ),
      ),
    );
  }
}

/// The visual switch (no gesture of its own; wrap it or use [TkSwitchRow]).
class TkSwitch extends StatelessWidget {
  const TkSwitch({super.key, required this.value});

  final bool value;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return AnimatedContainer(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      curve: TkMotion.easeOut,
      width: 44,
      height: 26,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(color: value ? tk.action : tk.ruleStrong.withValues(alpha: .45), borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: AnimatedAlign(
        duration: TkMotion.of(context, const Duration(milliseconds: 260)),
        curve: TkMotion.spring,
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
        ),
      ),
    );
  }
}

/// A marks stepper: − value / max +, in mono. Steps by [step] (0.5 by default).
class TkMarkStepper extends StatelessWidget {
  const TkMarkStepper({super.key, required this.value, required this.max, required this.onChanged, this.step = .5});

  final double? value;
  final double max;
  final double step;
  final ValueChanged<double>? onChanged;

  static String format(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final v = value;
    Widget btn(IconData icon, String label, double? next) => _StepBtn(icon: icon, label: label, onTap: onChanged == null || next == null ? null : () => onChanged!(next));
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        border: Border.all(color: tk.ruleStrong, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          btn(LucideIcons.minus, context.t.common.ui.stepLess, v == null ? 0 : (v - step < 0 ? null : v - step)),
          SizedBox(
            width: 64,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: v == null ? '–' : format(v),
                    style: TkType.mono(fontSize: 15, fontWeight: FontWeight.w700, color: tk.ink),
                  ),
                  TextSpan(
                    text: ' / ${format(max)}',
                    style: TkType.mono(fontSize: 13, color: tk.inkMuted),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
          btn(LucideIcons.plus, context.t.common.ui.stepMore, v == null ? step.clamp(0, max).toDouble() : (v + step > max ? null : v + step)),
        ],
      ),
    );
  }
}

class _StepBtn extends StatelessWidget {
  const _StepBtn({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      pressScale: .9,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        width: 30,
        height: 30,
        decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : tk.paperSunk.clear, shape: BoxShape.circle),
        child: Icon(icon, size: 16, color: onTap == null ? tk.ruleStrong : tk.ink),
      ),
    );
  }
}
