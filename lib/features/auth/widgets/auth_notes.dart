// Inline errors, honest notices, the waiting line and the links under a step.

import 'dart:async';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/auth_rules.dart' show clock;
import 'auth_bits.dart';

class InlineError extends StatelessWidget {
  const InlineError({super.key, required this.message, this.tick, this.top = 10, this.center = false});

  final String? message;
  final Object? tick;
  final double top;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = message;
    return AnimatedSize(
      duration: sizeDuration(context, const Duration(milliseconds: 200)),
      curve: TkMotion.easeOut,
      alignment: Alignment.topCenter,
      child: m == null
          ? const SizedBox(width: double.infinity)
          : TkShake(
              trigger: tick ?? m,
              child: Padding(
                padding: EdgeInsets.only(top: top),
                child: Semantics(
                  liveRegion: true,
                  child: Row(
                    mainAxisAlignment: center ? MainAxisAlignment.center : MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          m,
                          style: TkType.sans(fontSize: 13, color: tk.danger).copyWith(height: 20 / 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

class NoticeLine extends StatelessWidget {
  const NoticeLine({super.key, required this.text, required this.tick, this.icon = LucideIcons.info, this.style});

  final String text;
  final int tick;
  final IconData icon;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkShake(
      trigger: tick == 0 ? null : tick,
      child: Semantics(
        liveRegion: true,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: tk.paperSunk,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: tk.rule),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Icon(icon, size: 18, color: tk.inkMuted),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  text,
                  style: style ?? TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WaitLine extends StatefulWidget {
  const WaitLine({super.key, required this.child});

  final Widget child;

  @override
  State<WaitLine> createState() => _WaitLineState();
}

class _WaitLineState extends State<WaitLine> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (TkMotion.reduced(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: tk.paperSunk,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: tk.rule),
        ),
        child: Row(
          children: [
            AnimatedBuilder(
              animation: _c,
              builder: (context, _) {
                final t = TkMotion.easeOut.transform((_c.value / .7).clamp(0, 1));
                return Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: tk.cobalt,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: tk.cobalt.withValues(alpha: .45 * (1 - t)),
                        spreadRadius: 9 * t,
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(width: 10),
            Expanded(child: widget.child),
          ],
        ),
      ),
    );
  }
}

class HeroIcon extends StatelessWidget {
  const HeroIcon({super.key, required this.icon, this.color, this.ground});

  final IconData icon;
  final Color? color;
  final Color? ground;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? 1 : .8, end: 1),
      duration: TkMotion.of(context, const Duration(milliseconds: 460)),
      curve: TkMotion.spring,
      builder: (context, v, child) => Transform.scale(scale: v, alignment: Alignment.centerLeft, child: child),
      child: Container(
        width: 64,
        height: 64,
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(color: ground ?? tk.cobaltSoft, borderRadius: BorderRadius.circular(20)),
        child: Icon(icon, size: 30, color: color ?? tk.cobalt),
      ),
    );
  }
}

class CountdownLink extends StatefulWidget {
  const CountdownLink({super.key, required this.label, required this.waitingLabel, required this.secondsLeft, this.onPressed, this.script});

  final String label;

  /// The "Resend in {t}" line, split around the time: (before, after).
  final (String, String) waitingLabel;
  final int Function() secondsLeft;
  final VoidCallback? onPressed;
  final TextStyle Function(TextStyle)? script;

  @override
  State<CountdownLink> createState() => _CountdownLinkState();
}

class _CountdownLinkState extends State<CountdownLink> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final left = widget.secondsLeft();
    final s = widget.script ?? (TextStyle x) => x;
    if (left <= 0) {
      return Swap(
        id: widget.label,
        child: _Link(label: widget.label, onPressed: widget.onPressed, script: s),
      );
    }
    final muted = s(TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.inkMuted));
    final time = clock(left);
    return Semantics(
      label: '${widget.waitingLabel.$1}$time${widget.waitingLabel.$2}',
      excludeSemantics: true,
      child: Swap(
        id: 'wait-${widget.waitingLabel.$1}',
        child: Text.rich(
          TextSpan(
            style: muted,
            children: [
              TextSpan(text: widget.waitingLabel.$1),
              TextSpan(
                text: time,
                style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.inkMuted),
              ),
              TextSpan(text: widget.waitingLabel.$2),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthLink extends StatelessWidget {
  const AuthLink({super.key, required this.label, this.onPressed, this.script});

  final String label;
  final VoidCallback? onPressed;
  final TextStyle Function(TextStyle)? script;

  @override
  Widget build(BuildContext context) => Swap(
    id: label,
    child: _Link(label: label, onPressed: onPressed, script: script ?? (s) => s),
  );
}

class _Link extends StatelessWidget {
  const _Link({required this.label, required this.onPressed, required this.script});

  final String label;
  final VoidCallback? onPressed;
  final TextStyle Function(TextStyle) script;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      pressScale: .98,
      focusRadius: TkSize.radiusXs,
      builder: (context, s) {
        final color = s.hovered ? tk.cobaltStrong : tk.cobalt;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
          child: Text(
            label,
            style: script(
              TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: color),
            ).copyWith(decoration: TextDecoration.underline, decorationColor: color, decorationThickness: s.hovered ? 2 : 1),
          ),
        );
      },
    );
  }
}
