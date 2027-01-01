// Small pieces the Progress panels share: the box, the inline save note, and a column row
// that stacks when narrow.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/progress_cubit.dart';

/// A calm panel: paper-raised, a rule hairline, a 17px heading with an optional muted note
/// (or control) on the right.
class ProgressBox extends StatelessWidget {
  const ProgressBox({super.key, required this.title, required this.child, this.trailing, this.leading});

  final String title;
  final Widget? leading;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusLg),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The note on the right may wrap (a longer language) but never takes more than half.
          LayoutBuilder(
            builder: (context, c) => Row(
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 8)],
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                  ),
                ),
                if (trailing != null) ...[
                  const SizedBox(width: 12),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: c.maxWidth * .5),
                    child: DefaultTextStyle.merge(
                      style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                      child: trailing!,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/// "Saving…", a mint "Saved" tick, or the inline error. Opens and closes with a height ease.
class SaveNote extends StatelessWidget {
  const SaveNote({super.key, required this.status, this.error});

  final SaveStatus status;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final Widget child = switch (status) {
      SaveStatus.idle => const SizedBox(key: ValueKey('idle'), width: double.infinity),
      SaveStatus.saving => Padding(
        key: const ValueKey('saving'),
        padding: const EdgeInsets.only(top: 6),
        child: Row(
          children: [
            SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 1.75, color: tk.inkMuted)),
            const SizedBox(width: 6),
            Text(context.t.student.progress.save.saving, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          ],
        ),
      ),
      SaveStatus.saved => Padding(
        key: const ValueKey('saved'),
        padding: const EdgeInsets.only(top: 6),
        child: Row(
          children: [
            Icon(LucideIcons.check, size: 15, color: tk.mintInk),
            const SizedBox(width: 6),
            Text(
              context.t.student.progress.save.saved,
              style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: tk.mintInk),
            ),
          ],
        ),
      ),
      SaveStatus.failed => TkShake(
        key: const ValueKey('failed'),
        trigger: error,
        child: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
              const SizedBox(width: 6),
              Expanded(
                child: Text(error ?? context.t.student.progress.save.failed, style: TkType.sans(fontSize: 13, color: tk.danger)),
              ),
            ],
          ),
        ),
      ),
    };
    final switcher = AnimatedSwitcher(duration: TkMotion.of(context, const Duration(milliseconds: 200)), child: child);
    if (TkMotion.reduced(context)) return switcher;
    return AnimatedSize(duration: const Duration(milliseconds: 220), curve: TkMotion.easeOut, alignment: Alignment.topLeft, child: switcher);
  }
}

/// Lays [children] out in columns of equal width; below [minEach] per column they wrap into
/// fewer columns, down to one.
class ProgressColumns extends StatelessWidget {
  const ProgressColumns({super.key, required this.children, this.gap = 16, this.minEach = 300, this.maxColumns});

  final List<Widget> children;
  final double gap;
  final double minEach;
  final int? maxColumns;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        var cols = ((c.maxWidth + gap) / (minEach + gap)).floor().clamp(1, maxColumns ?? children.length);
        if (cols > children.length) cols = children.length;
        final rows = <Widget>[];
        for (var i = 0; i < children.length; i += cols) {
          final slice = children.sublist(i, (i + cols).clamp(0, children.length));
          rows.add(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var j = 0; j < cols; j++) ...[if (j > 0) SizedBox(width: gap), Expanded(child: j < slice.length ? slice[j] : const SizedBox())],
              ],
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[if (i > 0) SizedBox(height: gap), rows[i]],
          ],
        );
      },
    );
  }
}

/// A small cobalt text action with an optional leading widget (the Doodle spark).
class ProgressLink extends StatelessWidget {
  const ProgressLink({super.key, required this.label, required this.onTap, this.leading, this.trailingIcon});

  final String label;
  final VoidCallback onTap;
  final Widget? leading;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      focusRadius: TkSize.radiusXs,
      builder: (context, s) {
        final c = s.hovered ? tk.actionInkStrong : tk.actionInk;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 5)],
              Flexible(
                child: Text(
                  label,
                  style: TkType.sans(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: c,
                  ).copyWith(decoration: s.hovered ? TextDecoration.underline : TextDecoration.none, decorationColor: c),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 4),
                AnimatedSlide(
                  offset: Offset(s.hovered ? .2 : 0, 0),
                  duration: TkMotion.of(context, TkMotion.hover),
                  child: Icon(trailingIcon, size: 14, color: c),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
