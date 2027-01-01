// Notifications (four switches and quiet hours) and Who sees what (the two privacy switches
// and a plain summary of what teachers, the student and classmates see).

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../profile_fields.dart';
import '../state/profile_cubit.dart';
import 'profile_parts.dart';

class NotificationsSection extends StatelessWidget {
  const NotificationsSection({super.key, required this.settings});

  final UserSettings settings;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.profile.notify;
    final n = settings.notifications;
    final fromSave = context.select<ProfileCubit, FieldSave>((c) => c.state.saveOf(ProfileField.quietFrom));
    final toSave = context.select<ProfileCubit, FieldSave>((c) => c.state.saveOf(ProfileField.quietTo));
    void time(ProfileField f, String v) {
      final cubit = context.read<ProfileCubit>();
      final cur = cubit.state.settings;
      final next = f == ProfileField.quietFrom ? cur.notifications.copyWith(quietFrom: v) : cur.notifications.copyWith(quietTo: v);
      cubit.save(f, cur.copyWith(notifications: next));
    }

    return SectionBox(
      title: f.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SavingSwitch(
            field: ProfileField.newHomework,
            label: f.newHomework,
            help: f.newHomeworkHelp,
            value: n.newHomework,
            apply: (s, v) => s.copyWith(notifications: s.notifications.copyWith(newHomework: v)),
          ),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.dueTomorrow,
            label: f.dueTomorrow,
            help: f.dueTomorrowHelp,
            value: n.dueTomorrow,
            apply: (s, v) => s.copyWith(notifications: s.notifications.copyWith(dueTomorrow: v)),
          ),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.marks,
            label: f.marks,
            help: f.marksHelp,
            value: n.marks,
            apply: (s, v) => s.copyWith(notifications: s.notifications.copyWith(marks: v)),
          ),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.doubtReplies,
            label: f.doubtReplies,
            help: f.doubtRepliesHelp,
            value: n.doubtReplies,
            apply: (s, v) => s.copyWith(notifications: s.notifications.copyWith(doubtReplies: v)),
          ),
          const RowRule(),
          const SizedBox(height: 10),
          Text(
            f.quiet,
            style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
          ),
          const SizedBox(height: 2),
          Text(f.quietHelp, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          const SizedBox(height: 10),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 8,
            children: [
              Text(f.from, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
              SizedBox(
                width: 120,
                child: SelectField(
                  label: f.quietFrom,
                  value: n.quietFrom,
                  choices: quietFromChoices(n.quietFrom),
                  mono: true,
                  width: 140,
                  onChanged: (v) => v == n.quietFrom ? null : time(ProfileField.quietFrom, v),
                ),
              ),
              Text(f.to, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
              SizedBox(
                width: 120,
                child: SelectField(
                  label: f.quietUntil,
                  value: n.quietTo,
                  choices: quietToChoices(n.quietTo),
                  mono: true,
                  width: 140,
                  onChanged: (v) => v == n.quietTo ? null : time(ProfileField.quietTo, v),
                ),
              ),
            ],
          ),
          SaveNote(save: fromSave.status != SaveStatus.idle ? fromSave : toSave),
        ],
      ),
    );
  }
}

class PrivacySection extends StatelessWidget {
  const PrivacySection({super.key, required this.settings});

  final UserSettings settings;

  @override
  Widget build(BuildContext context) {
    final p = settings.privacy;
    final f = context.t.student.profile.privacy;
    final l = context.t.student.profile.sees;
    final classmateName = settings.classmateName.trim().isNotEmpty ? settings.classmateName.trim() : suggestedClassmateName(settings.firstName, settings.lastName);
    final fullName = '${settings.firstName} ${settings.lastName}'.trim();
    return SectionBox(
      title: f.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SavingSwitch(
            field: ProfileField.teachersSeeDoodleChats,
            label: f.teacherChats,
            help: p.teachersSeeDoodleChats ? f.teacherChatsOn : f.teacherChatsOff,
            value: p.teachersSeeDoodleChats,
            apply: (s, v) => s.copyWith(privacy: s.privacy.copyWith(teachersSeeDoodleChats: v)),
          ),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.classmatesSeeFullName,
            label: f.classmateFull,
            help: p.classmatesSeeFullName ? (fullName.isEmpty ? f.seeFull : f.seeName(name: fullName)) : (classmateName.isEmpty ? f.offChosen : f.offName(name: classmateName)),
            value: p.classmatesSeeFullName,
            apply: (s, v) => s.copyWith(privacy: s.privacy.copyWith(classmatesSeeFullName: v)),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, c) {
              final teachers = _Sees(title: l.teachers, lines: [l.answers, l.doubts, p.teachersSeeDoodleChats ? l.chats : l.time, l.attendance]);
              final you = _Sees(
                title: l.you,
                lines: [if (!p.teachersSeeDoodleChats) l.yourChats, l.yourData],
                then: _Sees(title: l.classmates, lines: [p.classmatesSeeFullName ? l.fullName : l.chosenName]),
              );
              if (c.maxWidth < 520) {
                return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [teachers, const SizedBox(height: 10), you]);
              }
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: teachers),
                    const SizedBox(width: 10),
                    Expanded(child: you),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _Sees extends StatelessWidget {
  const _Sees({required this.title, required this.lines, this.then});

  final String title;
  final List<String> lines;
  final _Sees? then;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget block(_Sees s) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.title,
          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
        ),
        const SizedBox(height: 4),
        for (final l in s.lines)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8, right: 8, left: 2),
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(color: tk.inkMuted, shape: BoxShape.circle),
                  ),
                ),
                Expanded(
                  child: Text(
                    l,
                    style: TkType.sans(fontSize: 13.5, color: tk.ink).copyWith(height: 20 / 13.5),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          block(this),
          if (then != null) ...[const SizedBox(height: 10), block(then!)],
        ],
      ),
    );
  }
}
