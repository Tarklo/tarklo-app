// Copy and scripted illustrations for the public landing page (/welcome).
//
// The page uses no API. Everything here is marketing copy from the wireframe
// (tarklo-design/wireframes/desktop/common/landing.html). The chats and the
// Doodle demo are marketing illustrations played from these scripts; they are not live AI.
//
// Before shipping, confirm [heroClaims] and fill the footer's [pendingFooterColumns]
// (wireframes/README.md, WireframeDesktopCommonLanding).

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// The page sections the nav links scroll to.
enum LandingSection {
  ais,
  how,
  features,
  students;

  /// The link's text in the language [t] speaks.
  String label(Translations t) => switch (this) {
    ais => t.landing.nav.sections.ais,
    how => t.landing.nav.sections.how,
    features => t.landing.nav.sections.features,
    students => t.landing.nav.sections.students,
  };
}

/// The icon in front of each Folio and Doodle point. The words are in the `landing/ais.json` files.
const folioPointIcons = [LucideIcons.fileText, LucideIcons.copy, LucideIcons.penLine, LucideIcons.chartColumn];
const doodlePointIcons = [LucideIcons.lightbulb, LucideIcons.messageCircle, LucideIcons.footprints, LucideIcons.languages];

// ---------------------------------------------------------------------------
// Language picker
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// Hero
// ---------------------------------------------------------------------------

/// Formats a value the way a teacher writes it: 12, 0.5, 4.5.
String landingNum(num v) {
  if (v == v.roundToDouble()) return v.toInt().toString();
  var s = v.toStringAsFixed(4);
  while (s.endsWith('0')) {
    s = s.substring(0, s.length - 1);
  }
  return s;
}

/// One version of the hero sheet's Q4: the numbers change, the method stays.
class SheetVariant {
  const SheetVariant(this.resistance, this.current);

  /// Ohms.
  final num resistance;

  /// Amperes.
  final num current;

  /// V = I × R.
  num get voltage => current * resistance;

  String get resistanceLabel => '${landingNum(resistance)} Ω';
  String get currentLabel => '${landingNum(current)} A';
}

/// The hero sheet cycles through these every 3.2 s, like a fresh variant.
const sheetVariants = [SheetVariant(12, 0.5), SheetVariant(18, 0.25), SheetVariant(24, 2)];

// The demo's words come from the `landing/*.json` files, so they are in the language showing now.
// Numbers and symbols (12 Ω, 0.5 A, V = I × R, 8/10) are the same in every language.

String get sheetStudent => t.landing.desk.sheet.student;
String get sheetTest => t.landing.desk.sheet.test;
const sheetMark = '8/10';

/// The "Q4. " in front of the sheet's question.
String get sheetQuestionLabel => t.landing.desk.sheet.q4;

/// The sheet's question as text and value runs: the resistance and the current are set as tags.
List<(String, bool)> sheetQuestion(SheetVariant v) => valueRuns(
  (r, c) => t.landing.desk.sheet.question(resistance: r, current: c),
  resistance: v.resistanceLabel,
  current: v.currentLabel,
);

String get deskProgressTitle => t.landing.desk.progress.title;
String get deskProgressLine => t.landing.desk.progress.line;
const deskProgress = 2 / 5;

String get deskFolioLine => t.landing.desk.folio.line;
List<String> get deskFolioChips => t.landing.desk.folio.chips;
String get deskDoodleWith => t.landing.desk.doodle.withStudent;
String get deskDoodleLine => t.landing.desk.doodle.line;

/// Splits a sentence that has a resistance and a current in it into runs, the two values marked
/// `true`. The sentence says where they go ("… resistance {resistance} and carries {current}"),
/// so a language that puts them elsewhere still reads right.
List<(String, bool)> valueRuns(String Function(String resistance, String current) line, {required String resistance, required String current}) {
  const rMark = '\u0001', cMark = '\u0002';
  final text = line(rMark, cMark);
  final runs = <(String, bool)>[];
  var from = 0;
  for (final m in RegExp('[$rMark$cMark]').allMatches(text)) {
    if (m.start > from) runs.add((text.substring(from, m.start), false));
    runs.add((m.group(0) == rMark ? resistance : current, true));
    from = m.end;
  }
  if (from < text.length) runs.add((text.substring(from), false));
  return runs;
}

// ---------------------------------------------------------------------------
// Marquee
// ---------------------------------------------------------------------------

/// The pen dot after each job: cobalt, coral, mint, repeating.
enum MarqueePen { cobalt, coral, mint }

MarqueePen marqueePen(int index) => MarqueePen.values[index % MarqueePen.values.length];

// ---------------------------------------------------------------------------
// Folio and Doodle
// ---------------------------------------------------------------------------

enum Audience { teacher, student }

/// One line of a scripted chat. [chips] are values shown as variable tags under the text.
class ChatLine {
  const ChatLine.me(this.text) : fromAi = false, chips = const [];
  const ChatLine.ai(this.text, {this.chips = const []}) : fromAi = true;

  final bool fromAi;
  final String text;
  final List<String> chips;
}

String get folioChatContext => t.landing.chats.folio.context;
List<ChatLine> get folioChat {
  final c = t.landing.chats.folio;
  return [
    ChatLine.me(c.ask),
    ChatLine.ai(c.reply, chips: const ['R = 18 Ω', 'R = 24 Ω', 'R = 30 Ω']),
    ChatLine.me(c.keep),
    ChatLine.ai(c.added),
  ];
}

String get doodleChatContext => t.landing.chats.doodle.context;
List<ChatLine> get doodleChat {
  final c = t.landing.chats.doodle;
  return [ChatLine.me(c.stuck), ChatLine.ai(c.slow), ChatLine.me(c.values), ChatLine.ai(c.formula)];
}

/// One moment in a chat's playback: from [atMs] after it starts, the first [visible]
/// lines show, and the typing dots sit in the slot of line [typingAt] (if any).
class ChatBeat {
  const ChatBeat(this.atMs, this.visible, [this.typingAt]);

  final int atMs;
  final int visible;
  final int? typingAt;

  @override
  bool operator ==(Object other) => other is ChatBeat && other.atMs == atMs && other.visible == visible && other.typingAt == typingAt;

  @override
  int get hashCode => Object.hash(atMs, visible, typingAt);

  @override
  String toString() => 'ChatBeat($atMs, $visible, $typingAt)'; // i18n-ignore
}

/// The wireframe's playback: lines arrive 700 ms apart, starting at 200 ms; before each
/// AI line the typing dots show for 900 ms. With reduced motion every line shows at once.
List<ChatBeat> chatSchedule(List<ChatLine> lines, {required bool reduced}) {
  final beats = <ChatBeat>[];
  var t = 200;
  for (var i = 0; i < lines.length; i++) {
    if (lines[i].fromAi && !reduced) {
      beats.add(ChatBeat(t, i, i));
      t += 900;
    }
    beats.add(ChatBeat(t, i + 1));
    if (!reduced) t += 700;
  }
  return beats;
}

// ---------------------------------------------------------------------------
// How it works
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// Feature bento
// ---------------------------------------------------------------------------

/// The tags on the Question banks block, with how many questions each holds.
List<(String, int)> get bankTags {
  const counts = [42, 36, 28, 19, 31, 210, 264];
  final names = t.landing.bento.banks.tags;
  return [for (final (i, count) in counts.indexed) (names[i], count)];
}

/// The Variants block cycles these: resistance every 2.4 s, current every 2.7 s.
const variantResistances = ['12 Ω', '18 Ω', '24 Ω', '30 Ω'];
const variantCurrents = ['0.5 A', '0.25 A', '2 A', '1.5 A'];

/// Bar heights (0..1) for the Reports block; the last bar is this term.
const reportBars = [.40, .62, .48, .78, .70, .88];

class PlanSlot {
  const PlanSlot(this.time, this.className, this.topic);
  final String time;
  final String className;
  final String topic;
}

List<PlanSlot> get tomorrowPlan {
  final topics = t.landing.bento.plans.topics;
  return [PlanSlot('09:30', '10 B', topics[0]), PlanSlot('11:00', '9 A', topics[1]), PlanSlot('14:00', '10 A', topics[2])];
}

enum AttendanceMark { present, late, absent }

const attendanceCells = 30;

/// The attendance grid's pattern: two late, one absent, the rest present.
AttendanceMark attendanceAt(int n) => switch (n) {
  7 || 19 => AttendanceMark.late,
  23 => AttendanceMark.absent,
  _ => AttendanceMark.present,
};

// ---------------------------------------------------------------------------
// For students
// ---------------------------------------------------------------------------

String get studentQuestionPlace => t.landing.studentDemo.place;
String get studentQuestionTime => t.landing.studentDemo.time;

/// The question, as text and variable runs (variables are set as tags).
List<(String, bool)> get studentQuestion => valueRuns(
  (r, c) => t.landing.studentDemo.question(resistance: r, current: c),
  resistance: '12 Ω',
  current: '0.5 A',
);

class StudentOption {
  const StudentOption(this.key, this.answer, {this.correct = false});
  final String key;
  final String answer;
  final bool correct;
}

const studentOptions = [StudentOption('A', '24 V'), StudentOption('B', '6 V', correct: true), StudentOption('C', '12.5 V')];

/// Doodle's scripted reply to a tapped option: it starts from what went right and hints
/// before it answers.
String doodleReplyFor(StudentOption option) {
  final r = t.landing.studentDemo.reply;
  if (option.correct) return r.right;
  if (option.answer.contains('24')) return r.close;
  return r.miss;
}

// ---------------------------------------------------------------------------
// Closing and footer
// ---------------------------------------------------------------------------
