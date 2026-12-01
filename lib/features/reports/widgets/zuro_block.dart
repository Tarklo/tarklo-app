// The marigold Zuro block. Its line comes from the report data (never invented); its action
// is an AI-only entry point: ready → working → waiting, then the honest "not connected" line.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

class ZuroBlock extends StatefulWidget {
  const ZuroBlock({super.key, required this.overline, required this.text, this.actionLabel, this.actionEnabled = true, this.alwaysNotConnected = false, this.resetKey});

  final String overline;
  final String text;

  /// The button's words; "Make a practice set" when null.
  final String? actionLabel;
  final bool actionEnabled;

  /// The slot itself needs Zuro (a read the server leaves null), so say so up front.
  final bool alwaysNotConnected;

  /// When this changes (another chapter, another student) the block returns to ready.
  final Object? resetKey;

  @override
  State<ZuroBlock> createState() => _ZuroBlockState();
}

class _ZuroBlockState extends State<ZuroBlock> {
  MascotState _mascot = MascotState.ready;
  bool _asked = false;
  int _run = 0;

  @override
  void didUpdateWidget(covariant ZuroBlock old) {
    super.didUpdateWidget(old);
    if (old.resetKey != widget.resetKey) {
      _run++;
      _mascot = MascotState.ready;
      _asked = false;
    }
  }

  Future<void> _ask() async {
    final run = ++_run;
    setState(() => _mascot = MascotState.working);
    await Future<void>.delayed(TkMotion.of(context, const Duration(milliseconds: 900)));
    if (!mounted || run != _run) return;
    setState(() {
      _mascot = MascotState.waiting;
      _asked = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.zuro;
    final working = _mascot == MascotState.working;
    final mascot = Container(
      width: 62,
      height: 62,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
      child: ZuroMascot(state: _mascot, size: 50),
    );
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Swap(
          id: widget.overline,
          child: TkOverline(widget.overline, color: tk.onMarigoldMuted),
        ),
        const SizedBox(height: 2),
        _Swap(
          id: working ? 'working' : widget.text,
          child: Text(
            working ? l.asking : widget.text,
            style: TkType.sans(fontSize: 15, color: tk.onMarigold).copyWith(height: 22 / 15),
          ),
        ),
        AnimatedSize(
          duration: TkMotion.of(context, TkMotion.field),
          curve: TkMotion.easeOut,
          alignment: Alignment.topCenter,
          child: _asked || widget.alwaysNotConnected
              ? Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: _Swap(id: '$_asked', child: const ZuroNotConnected(compact: true)),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
    final button = TkButton(
      label: widget.actionLabel ?? l.action,
      icon: LucideIcons.filePlus,
      variant: TkButtonVariant.ink,
      busy: working,
      busyLabel: l.asking,
      onPressed: widget.actionEnabled ? _ask : null,
    );
    return TkBlock(
      color: tk.marigold,
      padding: const EdgeInsets.fromLTRB(14, 14, 16, 14),
      child: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth < 620) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    mascot,
                    const SizedBox(width: 14),
                    Expanded(child: copy),
                  ],
                ),
                const SizedBox(height: 12),
                button,
              ],
            );
          }
          return Row(
            children: [
              mascot,
              const SizedBox(width: 14),
              Expanded(child: copy),
              const SizedBox(width: 16),
              button,
            ],
          );
        },
      ),
    );
  }
}

/// Old text fades up 3px and out; new text fades in from 3px below (110 + 200ms).
class _Swap extends StatelessWidget {
  const _Swap({required this.id, required this.child});

  final Object id;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      reverseDuration: TkMotion.of(context, const Duration(milliseconds: 110)),
      switchInCurve: TkMotion.easeOut,
      layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, .12), end: Offset.zero).animate(a),
          child: child,
        ),
      ),
      child: KeyedSubtree(key: ValueKey(id), child: child),
    );
  }
}
