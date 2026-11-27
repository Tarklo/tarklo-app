// Account: this device (other signed-in devices aren't listed yet), Download my data, and
// Sign out.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/profile_cubit.dart';
import 'profile_parts.dart';

class AccountSection extends StatelessWidget {
  const AccountSection({super.key, required this.onSignOut, this.email});

  final VoidCallback? onSignOut;
  final String? email;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = context.watch<ProfileCubit>().state;
    Widget row({required IconData icon, required String title, required String help, required Widget action}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 10,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(icon, size: 18, color: tk.inkMuted),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
                      ),
                      const SizedBox(height: 2),
                      Text(help, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          action,
        ],
      ),
    );

    return SectionBox(
      title: 'Account',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          row(
            icon: LucideIcons.monitor,
            title: 'Signed in on this device',
            help: '${email == null || email!.isEmpty ? '' : '$email. '}Signed-in devices aren’t listed yet.',
            action: TkButton(label: 'Sign out', icon: LucideIcons.logOut, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onSignOut),
          ),
          const RowRule(),
          row(
            icon: LucideIcons.download,
            title: 'Download my data',
            help: s.exportedTo != null ? 'Saved to ${s.exportedTo}.' : 'Your profile, settings, classes, answers, doubts and Pilo chats as a JSON file.',
            action: TkButton(
              label: 'Download my data',
              icon: LucideIcons.download,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              busy: s.exporting,
              busyLabel: 'Preparing…',
              success: s.exportDone,
              successLabel: 'Downloaded',
              onPressed: context.read<ProfileCubit>().exportData,
            ),
          ),
          if (s.exportError != null)
            TkShake(
              trigger: s.exportError,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(s.exportError!, style: TkType.sans(fontSize: 13, color: tk.danger)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
