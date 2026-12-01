import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../ui/ui.dart';
import '../state/today_copy.dart';

/// A calm section card: raised paper, a hairline, a heading and an optional link on the right.
class TodayBox extends StatelessWidget {
  const TodayBox({super.key, required this.title, required this.child, this.linkLabel, this.linkTo});

  final String title;
  final Widget child;
  final String? linkLabel;
  final String? linkTo;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Both can give way, so a longer word in another language never pushes the row wide.
              Flexible(
                child: Text(
                  title,
                  style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
              if (linkLabel != null && linkTo != null)
                Flexible(
                  child: TkLink(label: linkLabel!, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: () => context.go(linkTo!)),
                ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// The class's subject icon on its soft pen tint.
class SubjectBadge extends StatelessWidget {
  const SubjectBadge({super.key, required this.classId, required this.subject, this.size = 40});

  final int classId;
  final String subject;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final tone = classTone(classId);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tone.soft(tk), borderRadius: BorderRadius.circular(size * .3)),
      child: Icon(subjectIcon(subject), size: 18, color: tone.ink(tk)),
    );
  }
}

/// A quiet empty line inside a section: an icon and a sentence.
class TodayEmpty extends StatelessWidget {
  const TodayEmpty({super.key, required this.text, this.icon = LucideIcons.check});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: tk.mintInk),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
          ),
        ],
      ),
    );
  }
}

/// A row that answers hover and focus with a sunk ground, for lists inside a section.
class TodayRow extends StatelessWidget {
  const TodayRow({super.key, required this.child, required this.onTap, required this.label, this.first = false});

  final Widget child;
  final VoidCallback onTap;
  final String label;
  final bool first;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: first ? null : Border(top: BorderSide(color: tk.rule)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: TkPressable(
          onTap: onTap,
          semanticLabel: label,
          pressScale: .99,
          focusRadius: TkSize.radiusMd,
          builder: (context, s) => AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            curve: TkMotion.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : Colors.transparent, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
            child: child,
          ),
        ),
      ),
    );
  }
}
