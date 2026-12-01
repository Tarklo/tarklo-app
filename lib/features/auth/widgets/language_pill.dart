import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import 'package:tarklo/i18n/app_locale.dart';
import 'auth_bits.dart';

/// The globe pill at the top right: languages in their own script, the English name
/// beside each. The menu is the kit's [TkMenu] (fade, rise, stagger, chevron turns).
class LanguagePill extends StatelessWidget {
  const LanguagePill({super.key, required this.lang, required this.onChanged, this.compact = false});

  final AppLocale lang;
  final ValueChanged<AppLocale> onChanged;

  /// Phones: the globe and chevron only.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final t = lang.strings;
    return TkMenu(
      width: 240,
      items: [for (final l in AppLocale.values) TkMenuItem(label: l.native, trailing: l.english, checked: l == lang, onTap: () => onChanged(l))],
      builder: (context, open, isOpen) => TkPressable(
        onTap: open,
        semanticLabel: '${t.auth.a11y.language}: ${lang.native}',
        pressScale: .98,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: compact ? 11 : 14),
          decoration: BoxDecoration(
            color: s.hovered || isOpen ? tk.paperSunk : tk.paperRaised,
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: tk.ruleStrong),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.globe, size: 18, color: tk.ink),
              if (!compact) ...[
                const SizedBox(width: 8),
                AnimatedSize(
                  duration: sizeDuration(context, const Duration(milliseconds: 200)),
                  curve: TkMotion.easeOut,
                  child: SwapText(
                    lang.native,
                    style: lang.script(TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink)),
                    maxLines: 1,
                  ),
                ),
              ],
              const SizedBox(width: 8),
              AnimatedRotation(
                turns: isOpen ? .5 : 0,
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                curve: TkMotion.easeOut,
                child: Icon(LucideIcons.chevronDown, size: 16, color: tk.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
