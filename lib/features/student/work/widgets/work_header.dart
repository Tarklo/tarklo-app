import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/draft_saver.dart';
import '../state/work_text.dart';

/// "Ms Iyer", or "your teacher" when the server has no name.
String teacherOf(StudentAssignment a, {bool capital = false}) => a.teacherName.trim().isNotEmpty ? a.teacherName.trim() : teacherFallback(capital: capital);

/// "Physics", falling back to the class name.
String subjectOf(StudentAssignment a) => a.classSubject.trim().isNotEmpty ? a.classSubject.trim() : a.className;

/// The work's title row: back to Homework, the title in Bricolage, a muted line, and [trailing].
class WorkHeader extends StatelessWidget {
  const WorkHeader({super.key, required this.title, required this.subtitle, this.trailing = const []});

  final String title;
  final String subtitle;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final narrow = MediaQuery.sizeOf(context).width < 760;
    final heading = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TkIconButton(icon: LucideIcons.arrowLeft, label: context.t.student.work.page.backToHomework, onPressed: () => context.go('/student/homework')),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TkType.display(fontSize: narrow ? 24 : 30, color: tk.ink).copyWith(height: 1.1),
              ),
              const SizedBox(height: 2),
              Text(subtitle, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
            ],
          ),
        ),
      ],
    );
    return TkEntrance(
      offset: -8,
      child: Padding(
        padding: const EdgeInsets.only(top: 6, bottom: 16),
        child: narrow || trailing.isEmpty
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  heading,
                  if (trailing.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(left: 44),
                      child: Wrap(spacing: 12, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: trailing),
                    ),
                  ],
                ],
              )
            : Row(
                children: [
                  Expanded(child: heading),
                  const SizedBox(width: 14),
                  for (var i = 0; i < trailing.length; i++) ...[if (i > 0) const SizedBox(width: 12), trailing[i]],
                ],
              ),
      ),
    );
  }
}

/// "Saving…" then "Saved"; a failed save says so and offers Try again.
class SaveIndicator extends StatelessWidget {
  const SaveIndicator({super.key, required this.status, required this.anySaved, this.onRetry});

  final SaveStatus status;

  /// Something has been saved before (show "Saved" while idle).
  final bool anySaved;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.save;
    final style = TkType.sans(fontSize: 13, color: tk.inkMuted);
    final Widget child = switch (status) {
      SaveStatus.saving => Row(
        key: const ValueKey('saving'),
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 13, height: 13, child: CircularProgressIndicator(strokeWidth: 2, color: tk.inkMuted)),
          const SizedBox(width: 6),
          Text(l.saving, style: style),
        ],
      ),
      SaveStatus.failed => Row(
        key: const ValueKey('failed'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.cloudOff, size: 15, color: tk.danger),
          const SizedBox(width: 6),
          Text(l.notSaved, style: style.copyWith(color: tk.danger)),
          if (onRetry != null) ...[const SizedBox(width: 8), TkLink(label: l.tryAgain, fontSize: 13, onPressed: onRetry)],
        ],
      ),
      _ when status == SaveStatus.saved || anySaved => Row(
        key: const ValueKey('saved'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.cloudCheck, size: 15, color: tk.mintInk),
          const SizedBox(width: 6),
          Text(l.saved, style: style),
        ],
      ),
      _ => const SizedBox.shrink(key: ValueKey('none')),
    };
    return Semantics(
      liveRegion: true,
      child: AnimatedSwitcher(duration: TkMotion.of(context, const Duration(milliseconds: 180)), child: child),
    );
  }
}

/// The calm Doodle line: on marigold-soft with a marigold-ink spark. [onTap] opens Doodle.
class DoodleChip extends StatelessWidget {
  const DoodleChip({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        transform: Matrix4.translationValues(0, s.hovered ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TkSpark(size: 15, color: tk.marigoldInk),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.marigoldInk),
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: 4),
              AnimatedSlide(
                offset: Offset(s.hovered ? .2 : 0, 0),
                duration: TkMotion.of(context, TkMotion.hover),
                child: Icon(LucideIcons.arrowRight, size: 15, color: tk.marigoldInk),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A white card with a hairline, the wireframe's `.box` (radius 24).
class WorkBox extends StatelessWidget {
  const WorkBox({super.key, required this.child, this.padding = const EdgeInsets.fromLTRB(20, 18, 20, 18), this.color});

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: color == null ? Border.all(color: tk.rule) : null,
      ),
      child: child,
    );
  }
}

/// Opens and closes its child's height (280ms). Under reduced motion it switches instantly: an
/// AnimatedSize with a zero duration can assert when its child changes mid-layout.
class RevealSize extends StatelessWidget {
  const RevealSize({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (TkMotion.reduced(context)) return child;
    return AnimatedSize(duration: TkMotion.field, curve: TkMotion.easeOut, alignment: Alignment.topCenter, child: child);
  }
}
