import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

const piloReplyNotConnected = "Pilo isn't connected yet, so it can't reply. Your message is saved here. If you're stuck now, ask your teacher from Doubts.";
const piloPhotoNotConnected = "Pilo reads photos of your working once it's connected. For now, type where you got stuck, or ask your teacher from Doubts.";
const piloVoiceNotConnected = "Talking to Pilo works once Pilo is connected. For now, type your question, or ask your teacher from Doubts.";

/// A column of the Pilo tab: raised paper, a rule hairline, 24px corners.
class PiloPanel extends StatelessWidget {
  const PiloPanel({super.key, required this.child, this.padding = EdgeInsets.zero});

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

/// An inline error that opens under what failed, with an optional action. Never a toast.
class PiloInlineError extends StatelessWidget {
  const PiloInlineError({super.key, required this.message, this.actionLabel, this.onAction});

  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = message;
    final child = m == null
        ? const SizedBox(width: double.infinity)
        : Padding(
            padding: const EdgeInsets.only(top: 8),
            child: TkShake(
              trigger: m,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(m, style: TkType.sans(fontSize: 13, color: tk.danger)),
                  ),
                  if (actionLabel != null && onAction != null) ...[const SizedBox(width: 8), TkLink(label: actionLabel!, onPressed: onAction, fontSize: 13)],
                ],
              ),
            ),
          );
    if (TkMotion.reduced(context)) return child;
    return AnimatedSize(duration: TkMotion.field, curve: TkMotion.easeOut, alignment: Alignment.topLeft, child: child);
  }
}

/// A small section heading inside a side panel.
class PiloHeading extends StatelessWidget {
  const PiloHeading(this.text, {super.key, this.sub});

  final String text;
  final String? sub;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
        ),
        if (sub != null) ...[const SizedBox(height: 2), Text(sub!, style: TkType.sans(fontSize: 13, color: tk.inkMuted))],
      ],
    );
  }
}
