// What each saved field on the teacher's Profile and settings sends, and how it rolls back.
// Pure, so it is easy to test.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// The page's sections, in order. The id is the `?section=` value.
enum TeacherSection {
  profile('profile', LucideIcons.userRound),
  teaching('teaching', LucideIcons.graduationCap),
  folio('folio', LucideIcons.sparkles),
  notify('notify', LucideIcons.bell),
  billing('billing', LucideIcons.creditCard),
  school('school', LucideIcons.building2),
  account('account', LucideIcons.keyRound),
  data('data', LucideIcons.database);

  const TeacherSection(this.id, this.icon);

  final String id;
  final IconData icon;

  String label(Translations t) => switch (this) {
    profile => t.teacherProfile.page.sections.profile,
    teaching => t.teacherProfile.page.sections.teaching,
    folio => t.teacherProfile.page.sections.folio,
    notify => t.teacherProfile.page.sections.notify,
    billing => t.teacherProfile.page.sections.billing,
    school => t.teacherProfile.page.sections.school,
    account => t.teacherProfile.page.sections.account,
    data => t.teacherProfile.page.sections.data,
  };

  static TeacherSection? fromId(String? id) => values.where((s) => s.id == id).firstOrNull;
}

/// One setting that saves on its own, with its own "Saved" note or inline error. [id] keys the
/// save state; [patch] is the partial update for it; [copy] puts just this field from one
/// settings value into another (a rollback, or keeping a pending value).
class TeacherField {
  const TeacherField._(this.id, this._patch, this._copy);

  final String id;
  final UserSettingsPatch Function(UserSettings s) _patch;
  final UserSettings Function(UserSettings from, UserSettings into) _copy;

  UserSettingsPatch patchFrom(UserSettings s) => _patch(s);
  UserSettings copy(UserSettings from, UserSettings into) => _copy(from, into);

  // ---- The account (shared with students) ----

  static final firstName = TeacherField._('firstName', (s) => UserSettingsPatch(firstName: s.firstName), (f, i) => i.copyWith(firstName: f.firstName));
  static final lastName = TeacherField._('lastName', (s) => UserSettingsPatch(lastName: s.lastName), (f, i) => i.copyWith(lastName: f.lastName));
  static final phone = TeacherField._('phone', (s) => UserSettingsPatch(phone: s.phone), (f, i) => i.copyWith(phone: f.phone));
  static final language = TeacherField._('language', (s) => UserSettingsPatch(language: s.language), (f, i) => i.copyWith(language: f.language));
  static final board = TeacherField._('board', (s) => UserSettingsPatch(board: s.board), (f, i) => i.copyWith(board: f.board));

  // ---- The teacher part ----

  static TeacherField _teacher(String id, Map<String, Object?> Function(TeacherSettings t) body, TeacherSettings Function(TeacherSettings from, TeacherSettings into) copy) =>
      TeacherField._(id, (s) => UserSettingsPatch(teacher: body(s.teacher)), (f, i) => i.copyWith(teacher: copy(f.teacher, i.teacher)));

  static final displayName = _teacher('displayName', (t) => {'displayName': t.displayName}, (f, i) => i.copyWith(displayName: f.displayName));
  static final bio = _teacher('bio', (t) => {'bio': t.bio}, (f, i) => i.copyWith(bio: f.bio));
  static final paperFormat = _teacher('paperFormat', (t) => {'paperFormat': t.paperFormat.wire}, (f, i) => i.copyWith(paperFormat: f.paperFormat));
  static final roundMarks = _teacher('roundMarks', (t) => {'roundMarks': t.roundMarks.wire}, (f, i) => i.copyWith(roundMarks: f.roundMarks));
  static final lateWork = _teacher('lateWork', (t) => {'lateWork': t.lateWork.wire}, (f, i) => i.copyWith(lateWork: f.lateWork));

  static final folioLanguage = _teacher(
    'folioLanguage',
    (t) => {
      'folio': {'language': t.folio.language.wire},
    },
    (f, i) => i.copyWith(folio: i.folio.copyWith(language: f.folio.language)),
  );
  static final folioVoiceSpeed = _teacher(
    'folioVoiceSpeed',
    (t) => {
      'folio': {'voiceSpeed': t.folio.voiceSpeed.wire},
    },
    (f, i) => i.copyWith(folio: i.folio.copyWith(voiceSpeed: f.folio.voiceSpeed)),
  );
  static final folioDraftMarks = _teacher(
    'folioDraftMarks',
    (t) => {
      'folio': {'draftMarks': t.folio.draftMarks},
    },
    (f, i) => i.copyWith(folio: i.folio.copyWith(draftMarks: f.folio.draftMarks)),
  );
  static final folioGroupDoubts = _teacher(
    'folioGroupDoubts',
    (t) => {
      'folio': {'groupDoubts': t.folio.groupDoubts},
    },
    (f, i) => i.copyWith(folio: i.folio.copyWith(groupDoubts: f.folio.groupDoubts)),
  );
  static final folioReadDocuments = _teacher(
    'folioReadDocuments',
    (t) => {
      'folio': {'readDocuments': t.folio.readDocuments},
    },
    (f, i) => i.copyWith(folio: i.folio.copyWith(readDocuments: f.folio.readDocuments)),
  );

  static final digestTime = _teacher(
    'digestTime',
    (t) => {
      'notifications': {'digestTime': t.notifications.digestTime},
    },
    (f, i) => i.copyWith(notifications: i.notifications.copyWith(digestTime: f.notifications.digestTime)),
  );
  static final weeklyDay = _teacher(
    'weeklyDay',
    (t) => {
      'notifications': {'weeklyDay': t.notifications.weeklyDay.wire},
    },
    (f, i) => i.copyWith(notifications: i.notifications.copyWith(weeklyDay: f.notifications.weeklyDay)),
  );
  static final quietHours = _teacher(
    'quietHours',
    (t) => {
      'notifications': {'quietHours': t.notifications.quietHours},
    },
    (f, i) => i.copyWith(notifications: i.notifications.copyWith(quietHours: f.notifications.quietHours)),
  );

  /// One cell of the notifications table: where [event] reaches the teacher, in the app or by email.
  /// Only that one route is sent, so two cells saving at once do not overwrite each other.
  static TeacherField channel(TeacherEvent event, {required bool email}) {
    final key = email ? 'email' : 'app';
    bool pick(TeacherSettings t) {
      final r = t.notifications.routeOf(event);
      return email ? r.email : r.app;
    }

    return _teacher(
      'channel.${event.id}.$key',
      (t) => {
        'notifications': {
          'channels': {
            event.id: {key: pick(t)},
          },
        },
      },
      (f, i) {
        final route = i.notifications.routeOf(event);
        final next = email ? route.copyWith(email: pick(f)) : route.copyWith(app: pick(f));
        return i.copyWith(notifications: i.notifications.copyWith(channels: {...i.notifications.channels, event.id: next}));
      },
    );
  }
}

// ---- Choices ----

/// The languages for Tarklo: the three the app is translated into, English, and Hinglish (the app
/// stays in English; Folio and Doodle speak it).
class TeacherLanguage {
  const TeacherLanguage(this.code, this.locale);

  /// Stored in settings.language.
  final String code;

  /// The app language it switches to.
  final AppLocale locale;

  String native(Translations t) => code == 'hinglish' ? t.teacherProfile.profile.languageHinglish : locale.native;
  String english(Translations t) => code == 'hinglish' ? 'Hinglish' : locale.english;
}

const teacherLanguages = [
  TeacherLanguage('en', AppLocale.en),
  TeacherLanguage('hi', AppLocale.hi),
  TeacherLanguage('hinglish', AppLocale.en),
  TeacherLanguage('ta', AppLocale.ta),
  TeacherLanguage('mr', AppLocale.mr),
];

TeacherLanguage teacherLanguageFor(String code) => teacherLanguages.where((l) => l.code == code.trim().toLowerCase()).firstOrNull ?? teacherLanguages.first;

/// The boards a teacher picks from. A stored value that is not here is kept.
const teacherBoards = ['CBSE', 'ICSE', 'MP Board', 'State board, other'];

List<String> teacherBoardChoices(String current) => [...teacherBoards, if (current.trim().isNotEmpty && !teacherBoards.contains(current.trim())) current.trim()];

/// The names to suggest under "Name students see", from the teacher's first and last name. A
/// suggestion that needs a name the teacher has not given is left out.
List<String> nameSuggestions(Translations t, String first, String last) {
  final f = first.trim(), l = last.trim();
  final p = t.teacherProfile.profile.suggest;
  final all = [
    if (f.isNotEmpty && l.isNotEmpty) p.full(first: f, last: l),
    if (f.isNotEmpty) p.first(first: f),
    if (l.isNotEmpty) p.ms(last: l),
    if (l.isNotEmpty) p.mr(last: l),
    if (f.isNotEmpty) p.maam(first: f),
    if (f.isNotEmpty) p.sir(first: f),
  ];
  return [
    for (final (i, name) in all.indexed)
      if (name.trim().isNotEmpty && all.indexOf(name) == i) name.trim(),
  ];
}

// ---- Validation (inline, under the field) ----

String? validateFirstName(Translations t, String v) {
  final s = v.trim();
  if (s.isEmpty) return t.teacherProfile.profile.firstNameRequired;
  if (s.length > 60) return t.teacherProfile.profile.tooLong(max: 60);
  return null;
}

String? validateLastName(Translations t, String v) => v.trim().length > 60 ? t.teacherProfile.profile.tooLong(max: 60) : null;

String? validateDisplayName(Translations t, String v) => v.trim().length > 100 ? t.teacherProfile.profile.tooLong(max: 100) : null;

String? validateBio(Translations t, String v) => v.trim().length > 280 ? t.teacherProfile.profile.tooLong(max: 280) : null;

/// Empty is fine (no phone). Otherwise digits with an optional +, spaces or dashes; 7 to 15 digits.
String? validatePhone(Translations t, String v) {
  final s = v.trim();
  if (s.isEmpty) return null;
  if (!RegExp(r'^\+?[0-9 \-]+$').hasMatch(s)) return t.teacherProfile.profile.phoneChars;
  final digits = s.replaceAll(RegExp(r'[^0-9]'), '').length;
  if (digits < 7 || digits > 15) return t.teacherProfile.profile.phoneLength;
  return null;
}
