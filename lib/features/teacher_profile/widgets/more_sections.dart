import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/teacher_profile_cubit.dart';
import 'teacher_parts.dart';

/// Plan and billing. There is no billing yet, so this says so and lists what will be here:
/// no plan, price or invoice is shown that does not exist.
class TeacherBillingSection extends StatelessWidget {
  const TeacherBillingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tb = context.t.teacherProfile.billing;
    return SectionBox(
      title: tb.title,
      sub: tb.sub,
      child: NotConnectedBlock(icon: LucideIcons.creditCard, title: tb.soonTitle, body: tb.soonBody, points: tb.points),
    );
  }
}

/// School. Schools are not connected yet, so there is nothing to join or leave.
class TeacherSchoolSection extends StatelessWidget {
  const TeacherSchoolSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ts = context.t.teacherProfile.school;
    return SectionBox(
      title: ts.title,
      sub: ts.sub,
      child: NotConnectedBlock(icon: LucideIcons.building2, title: ts.soonTitle, body: ts.soonBody),
    );
  }
}

/// Sign-in and devices: who is signed in, a password link by email, the email address (changing
/// it is not available yet), and this browser with Sign out. Other devices are not listed yet.
class TeacherAccountSection extends StatelessWidget {
  const TeacherAccountSection({super.key, required this.email, required this.onSignOut});

  final String? email;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final t = context.t;
    final ta = t.teacherProfile.account;
    final link = context.select<TeacherProfileCubit, PasswordLink>((c) => c.state.passwordLink);
    final address = email ?? '';

    Future<void> sendLink() async {
      final cubit = context.read<TeacherProfileCubit>();
      await cubit.sendPasswordLink(address);
      if (!context.mounted) return;
      if (cubit.state.passwordLink == PasswordLink.sent) {
        TkToast.show(context, ta.passwordSent);
      } else if (cubit.state.passwordLink == PasswordLink.failed) {
        TkToast.show(context, ta.passwordError, icon: LucideIcons.circleAlert);
      }
    }

    return SectionBox(
      title: ta.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingRow(first: true, icon: LucideIcons.mail, title: ta.signedIn, help: address, control: const SizedBox.shrink()),
          SettingRow(
            icon: LucideIcons.keyRound,
            title: ta.password,
            help: ta.passwordHelp(email: address),
            control: TkButton(
              label: ta.passwordButton,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              busy: link == PasswordLink.sending,
              busyLabel: ta.passwordSending,
              onPressed: address.isEmpty ? null : sendLink,
            ),
          ),
          SettingRow(
            icon: LucideIcons.atSign,
            title: ta.email,
            help: ta.emailHelp,
            control: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TkSoonPill(label: t.teacherProfile.page.soon),
                const SizedBox(width: 10),
                TkButton(label: ta.changeEmail, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: null),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            ta.devices,
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: LayoutBuilder(
              builder: (context, c) {
                final name = Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.monitor, size: 18, color: tk.inkMuted),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(ta.thisDevice, style: TkType.sans(fontSize: 14, color: tk.ink)),
                    ),
                  ],
                );
                final signOut = TkButton(label: ta.signOut, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onSignOut);
                if (c.maxWidth < 460) {
                  return Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      name,
                      TkPill(label: ta.thisDevicePill),
                      signOut,
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: name),
                    TkPill(label: ta.thisDevicePill),
                    const SizedBox(width: 10),
                    signOut,
                  ],
                );
              },
            ),
          ),
          Text(ta.otherDevices, style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
        ],
      ),
    );
  }
}

/// Your data: download everything Tarklo holds about the teacher as one file. Deleting an
/// account is not available yet.
class TeacherDataSection extends StatelessWidget {
  const TeacherDataSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final t = context.t;
    final td = t.teacherProfile.data;
    final s = context.select<TeacherProfileCubit, ({bool busy, bool done, String? error})>((c) => (busy: c.state.exporting, done: c.state.exportDone, error: c.state.exportError));
    return SectionBox(
      title: td.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingRow(
            first: true,
            icon: LucideIcons.download,
            title: td.download,
            help: td.downloadHelp,
            control: TkButton(
              label: td.downloadButton,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              busy: s.busy,
              busyLabel: td.downloading,
              success: s.done,
              successLabel: td.downloaded,
              onPressed: () => context.read<TeacherProfileCubit>().exportData(),
            ),
          ),
          if (s.error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(s.error!, style: TkType.sans(fontSize: 13, color: tk.danger)),
                  ),
                ],
              ),
            ),
          SettingRow(
            icon: LucideIcons.trash2,
            title: td.delete,
            help: td.deleteHelp,
            control: TkSoonPill(label: t.teacherProfile.page.soon),
          ),
        ],
      ),
    );
  }
}
