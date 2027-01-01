// What the question page needs that isn't a plain translated line: who the teacher is, and the
// quick replies the student can send.

import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// The teacher's name on this work, or null when the server has none. Sentences then say
/// "your teacher" in their own form.
String? doodleTeacherName(StudentAssignment work) {
  final name = work.teacherName.trim();
  return name.isEmpty ? null : name;
}

/// Quick replies under the chat. The first two are sent as the student's own words, so they
/// follow the language; [quickAsk] opens the question to the teacher.
String get quickHint => t.student.doodle.question.chat.quick.hint;
String get quickWhy => t.student.doodle.question.chat.quick.why;
String get quickAsk => t.student.doodle.question.chat.quick.ask;

/// True for a quick reply in any language (a chat started in another language still has them).
bool isQuickReply(String text) {
  for (final l in AppLocale.values) {
    final q = l.strings.student.doodle.question.chat.quick;
    if (text == q.hint || text == q.why || text == q.ask) return true;
  }
  return false;
}
