import 'dart:async';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/bank_logic.dart';
import 'bits.dart';

enum FolioJob { variants, split }

/// Make variants / Split into parts. Folio starts working, then waits: the Folio service isn't
/// connected, so it says so instead of inventing variants or parts. Try again runs it again.
class FolioJobDrawer extends StatefulWidget {
  const FolioJobDrawer({super.key, required this.job, required this.question, required this.bankName, this.values});

  final FolioJob job;
  final QuestionSummary question;
  final String bankName;

  /// Variable values, when known.
  final Map<String, String>? values;

  @override
  State<FolioJobDrawer> createState() => _FolioJobDrawerState();
}

class _FolioJobDrawerState extends State<FolioJobDrawer> {
  MascotState _mascot = MascotState.working;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_timer == null) _schedule();
  }

  void _run() {
    setState(() => _mascot = MascotState.working);
    _schedule();
  }

  /// Folio works for a moment, then waits on the service.
  void _schedule() {
    _timer?.cancel();
    _timer = Timer(TkMotion.reduced(context) ? Duration.zero : const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _mascot = MascotState.waiting);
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
    final l = context.t.banks.folio;
    final q = widget.question;
    final variants = widget.job == FolioJob.variants;
    final working = _mascot == MascotState.working;
    return TkDrawerScaffold(
      leading: FolioMascot(state: _mascot, size: 38, disc: true),
      title: variants ? context.t.banks.cardMenu.makeVariants : context.t.banks.cardMenu.split,
      subtitle: '${widget.bankName} · ${typeName(q.type)} · ${marksLabel(q.points)}',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TkOverline(l.original),
                const SizedBox(height: 4),
                QuestionText(text: q.text, hasVariables: q.hasVariables, values: widget.values, fontSize: 14, height: 22),
              ],
            ),
          ),
          const SizedBox(height: 18),
          AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 240)),
            switchInCurve: TkMotion.easeOut,
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, .04), end: Offset.zero).animate(a),
                child: child,
              ),
            ),
            child: working
                ? Column(
                    key: const ValueKey('working'),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                        decoration: BoxDecoration(color: tk.folioSoft, borderRadius: BorderRadius.circular(14)),
                        child: Row(
                          children: [
                            const FolioMascot(state: MascotState.working, size: 36),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                variants ? l.makingVariants : l.splitting,
                                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.folioInk),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const _Dots(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      for (var i = 0; i < (variants ? 3 : 2); i++) const _Skeleton(),
                    ],
                  )
                : Column(
                    key: const ValueKey('waiting'),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const FolioNotConnected(),
                      const SizedBox(height: 14),
                      Text(
                        variants ? (q.hasVariables ? l.whenVariables : l.whenOptions) : l.whenSplit,
                        style: TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 22 / 14),
                      ),
                    ],
                  ),
          ),
        ],
      ),
      footer: Row(
        children: [
          TkButton(label: context.t.banks.common.tryAgain, icon: LucideIcons.refreshCw, variant: TkButtonVariant.outline, onPressed: working ? null : _run),
          const SizedBox(width: 10),
          Expanded(child: TkButton(label: variants ? l.saveVariants : l.saveNew, expand: true)),
        ],
      ),
    );
  }
}

/// Three dots that rise one after another while Folio works.
class _Dots extends StatefulWidget {
  const _Dots();

  @override
  State<_Dots> createState() => _DotsState();
}

class _DotsState extends State<_Dots> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 1));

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
    final color = context.tk.folioInk;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 3; i++)
            Builder(
              builder: (context) {
                final t = ((_c.value - i * .15) % 1 + 1) % 1;
                final up = t < .3 ? (t < .15 ? t / .15 : (.3 - t) / .15) : 0.0;
                return Padding(
                  padding: const EdgeInsets.only(left: 3),
                  child: Transform.translate(
                    offset: Offset(0, -3 * up),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: .3 + .7 * up),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

/// A placeholder card that shimmers while Folio works.
class _Skeleton extends StatefulWidget {
  const _Skeleton();

  @override
  State<_Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<_Skeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!TkMotion.reduced(context) && !_c.isAnimating) _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => Container(
          height: 92,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: LinearGradient(
              begin: Alignment(-1 + 2 * _c.value - 1, 0),
              end: Alignment(1 + 2 * _c.value - 1, 0),
              colors: [tk.paperSunk, tk.paperRaised, tk.paperSunk],
              stops: const [.25, .5, .75],
            ),
          ),
        ),
      ),
    );
  }
}
