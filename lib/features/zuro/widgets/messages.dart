import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../ui/ui.dart';
import '../state/zuro_cubit.dart';
import '../state/zuro_models.dart';
import 'result_cards.dart';
import 'zuro_bits.dart';

/// The widest a message gets: 88% of the thread, at most 640px.
double _maxWidth(BuildContext context, double available) => math.min(640, available * .88);

/// The teacher's message, on the right in an ink bubble. Says when it's still sending,
/// didn't send (with Try again) or was stopped.
class TeacherBubble extends StatelessWidget {
  const TeacherBubble({super.key, required this.item, required this.available});

  final TeacherItem item;
  final double available;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: _maxWidth(context, available)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            AnimatedOpacity(
              opacity: item.status == SendStatus.sending ? .7 : 1,
              duration: TkMotion.of(context, TkMotion.hover),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
                decoration: BoxDecoration(
                  color: tk.ink,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(6),
                  ),
                ),
                child: SelectableText(
                  item.text,
                  style: TkType.sans(fontSize: 15, color: tk.paper).copyWith(height: 22 / 15),
                ),
              ),
            ),
            switch (item.status) {
              SendStatus.sending => _status(context, 'Sending…', spinner: true),
              SendStatus.stopped => _status(context, 'Stopped. Zuro won’t answer this one.'),
              SendStatus.failed => Padding(
                padding: const EdgeInsets.only(top: 4),
                child: ZuroInlineError(message: item.error ?? sendError, actionLabel: 'Try again', onAction: () => context.read<ZuroCubit>().retrySend(item.key)),
              ),
              SendStatus.sent => const SizedBox.shrink(),
            },
          ],
        ),
      ),
    );
  }

  Widget _status(BuildContext context, String text, {bool spinner = false}) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(top: 5, right: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (spinner) ...[SizedBox(width: 11, height: 11, child: CircularProgressIndicator(strokeWidth: 1.5, color: tk.inkMuted)), const SizedBox(width: 6)],
          Text(text, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
        ],
      ),
    );
  }
}

/// Zuro's lines: avatar on the left, then the avatar's body.
class _ZuroRow extends StatelessWidget {
  const _ZuroRow({required this.available, required this.child});

  final double available;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: _maxWidth(context, available)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ZuroAvatar(),
            const SizedBox(width: 10),
            Flexible(child: child),
          ],
        ),
      ),
    );
  }
}

/// A saved answer from Zuro: "How Zuro did it", the text, a result card and source chips.
/// Copy and Try again show on hover or focus.
class ZuroBubble extends StatefulWidget {
  const ZuroBubble({super.key, required this.message, required this.available, required this.onSource, this.alwaysShowActions = false});

  final ChatMessage message;
  final double available;
  final ValueChanged<String> onSource;
  final bool alwaysShowActions;

  @override
  State<ZuroBubble> createState() => _ZuroBubbleState();
}

class _ZuroBubbleState extends State<ZuroBubble> {
  bool _hover = false, _focus = false, _notice = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = widget.message;
    final paragraphs = m.text.split(RegExp(r'\n\s*\n')).map((p) => p.trim()).where((p) => p.isNotEmpty).toList();
    final docs = context.select((ZuroCubit c) => c.state.docs);
    final cubit = context.read<ZuroCubit>();
    return _ZuroRow(
      available: widget.available,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onFocusChange: (v) => setState(() => _focus = v),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (m.steps.isNotEmpty) ...[ZuroSteps(steps: m.steps), const SizedBox(height: 10)],
              for (final p in paragraphs)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SelectableText(
                    p,
                    style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 23 / 15),
                  ),
                ),
              if (m.card != null) ResultCard(card: m.card!, onUnavailable: cubit.zuroUnavailable),
              if (m.sources.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [for (final s in m.sources) _SourceChip(label: s, onTap: documentForSource(s, docs) == null ? null : () => widget.onSource(s))],
                  ),
                ),
              AnimatedOpacity(
                opacity: widget.alwaysShowActions || _hover || _focus ? 1 : 0,
                duration: TkMotion.of(context, TkMotion.hover),
                child: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TkIconButton(
                        icon: LucideIcons.copy,
                        label: 'Copy',
                        size: 30,
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: m.text));
                          TkToast.show(context, 'Copied');
                        },
                      ),
                      TkIconButton(
                        icon: LucideIcons.refreshCw,
                        label: 'Try again',
                        size: 30,
                        onPressed: () {
                          setState(() => _notice = true);
                          cubit.zuroUnavailable();
                        },
                      ),
                    ],
                  ),
                ),
              ),
              AnimatedSize(
                duration: sizeDuration(context, TkMotion.field),
                curve: TkMotion.easeOut,
                child: _notice ? const Padding(padding: EdgeInsets.only(top: 6), child: ZuroNotConnected(compact: true)) : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SourceChip extends StatelessWidget {
  const _SourceChip({required this.label, this.onTap});

  final String label;

  /// Points at one of the teacher's documents; null when it doesn't.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget chip(bool hovered) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.bookOpen, size: 13, color: hovered ? tk.ink : tk.inkMuted),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 12, color: hovered ? tk.ink : tk.inkMuted),
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return Semantics(label: 'Source: $label', child: chip(false));
    return TkPressable(onTap: onTap, semanticLabel: 'Source: $label. Show the document', builder: (context, s) => chip(s.hovered));
  }
}

/// "How Zuro did it · 3 steps": collapsed by default, opens with a height animation.
class ZuroSteps extends StatefulWidget {
  const ZuroSteps({super.key, required this.steps, this.initiallyOpen = false});

  final List<String> steps;
  final bool initiallyOpen;

  @override
  State<ZuroSteps> createState() => _ZuroStepsState();
}

class _ZuroStepsState extends State<ZuroSteps> {
  late bool _open = widget.initiallyOpen;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final n = widget.steps.length;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TkPressable(
            onTap: () => setState(() => _open = !_open),
            semanticLabel: _open ? 'Hide how Zuro did it' : 'Show how Zuro did it',
            pressScale: 1,
            focusRadius: 14,
            builder: (context, s) => AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              color: s.hovered ? tk.paperSunk : Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(LucideIcons.listChecks, size: 15, color: tk.inkMuted),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('How Zuro did it · ${tkCount(n, 'step', 'steps')}', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                  ),
                  AnimatedRotation(
                    turns: _open ? .5 : 0,
                    duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                    curve: TkMotion.easeOut,
                    child: Icon(LucideIcons.chevronDown, size: 15, color: tk.inkMuted),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: sizeDuration(context, TkMotion.field),
            curve: TkMotion.easeOut,
            alignment: Alignment.topCenter,
            child: !_open
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < n; i++)
                          ZuroAppear(
                            delay: Duration(milliseconds: 40 * i),
                            offset: 6,
                            duration: const Duration(milliseconds: 260),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: Icon(LucideIcons.check, size: 15, color: tk.mintInk),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(widget.steps[i], style: TkType.sans(fontSize: 13, color: tk.ink)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Zuro has no answer to give: the service isn't connected. Shown in the thread, never saved.
class NoticeBubble extends StatelessWidget {
  const NoticeBubble({super.key, required this.available});

  final double available;

  @override
  Widget build(BuildContext context) => _ZuroRow(available: available, child: const ZuroNotConnected());
}

/// Zuro is reading: three dots that rise in turn.
class TypingBubble extends StatefulWidget {
  const TypingBubble({super.key, required this.available});

  final double available;

  @override
  State<TypingBubble> createState() => _TypingBubbleState();
}

class _TypingBubbleState extends State<TypingBubble> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));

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
    return _ZuroRow(
      available: widget.available,
      child: Semantics(
        liveRegion: true,
        label: 'Zuro is reading your message',
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < 3; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  Builder(
                    builder: (context) {
                      // Each dot peaks 0.15 s after the one before (1 s loop).
                      final t = (_c.value - i * .15) % 1;
                      final up = t < .3 ? math.sin(t / .3 * math.pi) : 0.0;
                      return Transform.translate(
                        offset: Offset(0, -3 * up),
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: tk.inkMuted.withValues(alpha: .3 + .7 * up),
                            shape: BoxShape.circle,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
