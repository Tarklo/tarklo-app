// The marigold Zuro block. Its line comes from the report data, or from Zuro's read of it when
// [ZuroBlock.read] is given. Its button asks Zuro for a practice set, which Zuro builds in the
// background; the block shows Zuro's answer and a link to the chat where the set will land.

import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/report_zuro.dart';

class ZuroBlock extends StatefulWidget {
  const ZuroBlock({super.key, required this.overline, required this.text, this.actionLabel, this.actionEnabled = true, this.resetKey, this.read, this.readingText, this.onAction});

  final String overline;

  /// The line from the report data; shown until Zuro's read arrives, or when it can't.
  final String text;

  /// The button's words; "Make a practice set" when null.
  final String? actionLabel;
  final bool actionEnabled;

  /// When this changes (another chapter, another student) the block starts over.
  final Object? resetKey;

  /// Zuro's read of the report, loaded when the block appears.
  final Future<ZuroRead> Function()? read;

  /// The line while the read loads ("Zuro is reading Myra's report…").
  final String? readingText;

  /// What the button does. Without it the button is off.
  final Future<ZuroAsk> Function()? onAction;

  @override
  State<ZuroBlock> createState() => _ZuroBlockState();
}

class _ZuroBlockState extends State<ZuroBlock> {
  int _run = 0;
  bool _reading = false;
  ZuroRead? _read;
  ZuroFailure? _readFailed;
  bool _asking = false;
  ZuroAsk? _ask;
  ZuroFailure? _askFailed;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant ZuroBlock old) {
    super.didUpdateWidget(old);
    if (old.resetKey != widget.resetKey) {
      _run++;
      _asking = false;
      _ask = null;
      _askFailed = null;
      _read = null;
      _readFailed = null;
      _load();
    }
  }

  Future<void> _load() async {
    final read = widget.read;
    if (read == null) return;
    final run = ++_run;
    setState(() => (_reading = true, _readFailed = null));
    try {
      final r = await read();
      if (mounted && run == _run) setState(() => (_read = r, _reading = false));
    } on ZuroFailure catch (e) {
      if (mounted && run == _run) setState(() => (_readFailed = e, _reading = false));
    }
  }

  Future<void> _act() async {
    final act = widget.onAction;
    if (act == null) return;
    final run = _run;
    setState(() => (_asking = true, _askFailed = null, _ask = null));
    try {
      final a = await act();
      if (mounted && run == _run) setState(() => (_ask = a, _asking = false));
    } on ZuroFailure catch (e) {
      if (mounted && run == _run) setState(() => (_askFailed = e, _asking = false));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.zuro;
    final busy = _reading || _asking;
    final read = _read;
    final mascot = Container(
      width: 62,
      height: 62,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
      child: ZuroMascot(state: busy ? MascotState.working : MascotState.ready, size: 50),
    );
    final line = _reading ? (widget.readingText ?? l.asking) : (read?.headline ?? widget.text);
    final failure = _askFailed ?? _readFailed;
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Swap(
          id: widget.overline,
          child: TkOverline(widget.overline, color: tk.onMarigoldMuted),
        ),
        const SizedBox(height: 2),
        _Swap(
          id: line,
          child: Text(
            line,
            style: TkType.sans(fontSize: 15, color: tk.onMarigold).copyWith(height: 22 / 15),
          ),
        ),
        if (read != null && !_reading && read.nextStep.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            l.nextStep(text: read.nextStep),
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.onMarigold).copyWith(height: 20 / 14),
          ),
        ],
        AnimatedSize(
          duration: TkMotion.of(context, TkMotion.field),
          curve: TkMotion.easeOut,
          alignment: Alignment.topCenter,
          child: _ask != null
              ? Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: ZuroAnswer(ask: _ask!),
                )
              : failure != null
              ? Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: ZuroNotConnected(compact: true, message: failure.unavailable ? l.unavailable : l.failed),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
    final button = TkButton(
      label: widget.actionLabel ?? l.action,
      icon: LucideIcons.filePlus,
      variant: TkButtonVariant.ink,
      busy: _asking,
      busyLabel: l.asking,
      onPressed: widget.actionEnabled && widget.onAction != null && !_asking ? _act : null,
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

/// Zuro's answer to a practice-set request, with the chat where the set will land.
class ZuroAnswer extends StatelessWidget {
  const ZuroAnswer({super.key, required this.ask});

  final ZuroAsk ask;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (ask.reply.isNotEmpty)
            Text(
              ask.reply,
              style: TkType.sans(fontSize: 14, color: tk.marigoldInk).copyWith(height: 20 / 14),
            ),
          const SizedBox(height: 6),
          TkLink(label: context.t.reports.zuro.openChat, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: () => GoRouter.maybeOf(context)?.go('/zuro?chat=${ask.chatId}')),
        ],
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
