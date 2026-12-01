import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';

/// The class's coloured header in its subject's pen: the class, the teacher, the code, and a
/// More menu with mute and leave.
class ClassHeader extends StatelessWidget {
  const ClassHeader({super.key, required this.klass, required this.onToggleMute, required this.onLeave});

  final ClassSummary klass;
  final VoidCallback onToggleMute;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (bg, fg) = subjectLook(klass.subject).tone.fill(tk);
    final title = classTitle(klass.name, klass.subject);
    final phone = MediaQuery.sizeOf(context).width < 720;
    final teacher = teacherOf(klass);
    final l = context.t.student.classes.header;
    final (beforeCode, afterCode) = around((v) => l.code(code: v));
    final sub = TkType.sans(fontSize: 14, color: fg.withValues(alpha: .85));
    return Container(
      padding: EdgeInsets.fromLTRB(phone ? 18 : 24, phone ? 18 : 22, phone ? 12 : 16, phone ? 18 : 22),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(TkSize.radiusLg)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TkType.display(fontSize: phone ? 26 : 32, color: fg).copyWith(height: 1.1),
                ),
                const SizedBox(height: 4),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          if (teacher.isNotEmpty) TextSpan(text: teacher),
                          if (teacher.isNotEmpty && klass.joinCode.isNotEmpty) const TextSpan(text: ' · '),
                          if (klass.joinCode.isNotEmpty) ...[
                            if (beforeCode.isNotEmpty) TextSpan(text: beforeCode),
                            TextSpan(
                              text: klass.joinCode,
                              style: TkType.mono(fontSize: 14, color: fg),
                            ),
                            if (afterCode.isNotEmpty) TextSpan(text: afterCode),
                          ],
                        ],
                      ),
                      style: sub,
                    ),
                    if (klass.muted)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: fg.withValues(alpha: .14), borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(LucideIcons.bellOff, size: 13, color: fg),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                l.muted,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          TkMenu(
            width: 230,
            items: [
              klass.muted
                  ? TkMenuItem(label: l.unmute, icon: LucideIcons.bellRing, onTap: onToggleMute)
                  : TkMenuItem(label: l.mute, icon: LucideIcons.bellOff, onTap: onToggleMute),
              const TkMenuItem.divider(),
              TkMenuItem(label: l.leave, icon: LucideIcons.logOut, danger: true, onTap: onLeave),
            ],
            builder: (context, open, isOpen) => _OnFillIconButton(
              icon: LucideIcons.ellipsis,
              label: l.more(title: title),
              color: fg,
              active: isOpen,
              onPressed: open,
            ),
          ),
        ],
      ),
    );
  }
}

/// An icon button that sits on a pen fill: its ground is the fill's text colour at 15%.
class _OnFillIconButton extends StatelessWidget {
  const _OnFillIconButton({required this.icon, required this.label, required this.color, required this.onPressed, this.active = false});

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      waitDuration: const Duration(milliseconds: 600),
      child: TkPressable(
        onTap: onPressed,
        semanticLabel: label,
        pressScale: .92,
        focusRadius: 10,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          width: 36,
          height: 36,
          decoration: BoxDecoration(color: s.hovered || active ? color.withValues(alpha: .15) : Colors.transparent, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, size: 20, color: color),
        ),
      ),
    );
  }
}
