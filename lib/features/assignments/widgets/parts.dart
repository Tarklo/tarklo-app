// Small pieces shared by the New assignment steps.

import 'dart:async';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

/// A step's Bricolage heading and the muted lead under it.
class StepHeading extends StatelessWidget {
  const StepHeading({super.key, required this.title, required this.lead});

  final String title;
  final String lead;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TkType.display(fontSize: 28, color: tk.ink).copyWith(height: 1.15)),
          const SizedBox(height: 6),
          Text(lead, style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
        ],
      ),
    );
  }
}

/// [d] for an [AnimatedSize], or 1 ms with reduced motion: a zero duration makes
/// AnimatedSize re-dirty itself during layout.
Duration sizeDuration(BuildContext context, Duration d) => TkMotion.reduced(context) ? const Duration(milliseconds: 1) : d;

/// An inline error under its field: opens from 0 height, then fades in.
class InlineError extends StatelessWidget {
  const InlineError({super.key, required this.message, this.top = 12});

  /// Null hides it.
  final String? message;
  final double top;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = message;
    return AnimatedSize(
      duration: sizeDuration(context, const Duration(milliseconds: 200)),
      curve: TkMotion.easeOut,
      alignment: Alignment.topLeft,
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
        child: m == null
            ? const SizedBox(key: ValueKey('none'), width: double.infinity)
            : Padding(
                key: ValueKey(m),
                padding: EdgeInsets.only(top: top),
                child: Semantics(
                  liveRegion: true,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(m, style: TkType.sans(fontSize: 14, color: tk.danger)),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

/// A muted line with an info icon.
class TipLine extends StatelessWidget {
  const TipLine(this.text, {super.key, this.icon = LucideIcons.info});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 15, color: tk.inkMuted),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(text, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
        ),
      ],
    );
  }
}

/// Fades a child in while it rises [offset] px, after [delay]. Runs once per mount.
class Rise extends StatefulWidget {
  const Rise({super.key, required this.child, this.delay = Duration.zero, this.offset = 12, this.dx = 0, this.duration = const Duration(milliseconds: 320), this.animate = true});

  final Widget child;

  /// False shows the child at rest straight away (rows that were already there).
  final bool animate;
  final Duration delay;
  final double offset;

  /// Horizontal start offset instead of (or as well as) the rise.
  final double dx;
  final Duration duration;

  @override
  State<Rise> createState() => _RiseState();
}

class _RiseState extends State<Rise> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration);
  Timer? _timer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (!widget.animate || TkMotion.reduced(context)) {
      _c.value = 1;
    } else if (widget.delay == Duration.zero) {
      _c.forward();
    } else {
      _timer = Timer(widget.delay, () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = CurvedAnimation(parent: _c, curve: TkMotion.easeOut);
    return AnimatedBuilder(
      animation: a,
      builder: (context, child) => Opacity(
        opacity: a.value,
        child: Transform.translate(offset: Offset(widget.dx * (1 - a.value), widget.offset * (1 - a.value)), child: child),
      ),
      child: widget.child,
    );
  }
}

/// The square tick box on pickable rows. The tick pops in on a spring.
class TickBox extends StatelessWidget {
  const TickBox({super.key, required this.checked, this.round = false, this.size = 22});

  final bool checked;

  /// The round tick in a class card's corner.
  final bool round;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return AnimatedContainer(
      duration: TkMotion.of(context, TkMotion.hover),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: checked ? tk.cobalt : (round ? Colors.transparent : tk.paperRaised),
        borderRadius: BorderRadius.circular(round ? size : 7),
        border: Border.all(color: checked ? tk.cobalt : tk.ruleStrong, width: 1.5),
      ),
      alignment: Alignment.center,
      child: AnimatedScale(
        scale: checked ? 1 : .5,
        duration: TkMotion.of(context, const Duration(milliseconds: 220)),
        curve: TkMotion.spring,
        child: AnimatedOpacity(
          opacity: checked ? 1 : 0,
          duration: TkMotion.of(context, TkMotion.hover),
          child: Icon(LucideIcons.check, size: size * .62, color: tk.onCobalt),
        ),
      ),
    );
  }
}

/// A filter chip like [TkChoiceChip] whose label ellipsises instead of overflowing
/// (bank names and past assignment titles can be long on a phone).
class FilterChoice extends StatelessWidget {
  const FilterChoice({super.key, required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        transform: Matrix4.translationValues(0, s.hovered && !selected ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? tk.cobaltSoft : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: selected ? tk.cobalt : (s.hovered ? tk.ruleStrong : tk.rule), width: 1.5),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TkType.sans(fontSize: 14, fontWeight: selected ? FontWeight.w600 : FontWeight.w500, color: selected ? tk.cobalt : tk.ink),
        ),
      ),
    );
  }
}

/// A list that scrolls inside its card once it is taller than [maxHeight].
class CappedList extends StatelessWidget {
  const CappedList({super.key, required this.itemCount, required this.itemBuilder, this.maxHeight = 470, this.gap = 8});

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double maxHeight;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: ListView.separated(
        shrinkWrap: true,
        padding: const EdgeInsets.all(3),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(height: gap),
        itemBuilder: itemBuilder,
      ),
    );
  }
}

/// A count line ("3 questions") with its number set in [mono]: [line] says the count with the
/// number left out (see `questionsLine`), [number] goes where the language puts it.
List<InlineSpan> countSpans(String Function(String value) line, String number, TextStyle mono) {
  final (before, after) = around(line);
  return [if (before.isNotEmpty) TextSpan(text: before), TextSpan(text: number, style: mono), if (after.isNotEmpty) TextSpan(text: after)];
}

/// The icon beside an assignment kind.
IconData kindIcon(AssignmentKind kind) => switch (kind) {
  AssignmentKind.practice => LucideIcons.pencilLine,
  AssignmentKind.worksheet => LucideIcons.fileText,
  AssignmentKind.test => LucideIcons.clipboardCheck,
  AssignmentKind.quiz => LucideIcons.timer,
  AssignmentKind.practiceSet => LucideIcons.listChecks,
};
