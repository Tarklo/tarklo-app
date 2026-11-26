// Notifications (four switches and quiet hours) and Who sees what (the two privacy switches
// and a plain summary of what teachers, the student and classmates see).

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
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
      title: 'Notifications',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SavingSwitch(
            field: ProfileField.newHomework,
            label: 'New homework',
            help: 'When a teacher sets something',
            value: n.newHomework,
            apply: (s, v) => s.copyWith(notifications: s.notifications.copyWith(newHomework: v)),
          ),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.dueTomorrow,
            label: 'Due tomorrow',
            help: 'A reminder the day before',
            value: n.dueTomorrow,
            apply: (s, v) => s.copyWith(notifications: s.notifications.copyWith(dueTomorrow: v)),
          ),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.marks,
            label: 'Marks and feedback',
            help: 'When marked work comes back',
            value: n.marks,
            apply: (s, v) => s.copyWith(notifications: s.notifications.copyWith(marks: v)),
          ),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.doubtReplies,
            label: 'Replies to my doubts',
            help: 'From your teachers',
            value: n.doubtReplies,
            apply: (s, v) => s.copyWith(notifications: s.notifications.copyWith(doubtReplies: v)),
          ),
          const RowRule(),
          const SizedBox(height: 10),
          Text(
            'Quiet hours',
            style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
          ),
          const SizedBox(height: 2),
          Text('No notifications between these times.', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          const SizedBox(height: 10),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 8,
            children: [
              Text('From', style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
              SizedBox(
                width: 120,
                child: SelectField(
                  label: 'Quiet from',
                  value: n.quietFrom,
                  choices: quietFromChoices(n.quietFrom),
                  mono: true,
                  width: 140,
                  onChanged: (v) => v == n.quietFrom ? null : time(ProfileField.quietFrom, v),
                ),
              ),
              Text('to', style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
              SizedBox(
                width: 120,
                child: SelectField(
                  label: 'Quiet until',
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
    final classmateName = settings.classmateName.trim().isNotEmpty ? settings.classmateName.trim() : suggestedClassmateName(settings.firstName, settings.lastName);
    final fullName = '${settings.firstName} ${settings.lastName}'.trim();
    return SectionBox(
      title: 'Who sees what',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SavingSwitch(
            field: ProfileField.teachersSeePiloChats,
            label: 'Teachers can read my Pilo chats',
            help: p.teachersSeePiloChats ? 'Your teachers can open your chats with Pilo.' : 'Off: they see time spent with Pilo, not the chats.',
            value: p.teachersSeePiloChats,
            apply: (s, v) => s.copyWith(privacy: s.privacy.copyWith(teachersSeePiloChats: v)),
          ),
          const RowRule(),
          SavingSwitch(
            field: ProfileField.classmatesSeeFullName,
            label: 'Classmates see my full name',
            help: p.classmatesSeeFullName
                ? 'They see ${fullName.isEmpty ? 'your full name' : fullName}.'
                : 'Off: they see ${classmateName.isEmpty ? 'the name you chose' : classmateName}.',
            value: p.classmatesSeeFullName,
            apply: (s, v) => s.copyWith(privacy: s.privacy.copyWith(classmatesSeeFullName: v)),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, c) {
              final teachers = _Sees(
                title: 'Your teachers see',
                lines: [
                  'Your answers, marks and working',
                  'Doubts you send them',
                  p.teachersSeePiloChats ? 'Your Pilo chats' : 'Time spent with Pilo, not the chats',
                  'Attendance',
                ],
              );
              final you = _Sees(
                title: 'Only you see',
                lines: [if (!p.teachersSeePiloChats) 'Your Pilo chats, unless you share one with a doubt', 'Your settings and your downloaded data'],
                then: _Sees(
                  title: 'Classmates see',
                  lines: [p.classmatesSeeFullName ? 'Your full name in class lists and comments' : 'The name you chose, in class lists and comments'],
                ),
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
