import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/zuro_cubit.dart';

/// For [AnimatedSize]: [d], or 1 ms with reduced motion. A zero duration makes
/// RenderAnimatedSize re-dirty itself during layout and throw.
Duration sizeDuration(BuildContext context, Duration d) => TkMotion.reduced(context) ? const Duration(milliseconds: 1) : d;

/// The icon for a context chip: class, student, assignment or document.
IconData chipIcon(ContextChipKind kind) => switch (kind) {
  ContextChipKind.classroom => LucideIcons.usersRound,
  ContextChipKind.student => LucideIcons.userRound,
  ContextChipKind.assignment => LucideIcons.clipboardList,
  ContextChipKind.document => LucideIcons.fileText,
};

/// Removes a chip from the open chat and offers Undo.
Future<void> removeChipWithUndo(BuildContext context, ContextChip chip) async {
  final cubit = context.read<ZuroCubit>();
  final index = await cubit.removeContext(chip);
  if (index < 0 || !context.mounted) return;
  TkToast.undo(context, context.t.zuro.context.removed(label: chip.label), () => cubit.restoreContext(chip, index));
}

/// Zuro as a chat avatar: the ready mascot, still, on a marigold disc (no loop, so a long
/// thread stays calm; the header carries the live mascot).
class ZuroAvatar extends StatelessWidget {
  const ZuroAvatar({super.key, this.size = 32});

  final double size;

  @override
  Widget build(BuildContext context) {
    final evening = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * .1),
      decoration: BoxDecoration(color: context.tk.marigold, shape: BoxShape.circle),
      child: SvgPicture.asset(TkMascots.zuro(ZuroMood.ready, evening: evening), excludeFromSemantics: true),
    );
  }
}

/// One of the three panes: raised paper, a rule hairline and a 24px radius.
class ZuroPanel extends StatelessWidget {
  const ZuroPanel({super.key, required this.child, this.padding = EdgeInsets.zero});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: padding,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: child,
    );
  }
}

/// A failed action, said inline: what happened and what to do next. Opens with a height animation.
class ZuroInlineError extends StatelessWidget {
  const ZuroInlineError({super.key, required this.message, this.actionLabel, this.onAction, this.onDismiss});

  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = message;
    return AnimatedSize(
      duration: sizeDuration(context, TkMotion.field),
      curve: TkMotion.easeOut,
      alignment: Alignment.topLeft,
      child: m == null
          ? const SizedBox(width: double.infinity)
          : TkShake(
              trigger: m,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(m, style: TkType.sans(fontSize: 13, color: tk.danger)),
                          if (actionLabel != null) TkLink(label: actionLabel!, onPressed: onAction, fontSize: 13),
                        ],
                      ),
                    ),
                    if (onDismiss != null) TkIconButton(icon: LucideIcons.x, label: context.t.zuro.context.dismiss, size: 24, onPressed: onDismiss),
                  ],
                ),
              ),
            ),
    );
  }
}

/// Appears once: fades in while rising [offset] px (or sliding from the left with [fromLeft]).
/// With [animate] false it shows at once (rows already seen, reduced motion).
class ZuroAppear extends StatefulWidget {
  const ZuroAppear({
    super.key,
    required this.child,
    this.animate = true,
    this.delay = Duration.zero,
    this.offset = 12,
    this.fromLeft = false,
    this.duration = const Duration(milliseconds: 320),
  });

  final Widget child;
  final bool animate;
  final Duration delay;
  final double offset;
  final bool fromLeft;
  final Duration duration;

  @override
  State<ZuroAppear> createState() => _ZuroAppearState();
}

class _ZuroAppearState extends State<ZuroAppear> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration);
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
      Future.delayed(widget.delay, () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = CurvedAnimation(parent: _c, curve: TkMotion.easeOut);
    return AnimatedBuilder(
      animation: a,
      builder: (context, child) {
        final d = widget.offset * (1 - a.value);
        return Opacity(
          opacity: a.value,
          child: Transform.translate(offset: widget.fromLeft ? Offset(-d, 0) : Offset(0, d), child: child),
        );
      },
      child: widget.child,
    );
  }
}
