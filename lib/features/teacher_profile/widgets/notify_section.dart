import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/profile/profile_fields.dart' show halfHours;
import 'package:tarklo/features/student/profile/state/profile_cubit.dart' show FieldSave, SaveStatus;
import 'package:tarklo/features/student/profile/widgets/profile_parts.dart' show SaveNote, SelectField;
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/teacher_profile_cubit.dart';
import '../teacher_profile_fields.dart';
import 'teacher_parts.dart';

/// Notifications: where each event reaches the teacher (in Tarklo, by email), the digest and
/// weekly summary times, and quiet hours. Account, security and billing emails are shown locked on.
class TeacherNotifySection extends StatelessWidget {
  const TeacherNotifySection({super.key, required this.settings});

  final UserSettings settings;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final t = context.t;
    final tn = t.teacherProfile.notify;
    final n = settings.teacher.notifications;

    String titleOf(String id) => switch (id) {
      'homeworkHandedIn' => tn.events.homeworkHandedIn.title,
      'studentsJoined' => tn.events.studentsJoined.title,
      'classComments' => tn.events.classComments.title,
      'folioDraftedMarks' => tn.events.folioDraftedMarks.title,
      'extensionRequests' => tn.events.extensionRequests.title,
      'markQuestions' => tn.events.markQuestions.title,
      'doubtsDigest' => tn.events.doubtsDigest.title,
      'urgentDoubts' => tn.events.urgentDoubts.title,
      'weeklySummary' => tn.events.weeklySummary.title,
      'productNews' => tn.events.productNews.title,
      'account' => tn.events.account.title,
      _ => tn.events.billing.title,
    };
    String detailOf(String id) => switch (id) {
      'homeworkHandedIn' => tn.events.homeworkHandedIn.detail,
      'studentsJoined' => tn.events.studentsJoined.detail,
      'classComments' => tn.events.classComments.detail,
      'folioDraftedMarks' => tn.events.folioDraftedMarks.detail,
      'extensionRequests' => tn.events.extensionRequests.detail,
      'markQuestions' => tn.events.markQuestions.detail,
      'doubtsDigest' => tn.events.doubtsDigest.detail,
      'urgentDoubts' => tn.events.urgentDoubts.detail,
      'weeklySummary' => tn.events.weeklySummary.detail,
      'productNews' => tn.events.productNews.detail,
      'account' => tn.events.account.detail,
      _ => tn.events.billing.detail,
    };

    final groups = <(String, List<TeacherEvent>)>[
      (tn.groups.classes, [TeacherEvent.homeworkHandedIn, TeacherEvent.studentsJoined, TeacherEvent.classComments]),
      (tn.groups.marking, [TeacherEvent.folioDraftedMarks, TeacherEvent.extensionRequests, TeacherEvent.markQuestions]),
      (tn.groups.doubts, [TeacherEvent.doubtsDigest, TeacherEvent.urgentDoubts]),
      (tn.groups.summaries, [TeacherEvent.weeklySummary, TeacherEvent.productNews]),
    ];

    Widget heading(String text) => Text(
      text.toUpperCase(),
      style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(letterSpacing: 1.1),
    );

    return SectionBox(
      title: tn.title,
      sub: tn.sub,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(child: heading(tn.colWhat)),
                SizedBox(
                  width: _col,
                  child: Center(child: heading(tn.colApp)),
                ),
                SizedBox(
                  width: _col,
                  child: Center(child: heading(tn.colEmail)),
                ),
              ],
            ),
          ),
          for (final (name, events) in groups) ...[
            _GroupRow(label: name),
            for (final e in events) _EventRow(title: titleOf(e.id), detail: detailOf(e.id), event: e, route: n.routeOf(e)),
          ],
          _GroupRow(label: tn.groups.alwaysOn),
          _EventRow(title: titleOf('account'), detail: detailOf('account'), requiredLabel: tn.required, locked: true),
          _EventRow(title: titleOf('billing'), detail: detailOf('billing'), requiredLabel: tn.required, locked: true),
          const SizedBox(height: 14),
          Wrap(
            spacing: 14,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _InlineSelect(
                field: TeacherField.digestTime,
                before: tn.digestBefore,
                label: tn.digestLabel,
                value: n.digestTime,
                choices: halfHours(5, 22, keep: n.digestTime),
                mono: true,
                width: 120,
                apply: (s, v) => s.copyWith(
                  teacher: s.teacher.copyWith(notifications: s.teacher.notifications.copyWith(digestTime: v)),
                ),
              ),
              _InlineSelect(
                field: TeacherField.weeklyDay,
                before: tn.weeklyBefore,
                label: tn.weeklyLabel,
                value: n.weeklyDay.wire,
                choices: [for (final d in WeeklyDay.values) d.wire],
                display: (v) => switch (WeeklyDay.fromWire(v)) {
                  WeeklyDay.sunday => tn.weekly.sunday,
                  WeeklyDay.saturday => tn.weekly.saturday,
                  WeeklyDay.monday => tn.weekly.monday,
                },
                width: 220,
                apply: (s, v) => s.copyWith(
                  teacher: s.teacher.copyWith(notifications: s.teacher.notifications.copyWith(weeklyDay: WeeklyDay.fromWire(v))),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TeacherToggle(
            field: TeacherField.quietHours,
            title: tn.quiet,
            help: tn.quietHelp(from: settings.notifications.quietFrom, to: settings.notifications.quietTo),
            value: n.quietHours,
            apply: (s, v) => s.copyWith(
              teacher: s.teacher.copyWith(notifications: s.teacher.notifications.copyWith(quietHours: v)),
            ),
          ),
        ],
      ),
    );
  }

  static const _col = 76.0;
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      color: tk.paperSunk,
      child: Text(
        label.toUpperCase(),
        style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(letterSpacing: .7),
      ),
    );
  }
}

/// One event: its words, and the two checkboxes (in Tarklo, email). A locked row shows both ticked and unchangeable.
class _EventRow extends StatelessWidget {
  const _EventRow({required this.title, required this.detail, this.event, this.route = const NotificationRoute(), this.locked = false, this.requiredLabel});

  final String title;
  final String detail;
  final TeacherEvent? event;
  final NotificationRoute route;
  final bool locked;
  final String? requiredLabel;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final tn = context.t.teacherProfile.notify;
    Widget box({required bool email}) {
      final e = event;
      final value = locked ? true : (email ? route.email : route.app);
      final label = email ? tn.byEmail(what: title) : tn.inApp(what: title);
      return SizedBox(
        width: TeacherNotifySection._col,
        child: Center(
          child: Semantics(
            label: label,
            child: Checkbox(
              value: value,
              activeColor: tk.cobalt,
              visualDensity: VisualDensity.compact,
              onChanged: locked || e == null
                  ? null
                  : (v) {
                      final cubit = context.read<TeacherProfileCubit>();
                      final s = cubit.state.settings;
                      final r = s.teacher.notifications.routeOf(e);
                      final next = email ? r.copyWith(email: v ?? false) : r.copyWith(app: v ?? false);
                      cubit.save(
                        TeacherField.channel(e, email: email),
                        s.copyWith(
                          teacher: s.teacher.copyWith(notifications: s.teacher.notifications.copyWith(channels: {...s.teacher.notifications.channels, e.id: next})),
                        ),
                      );
                    },
            ),
          ),
        ),
      );
    }

    final field = event;
    final failed = field == null
        ? null
        : context.select<TeacherProfileCubit, FieldSave?>((c) {
            for (final email in [false, true]) {
              final s = c.state.saveOf(TeacherField.channel(field, email: email));
              if (s.status == SaveStatus.failed) return s;
            }
            return null;
          });
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tk.rule)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(title, style: TkType.sans(fontSize: 14, color: tk.ink)),
                        if (requiredLabel != null)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(LucideIcons.lock, size: 12, color: tk.inkMuted),
                              const SizedBox(width: 4),
                              Text(requiredLabel!, style: TkType.sans(fontSize: 11.5, color: tk.inkMuted)),
                            ],
                          ),
                      ],
                    ),
                    if (detail.isNotEmpty) Text(detail, style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
                  ],
                ),
              ),
              box(email: false),
              box(email: true),
            ],
          ),
          if (failed != null) SaveNote(save: failed),
        ],
      ),
    );
  }
}

/// "Send the doubts digest at [select]": text, then a small select that saves [field].
class _InlineSelect extends StatelessWidget {
  const _InlineSelect({
    required this.field,
    required this.before,
    required this.label,
    required this.value,
    required this.choices,
    required this.apply,
    this.display,
    this.mono = false,
    required this.width,
  });

  final TeacherField field;
  final String before;
  final String label;
  final String value;
  final List<String> choices;
  final UserSettings Function(UserSettings s, String v) apply;
  final String Function(String v)? display;
  final bool mono;
  final double width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final save = context.select<TeacherProfileCubit, FieldSave>((c) => c.state.saveOf(field));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(before, style: TkType.sans(fontSize: 14, color: tk.ink)),
            SelectField(
              label: label,
              value: value,
              choices: choices,
              mono: mono,
              width: width,
              display: display,
              onChanged: (v) {
                if (v == value) return;
                final cubit = context.read<TeacherProfileCubit>();
                cubit.save(field, apply(cubit.state.settings, v));
              },
            ),
          ],
        ),
        SaveNote(save: save),
      ],
    );
  }
}
