import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/constants/app_constants.dart';
import 'package:tarklo/ui/ui.dart';

import 'card_scope.dart';

/// A note for the hackathon judges above the sign-in form: ready-made demo accounts to skip
/// the sign-up, or the form below to start from scratch. It speaks the language the sign-in
/// screen is in. Shown only when [AppConstants.showJudgeBanner] is on.
class JudgeBanner extends StatefulWidget {
  const JudgeBanner({super.key, required this.c});

  final CardScope c;

  @override
  State<JudgeBanner> createState() => _JudgeBannerState();
}

class _JudgeBannerState extends State<JudgeBanner> {
  /// Which button was pressed, so only that one shows the spinner.
  String? _who;

  void _go(String email) {
    setState(() => _who = email);
    widget.c.actions.signInAs(email, AppConstants.demoPassword);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = widget.c.t.auth.judges;
    final busy = widget.c.s.busy != null;
    Widget button(String label, String email, IconData icon) {
      final mine = busy && _who == email;
      return TkButton(
        label: label,
        icon: icon,
        variant: TkButtonVariant.outline,
        size: TkButtonSize.sm,
        expand: true,
        busy: mine,
        busyLabel: l.signingIn,
        onPressed: busy ? null : () => _go(email),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: tk.cobaltSoft, borderRadius: BorderRadius.circular(TkSize.radiusLg)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(LucideIcons.gavel, size: 16, color: tk.cobalt),
              const SizedBox(width: 8),
              Text(
                l.welcome,
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l.body,
            style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 20 / 13),
          ),
          const SizedBox(height: 12),
          // Side by side when there is room, stacked on a phone.
          LayoutBuilder(
            builder: (context, box) {
              final meera = button(l.asMeera, AppConstants.demoTeacherEmail, LucideIcons.presentation);
              final aarav = button(l.asAarav, AppConstants.demoStudentEmail, LucideIcons.graduationCap);
              if (box.maxWidth < 380) {
                return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [meera, const SizedBox(height: 8), aarav]);
              }
              return Row(
                children: [
                  Expanded(child: meera),
                  const SizedBox(width: 8),
                  Expanded(child: aarav),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          Text(l.note, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
        ],
      ),
    );
  }
}
