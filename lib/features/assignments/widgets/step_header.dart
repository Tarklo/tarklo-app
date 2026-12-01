import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignment_draft.dart';

/// The stepper: 1 Class, 2 Questions, 3 Settings, 4 Review. Done steps fill cobalt with a
/// check, the current one grows a cobalt-soft halo, and the line between draws itself in.
class StepHeader extends StatelessWidget {
  const StepHeader({super.key, required this.current, required this.onTap});

  final AssignStep current;

  /// Null on the Assigned step (the steps are all done and can't be revisited).
  final ValueChanged<AssignStep>? onTap;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 640;
    final children = <Widget>[];
    for (final s in AssignStep.flow) {
      if (s.index > 0) {
        children.add(
          Expanded(
            child: _Line(done: s.index <= current.index, narrow: narrow),
          ),
        );
      }
      children.add(_StepDot(step: s, done: s.index < current.index, current: s == current, showLabel: !narrow || s == current, onTap: onTap == null ? null : () => onTap!(s)));
    }
    return Semantics(
      container: true,
      label: context.t.assignments.steps.group,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Row(children: children),
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({required this.step, required this.done, required this.current, required this.showLabel, required this.onTap});

  final AssignStep step;
  final bool done;
  final bool current;
  final bool showLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final n = step.index + 1;
    return TkPressable(
      onTap: current ? null : onTap,
      semanticLabel: switch ((done, current)) {
        (true, _) => context.t.assignments.steps.done(n: n, name: step.label),
        (_, true) => context.t.assignments.steps.current(n: n, name: step.label),
        _ => context.t.assignments.steps.plain(n: n, name: step.label),
      },
      focusRadius: TkSize.radiusPill,
      pressScale: .96,
      cursor: current ? SystemMouseCursors.basic : null,
      builder: (context, s) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: current ? 1.1 : 1,
              duration: TkMotion.of(context, const Duration(milliseconds: 300)),
              curve: TkMotion.spring,
              child: AnimatedContainer(
                duration: TkMotion.of(context, const Duration(milliseconds: 250)),
                curve: TkMotion.easeOut,
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? tk.cobalt : (s.hovered ? tk.paperSunk : tk.paperRaised),
                  border: Border.all(color: done || current ? tk.cobalt : tk.ruleStrong, width: 1.5),
                  boxShadow: current ? [BoxShadow(color: tk.cobaltSoft, spreadRadius: 4)] : null,
                ),
                child: AnimatedSwitcher(
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  transitionBuilder: (child, a) => ScaleTransition(
                    scale: CurvedAnimation(parent: a, curve: TkMotion.spring),
                    child: FadeTransition(opacity: a, child: child),
                  ),
                  child: done
                      ? Icon(LucideIcons.check, key: const ValueKey('done'), size: 15, color: tk.onCobalt)
                      : Text(
                          '$n',
                          key: const ValueKey('n'),
                          style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: current ? tk.cobalt : tk.inkMuted),
                        ),
                ),
              ),
            ),
            if (showLabel) ...[
              const SizedBox(width: 10),
              AnimatedDefaultTextStyle(
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                style: TkType.sans(fontSize: 14, fontWeight: current ? FontWeight.w600 : FontWeight.w500, color: current || s.hovered ? tk.ink : tk.inkMuted),
                child: Text(step.label),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.done, required this.narrow});

  final bool done;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: narrow ? 6 : 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: SizedBox(
          height: 2,
          child: ColoredBox(
            color: tk.rule,
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: done ? 1 : 0),
              duration: TkMotion.of(context, const Duration(milliseconds: 400)),
              curve: TkMotion.easeOut,
              builder: (context, v, _) => FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: v,
                child: ColoredBox(color: tk.cobalt),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
