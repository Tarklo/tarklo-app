// Small parts shared by the student Classes widgets. Kept in this folder so the screen doesn't
// reach into the teacher's Classes feature.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';

/// The subject's icon in its pen: the soft tint with the matching ink.
class SubjectIcon extends StatelessWidget {
  const SubjectIcon({super.key, required this.subject, this.size = 46});

  final String subject;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final look = subjectLook(subject);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: look.tone.soft(tk), borderRadius: BorderRadius.circular(size * .3)),
      child: Icon(look.icon, size: size * .42, color: look.tone.ink(tk)),
    );
  }
}

/// A raised paper box with a hairline (the wireframe's `.box`).
class PaperBox extends StatelessWidget {
  const PaperBox({super.key, required this.child, this.padding = const EdgeInsets.fromLTRB(20, 18, 20, 18)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusLg),
        border: Border.all(color: tk.rule),
      ),
      child: child,
    );
  }
}

/// A box heading ("Coming up", "Classmates 14").
class BoxHeading extends StatelessWidget {
  const BoxHeading(this.text, {super.key, this.count, this.size = 16});

  final String text;
  final int? count;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: TkType.sans(fontSize: size, fontWeight: FontWeight.w600, color: tk.ink),
          ),
        ),
        if (count != null) Text('$count', style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
      ],
    );
  }
}

/// A change that didn't go through: danger icon, the message, and a close button.
class InlineNotice extends StatelessWidget {
  const InlineNotice({super.key, required this.message, this.onDismiss});

  final String message;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkShake(
      trigger: message,
      child: Container(
        padding: EdgeInsets.fromLTRB(14, 8, onDismiss == null ? 14 : 6, 8),
        decoration: BoxDecoration(color: tk.dangerSoft, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
        child: Row(
          children: [
            Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
            const SizedBox(width: 10),
            Expanded(
              child: Text(message, style: TkType.sans(fontSize: 14, color: tk.ink)),
            ),
            if (onDismiss != null) TkIconButton(icon: LucideIcons.x, label: context.t.student.classes.header.dismiss, size: 30, onPressed: onDismiss),
          ],
        ),
      ),
    );
  }
}

/// An inline error line under a field or row: icon plus the message.
class ErrorLine extends StatelessWidget {
  const ErrorLine(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(message, style: TkType.sans(fontSize: 13, color: tk.danger)),
        ),
      ],
    );
  }
}

/// [AnimatedSize] that steps aside under reduced motion.
class SmoothSize extends StatelessWidget {
  const SmoothSize({super.key, required this.child, this.duration = TkMotion.field, this.alignment = Alignment.topCenter});

  final Widget child;
  final Duration duration;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    if (TkMotion.reduced(context)) return child;
    return AnimatedSize(duration: duration, curve: TkMotion.easeOut, alignment: alignment, child: child);
  }
}

/// Opens with height, then fades in; closes the other way. [child] null = nothing.
class Reveal extends StatelessWidget {
  const Reveal({super.key, required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SmoothSize(
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
        child: child ?? const SizedBox(width: double.infinity),
      ),
    );
  }
}

/// Cross-fades between panels with a small rise (tab switches, the join steps).
class PanelSwitcher extends StatelessWidget {
  const PanelSwitcher({super.key, required this.child, this.rise = 8, this.duration = const Duration(milliseconds: 260)});

  /// Give the child a key that changes when the panel should switch.
  final Widget child;
  final double rise;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: TkMotion.of(context, duration),
      reverseDuration: TkMotion.of(context, const Duration(milliseconds: 120)),
      switchInCurve: TkMotion.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, c) => Transform.translate(offset: Offset(0, rise * (1 - animation.value)), child: c),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

/// Loading, error (with Try again) or empty for one tab's list; [loaded] otherwise.
Widget sectionBody({required bool loading, String? error, VoidCallback? onRetry, required bool empty, required Widget emptyState, required Widget Function() loaded}) {
  if (loading) return const TkLoading(padding: EdgeInsets.all(32));
  if (error != null) return TkErrorState(message: error, onRetry: onRetry, padding: const EdgeInsets.all(28));
  if (empty) return emptyState;
  return loaded();
}

/// A calm empty line for a tab: a muted icon, the title and what will fill it.
class QuietEmpty extends StatelessWidget {
  const QuietEmpty({super.key, required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: tk.inkMuted),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
            ),
            const SizedBox(height: 4),
            Text(
              body,
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 14, color: tk.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}
