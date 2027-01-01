// What each saved field on Profile and settings sends, how it rolls back, and the fixed
// choices (sections, languages, boards, quiet hours). Pure, so it is easy to test.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// The page's sections, in order. The id is the `?section=` value.
enum ProfileSection {
  profile('profile', LucideIcons.userRound),
  language('language', LucideIcons.languages),
  notify('notify', LucideIcons.bell),
  family('family', LucideIcons.house),
  privacy('privacy', LucideIcons.shield),
  account('account', LucideIcons.keyRound);

  const ProfileSection(this.id, this.icon);

  final String id;
  final IconData icon;

  /// The section's name in the language showing now.
  String get label => switch (this) {
    profile => t.student.profile.sections.profile,
    language => t.student.profile.sections.language,
    notify => t.student.profile.sections.notify,
    family => t.student.profile.sections.family,
    privacy => t.student.profile.sections.privacy,
    account => t.student.profile.sections.account,
  };

  static ProfileSection? fromId(String? id) => values.where((s) => s.id == id).firstOrNull;
}

/// One setting that saves on its own, with its own "Saved" note or inline error.
enum ProfileField {
  firstName,
  lastName,
  classmateName,
  phone,
  board,
  language,
  doodleSpeed,
  englishLines,
  newHomework,
  dueTomorrow,
  marks,
  doubtReplies,
  quietFrom,
  quietTo,
  teachersSeeDoodleChats,
  classmatesSeeFullName,
  weeklySummary;

  /// The partial update for this field, taken from [s]. Nested groups are sent whole.
  UserSettingsPatch patchFrom(UserSettings s) => switch (this) {
    firstName => UserSettingsPatch(firstName: s.firstName),
    lastName => UserSettingsPatch(lastName: s.lastName),
    classmateName => UserSettingsPatch(classmateName: s.classmateName),
    phone => UserSettingsPatch(phone: s.phone),
    board => UserSettingsPatch(board: s.board),
    language => UserSettingsPatch(language: s.language),
    doodleSpeed => UserSettingsPatch(doodleSpeed: s.doodleSpeed),
    englishLines => UserSettingsPatch(englishLines: s.englishLines),
    newHomework || dueTomorrow || marks || doubtReplies || quietFrom || quietTo => UserSettingsPatch(notifications: s.notifications),
    teachersSeeDoodleChats || classmatesSeeFullName => UserSettingsPatch(privacy: s.privacy),
    weeklySummary => UserSettingsPatch(family: s.family),
  };

  /// [into] with only this field taken from [from] (to roll back one failed save, or to keep a
  /// pending value when another save's response arrives).
  UserSettings copy(UserSettings from, UserSettings into) {
    final n = into.notifications, fn = from.notifications;
    final p = into.privacy, fp = from.privacy;
    return switch (this) {
      firstName => into.copyWith(firstName: from.firstName),
      lastName => into.copyWith(lastName: from.lastName),
      classmateName => into.copyWith(classmateName: from.classmateName),
      phone => into.copyWith(phone: from.phone),
      board => into.copyWith(board: from.board),
      language => into.copyWith(language: from.language),
      doodleSpeed => into.copyWith(doodleSpeed: from.doodleSpeed),
      englishLines => into.copyWith(englishLines: from.englishLines),
      newHomework => into.copyWith(notifications: n.copyWith(newHomework: fn.newHomework)),
      dueTomorrow => into.copyWith(notifications: n.copyWith(dueTomorrow: fn.dueTomorrow)),
      marks => into.copyWith(notifications: n.copyWith(marks: fn.marks)),
      doubtReplies => into.copyWith(notifications: n.copyWith(doubtReplies: fn.doubtReplies)),
      quietFrom => into.copyWith(notifications: n.copyWith(quietFrom: fn.quietFrom)),
      quietTo => into.copyWith(notifications: n.copyWith(quietTo: fn.quietTo)),
      teachersSeeDoodleChats => into.copyWith(privacy: p.copyWith(teachersSeeDoodleChats: fp.teachersSeeDoodleChats)),
      classmatesSeeFullName => into.copyWith(privacy: p.copyWith(classmatesSeeFullName: fp.classmatesSeeFullName)),
      weeklySummary => into.copyWith(family: FamilySettings(weeklySummary: from.family.weeklySummary)),
    };
  }
}

// ---- Validation (inline, under the field) ----

String? validateFirstName(String v) {
  final text = v.trim();
  if (text.isEmpty) return t.student.profile.validation.firstNameRequired;
  if (text.length > 60) return t.student.profile.validation.tooLong(max: 60);
  return null;
}

String? validateLastName(String v) => v.trim().length > 60 ? t.student.profile.validation.tooLong(max: 60) : null;

String? validateClassmateName(String v) {
  final text = v.trim();
  if (text.isEmpty) return t.student.profile.validation.classmateRequired;
  if (text.length > 40) return t.student.profile.validation.tooLong(max: 40);
  return null;
}

/// Empty is fine (no phone). Otherwise digits with an optional +, spaces or dashes; 7–15 digits.
String? validatePhone(String v) {
  final text = v.trim();
  if (text.isEmpty) return null;
  if (!RegExp(r'^\+?[0-9 \-]+$').hasMatch(text)) return t.student.profile.validation.phoneChars;
  final digits = text.replaceAll(RegExp(r'[^0-9]'), '').length;
  if (digits < 7 || digits > 15) return digits < 7 ? t.student.profile.validation.phoneShort : t.student.profile.validation.phoneLong;
  return null;
}

/// "Aarav S." from a first and last name.
String suggestedClassmateName(String first, String last) {
  final f = first.trim(), l = last.trim();
  if (f.isEmpty) return '';
  return l.isEmpty ? f : '$f ${l[0].toUpperCase()}.';
}

String initialsOf(String first, String last, {String fallback = ''}) {
  final f = first.trim(), l = last.trim();
  if (f.isEmpty && l.isEmpty) return fallback.trim().isEmpty ? '?' : fallback.trim().substring(0, fallback.trim().length.clamp(0, 2)).toUpperCase();
  return '${f.isEmpty ? '' : f[0]}${l.isEmpty ? '' : l[0]}'.toUpperCase(); // i18n-ignore
}

// ---- Choices ----

class StudentLanguage {
  const StudentLanguage(this.code, this.native, this.english);

  /// Stored in settings.language.
  final String code;

  /// The name in its own script.
  final String native;
  final String english;
}

// A language is named in its own script and, small beside it, in English, in every language of the app.
const studentLanguages = [
  StudentLanguage('en', 'English', 'English'), // i18n-ignore
  StudentLanguage('hi', 'हिन्दी', 'Hindi'), // i18n-ignore
  StudentLanguage('mr', 'मराठी', 'Marathi'), // i18n-ignore
  StudentLanguage('ta', 'தமிழ்', 'Tamil'), // i18n-ignore
  StudentLanguage('te', 'తెలుగు', 'Telugu'), // i18n-ignore
  StudentLanguage('bn', 'বাংলা', 'Bengali'), // i18n-ignore
  StudentLanguage('gu', 'ગુજરાતી', 'Gujarati'), // i18n-ignore
  StudentLanguage('kn', 'ಕನ್ನಡ', 'Kannada'), // i18n-ignore
];

/// The chosen language, or English when unset or unknown.
StudentLanguage languageFor(String code) => studentLanguages.where((l) => l.code == code.trim().toLowerCase()).firstOrNull ?? studentLanguages.first;

/// The boards as they are stored (and sent): English names. Show them with [boardLabel].
const boards = ['CBSE', 'ICSE', 'State board', 'IB', 'Cambridge (IGCSE)']; // i18n-ignore

/// A board as the student reads it: the stored name, "State board" in the language showing now.
String boardLabel(String board) => board == 'State board' ? t.student.profile.details.stateBoard : board; // i18n-ignore

/// A family relation as the student reads it. The four choices are stored in English; anything
/// else (a relation an older version or a parent wrote) is shown as it is.
String relationLabel(String relation) {
  final f = t.student.profile.family.list.relations;
  return switch (relation.trim().toLowerCase()) {
    'mother' => f.mother,
    'father' => f.father,
    'guardian' => f.guardian,
    'other' => f.other,
    _ => relation,
  };
}

/// The board choices, keeping a stored value that isn't in the list.
List<String> boardChoices(String current) => [...boards, if (current.trim().isNotEmpty && !boards.contains(current.trim())) current.trim()];

String speedLabel(DoodleSpeed s) => switch (s) {
  DoodleSpeed.slow => t.student.profile.language.speeds.slow,
  DoodleSpeed.normal => t.student.profile.language.speeds.normal,
  DoodleSpeed.fast => t.student.profile.language.speeds.fast,
};

/// Half-hour steps from [from] to [to] (inclusive), as "HH:mm". [keep] is added if missing.
List<String> halfHours(int from, int to, {String? keep}) {
  final out = <String>[];
  for (var m = from * 60; m <= to * 60; m += 30) {
    out.add('${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}'); // i18n-ignore
  }
  if (keep != null && keep.isNotEmpty && !out.contains(keep)) {
    out
      ..add(keep)
      ..sort();
  }
  return out;
}

List<String> quietFromChoices(String current) => halfHours(19, 23, keep: current);
List<String> quietToChoices(String current) => halfHours(5, 9, keep: current);

/// "data-2026-11-26.json"-style name for the export.
String exportFileName(DateTime now) => 'tarklo-my-data-${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}.json';
