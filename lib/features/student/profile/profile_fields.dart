// What each saved field on Profile and settings sends, how it rolls back, and the fixed
// choices (sections, languages, boards, quiet hours). Pure, so it is easy to test.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

/// The page's sections, in order. The id is the `?section=` value.
enum ProfileSection {
  profile('profile', 'Profile', LucideIcons.userRound),
  language('language', 'Language and voice', LucideIcons.languages),
  notify('notify', 'Notifications', LucideIcons.bell),
  family('family', 'Family', LucideIcons.house),
  privacy('privacy', 'Who sees what', LucideIcons.shield),
  account('account', 'Account', LucideIcons.keyRound);

  const ProfileSection(this.id, this.label, this.icon);

  final String id;
  final String label;
  final IconData icon;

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
  piloSpeed,
  englishLines,
  newHomework,
  dueTomorrow,
  marks,
  doubtReplies,
  quietFrom,
  quietTo,
  teachersSeePiloChats,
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
    piloSpeed => UserSettingsPatch(piloSpeed: s.piloSpeed),
    englishLines => UserSettingsPatch(englishLines: s.englishLines),
    newHomework || dueTomorrow || marks || doubtReplies || quietFrom || quietTo => UserSettingsPatch(notifications: s.notifications),
    teachersSeePiloChats || classmatesSeeFullName => UserSettingsPatch(privacy: s.privacy),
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
      piloSpeed => into.copyWith(piloSpeed: from.piloSpeed),
      englishLines => into.copyWith(englishLines: from.englishLines),
      newHomework => into.copyWith(notifications: n.copyWith(newHomework: fn.newHomework)),
      dueTomorrow => into.copyWith(notifications: n.copyWith(dueTomorrow: fn.dueTomorrow)),
      marks => into.copyWith(notifications: n.copyWith(marks: fn.marks)),
      doubtReplies => into.copyWith(notifications: n.copyWith(doubtReplies: fn.doubtReplies)),
      quietFrom => into.copyWith(notifications: n.copyWith(quietFrom: fn.quietFrom)),
      quietTo => into.copyWith(notifications: n.copyWith(quietTo: fn.quietTo)),
      teachersSeePiloChats => into.copyWith(privacy: p.copyWith(teachersSeePiloChats: fp.teachersSeePiloChats)),
      classmatesSeeFullName => into.copyWith(privacy: p.copyWith(classmatesSeeFullName: fp.classmatesSeeFullName)),
      weeklySummary => into.copyWith(family: FamilySettings(weeklySummary: from.family.weeklySummary)),
    };
  }
}

// ---- Validation (inline, under the field) ----

String? validateFirstName(String v) {
  final t = v.trim();
  if (t.isEmpty) return 'Add your first name. Your teachers see it on your work.';
  if (t.length > 60) return 'Keep it under 60 characters.';
  return null;
}

String? validateLastName(String v) => v.trim().length > 60 ? 'Keep it under 60 characters.' : null;

String? validateClassmateName(String v) {
  final t = v.trim();
  if (t.isEmpty) return 'Add the name classmates see, like your first name.';
  if (t.length > 40) return 'Keep it under 40 characters.';
  return null;
}

/// Empty is fine (no phone). Otherwise digits with an optional +, spaces or dashes; 7–15 digits.
String? validatePhone(String v) {
  final t = v.trim();
  if (t.isEmpty) return null;
  if (!RegExp(r'^\+?[0-9 \-]+$').hasMatch(t)) return 'Use digits only, with + and the country code if you like.';
  final digits = t.replaceAll(RegExp(r'[^0-9]'), '').length;
  if (digits < 7 || digits > 15) return 'That number looks too ${digits < 7 ? 'short' : 'long'}. Check it and try again.';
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
  return '${f.isEmpty ? '' : f[0]}${l.isEmpty ? '' : l[0]}'.toUpperCase();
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

const studentLanguages = [
  StudentLanguage('en', 'English', 'English'),
  StudentLanguage('hi', 'हिन्दी', 'Hindi'),
  StudentLanguage('mr', 'मराठी', 'Marathi'),
  StudentLanguage('ta', 'தமிழ்', 'Tamil'),
  StudentLanguage('te', 'తెలుగు', 'Telugu'),
  StudentLanguage('bn', 'বাংলা', 'Bengali'),
  StudentLanguage('gu', 'ગુજરાતી', 'Gujarati'),
  StudentLanguage('kn', 'ಕನ್ನಡ', 'Kannada'),
];

/// The chosen language, or English when unset or unknown.
StudentLanguage languageFor(String code) => studentLanguages.where((l) => l.code == code.trim().toLowerCase()).firstOrNull ?? studentLanguages.first;

const boards = ['CBSE', 'ICSE', 'State board', 'IB', 'Cambridge (IGCSE)'];

/// The board choices, keeping a stored value that isn't in the list.
List<String> boardChoices(String current) => [...boards, if (current.trim().isNotEmpty && !boards.contains(current.trim())) current.trim()];

String speedLabel(PiloSpeed s) => switch (s) {
  PiloSpeed.slow => 'Slow',
  PiloSpeed.normal => 'Normal',
  PiloSpeed.fast => 'Fast',
};

/// Half-hour steps from [from] to [to] (inclusive), as "HH:mm". [keep] is added if missing.
List<String> halfHours(int from, int to, {String? keep}) {
  final out = <String>[];
  for (var m = from * 60; m <= to * 60; m += 30) {
    out.add('${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}');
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
