// How each kind of notification looks in the bell, for a teacher or a student
// (tarklo-design previews/wireframes/desktop/common/notifications.html).
//
// Colours carry the kind: Zuro or Pilo (the mascot on marigold), needs you (coral, teachers
// only), work in (cobalt), schedule or good news (mint), class activity (sunk). The student side
// is calm: no coral, and nothing that reads like a telling-off.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/theme/tarklo_theme.dart';

/// The colour families a notification can take.
enum NoteTone { ai, needsYou, workIn, good, activity }

class NoteLook {
  const NoteLook({required this.tone, this.icon, this.needsYou = false, this.fromAi = false, this.quote = false});

  final NoteTone tone;

  /// Null for Zuro and Pilo, who show the mascot instead.
  final IconData? icon;

  /// Listed under Needs you (teachers) or To do (students).
  final bool needsYou;

  /// Listed under From Zuro or From Pilo.
  final bool fromAi;

  /// The body is something a person wrote (a doubt, a reply): show it as a quote.
  final bool quote;

  (Color, Color) colours(TarkloColors tk) => switch (tone) {
    NoteTone.ai => (tk.marigold, tk.onMarigold),
    NoteTone.needsYou => (tk.coralSoft, tk.coralInk),
    NoteTone.workIn => (tk.cobaltSoft, tk.cobalt),
    NoteTone.good => (tk.mintSoft, tk.mintInk),
    NoteTone.activity => (tk.paperSunk, tk.ink),
  };
}

NoteLook noteLook(NotificationKind kind, {required bool student}) {
  if (student) {
    return switch (kind) {
      NotificationKind.zuro => const NoteLook(tone: NoteTone.ai, needsYou: true, fromAi: true),
      NotificationKind.doubt => const NoteLook(tone: NoteTone.workIn, icon: LucideIcons.messageCircleReply, needsYou: true, quote: true),
      NotificationKind.assignment => const NoteLook(tone: NoteTone.workIn, icon: LucideIcons.clipboardList, needsYou: true),
      NotificationKind.reminder => const NoteLook(tone: NoteTone.workIn, icon: LucideIcons.alarmClock, needsYou: true),
      NotificationKind.release => const NoteLook(tone: NoteTone.good, icon: LucideIcons.award),
      NotificationKind.submission => const NoteLook(tone: NoteTone.good, icon: LucideIcons.clipboardCheck),
      NotificationKind.post || NotificationKind.system => const NoteLook(tone: NoteTone.activity, icon: LucideIcons.megaphone),
    };
  }
  return switch (kind) {
    NotificationKind.zuro => const NoteLook(tone: NoteTone.ai, needsYou: true, fromAi: true),
    NotificationKind.doubt => const NoteLook(tone: NoteTone.needsYou, icon: LucideIcons.circleAlert, needsYou: true, quote: true),
    NotificationKind.submission => const NoteLook(tone: NoteTone.workIn, icon: LucideIcons.clipboardCheck),
    NotificationKind.assignment => const NoteLook(tone: NoteTone.workIn, icon: LucideIcons.clipboardList),
    NotificationKind.reminder || NotificationKind.release => const NoteLook(tone: NoteTone.good, icon: LucideIcons.calendarCheck),
    NotificationKind.post || NotificationKind.system => const NoteLook(tone: NoteTone.activity, icon: LucideIcons.usersRound),
  };
}

/// The button on a notification that follows its link, or null when it only opens on a tap.
String? noteAction(AppNotification n, {required bool student}) {
  if (!n.link.trim().startsWith('/')) return null;
  final a = t.shell.notifications.actions;
  return switch (n.kind) {
    NotificationKind.zuro => a.review,
    NotificationKind.doubt => a.reply,
    NotificationKind.assignment when student => a.start,
    NotificationKind.release when student => a.seeMarks,
    NotificationKind.submission when !student => a.openWork,
    _ => null,
  };
}

/// Today, Yesterday or Earlier, for the list's group headings.
enum NoteDay { today, yesterday, earlier }

NoteDay noteDay(DateTime at, {DateTime? now}) {
  final n = (now ?? DateTime.now()).toLocal();
  final local = at.toLocal();
  final today = DateTime(n.year, n.month, n.day);
  final day = DateTime(local.year, local.month, local.day);
  if (!day.isBefore(today)) return NoteDay.today;
  if (!day.isBefore(today.subtract(const Duration(days: 1)))) return NoteDay.yesterday;
  return NoteDay.earlier;
}
