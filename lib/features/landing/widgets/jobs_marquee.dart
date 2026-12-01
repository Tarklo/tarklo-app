import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';

/// The jobs Tarklo takes on, sliding past continuously (one full pass every 38s). It
/// pauses under the pointer and stands still with reduced motion. Decorative, so hidden
/// from screen readers.
class JobsMarquee extends StatefulWidget {
  const JobsMarquee({super.key});

  static const passDuration = Duration(seconds: 38);

  @override
  State<JobsMarquee> createState() => _JobsMarqueeState();
}

class _JobsMarqueeState extends State<JobsMarquee> with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_tick);
  final _offset = ValueNotifier<double>(0);
  final _copy = GlobalKey();
  Duration _last = Duration.zero;
  bool _paused = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = TkMotion.reduced(context);
    if (reduced && _ticker.isActive) {
      _ticker.stop();
      _offset.value = 0;
    } else if (!reduced && !_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    }
  }

  void _tick(Duration elapsed) {
    final dt = elapsed - _last;
    _last = elapsed;
    if (_paused) return;
    final width = _copy.currentContext?.size?.width ?? 0;
    if (width <= 0) return;
    final step = width * dt.inMicroseconds / JobsMarquee.passDuration.inMicroseconds;
    _offset.value = (_offset.value + step) % width;
  }

  @override
  void dispose() {
    _ticker.dispose();
    _offset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final style = TkType.display(fontSize: 22, fontWeight: FontWeight.w700, color: tk.ink).copyWith(height: 1, letterSpacing: -.22);
    final jobs = context.t.landing.marquee.jobs;
    Widget copy({Key? key}) => Row(
      key: key,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < jobs.length; i++) ...[
          Text(jobs[i], style: style),
          const SizedBox(width: 40),
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: switch (marqueePen(i)) {
                MarqueePen.cobalt => tk.cobalt,
                MarqueePen.coral => tk.coral,
                MarqueePen.mint => tk.mint,
              },
            ),
          ),
          const SizedBox(width: 40),
        ],
      ],
    );

    return ExcludeSemantics(
      child: MouseRegion(
        onEnter: (_) => _paused = true,
        onExit: (_) => _paused = false,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            border: Border.symmetric(horizontal: BorderSide(color: tk.rule)),
          ),
          child: ClipRect(
            child: SizedBox(
              height: 26,
              child: OverflowBox(
                alignment: Alignment.centerLeft,
                minWidth: 0,
                maxWidth: double.infinity,
                child: ValueListenableBuilder<double>(
                  valueListenable: _offset,
                  builder: (context, x, child) => Transform.translate(offset: Offset(-x, 0), child: child),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      copy(key: _copy),
                      copy(),
                      copy(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
