// Copy and scripted illustrations for the public landing page (/welcome).
//
// The page uses no API. Everything here is marketing copy from the wireframe
// (tarklo-design/previews/wireframes/desktop/common/landing.html). The chats and the
// Pilo demo are marketing illustrations played from these scripts; they are not live AI.
//
// Before shipping, confirm [heroClaims] and fill the footer's [pendingFooterColumns]
// (previews/README.md, WireframeDesktopCommonLanding).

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

/// The icon in front of each Zuro and Pilo point. The words are in the `landing/ais.json` files.
const zuroPointIcons = [LucideIcons.fileText, LucideIcons.copy, LucideIcons.penLine, LucideIcons.chartColumn];
const piloPointIcons = [LucideIcons.lightbulb, LucideIcons.messageCircle, LucideIcons.footprints, LucideIcons.languages];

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

const sheetStudent = 'Diya S. · Class 10 B';
const sheetTest = "Unit test · Ohm's law";
const sheetMark = '8/10';

const deskProgressTitle = '2 of 5 done today';
const deskProgressLine = 'Then the evening is yours';
const deskProgress = 2 / 5;

const deskZuroLine = 'I made 3 variants of Q4 for 10 B. Keep, edit or discard?';
const deskZuroChips = ['Keep all', 'Edit', 'Discard'];
const deskPiloWith = 'with Kabir · Q4';
const deskPiloLine = 'What did you get for the current? Try I = V / R.';

// ---------------------------------------------------------------------------
// Marquee
// ---------------------------------------------------------------------------

/// The pen dot after each job: cobalt, coral, mint, repeating.
enum MarqueePen { cobalt, coral, mint }

MarqueePen marqueePen(int index) => MarqueePen.values[index % MarqueePen.values.length];

// ---------------------------------------------------------------------------
// Zuro and Pilo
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

const zuroChatContext = 'Class 10 B · Physics';
const zuroChat = [
  ChatLine.me('Make 3 variants of Q4 for tomorrow.'),
  ChatLine.ai('Done. I changed only the numbers, so the method stays the same.', chips: ['R = 18 Ω', 'R = 24 Ω', 'R = 30 Ω']),
  ChatLine.me('Keep all three.'),
  ChatLine.ai("Added to tomorrow's paper. That's 3 of 5 done."),
];

const piloChatContext = "Physics · Ohm's law";
const piloChat = [
  ChatLine.me("I don't get Q4."),
  ChatLine.ai("Let's take it slowly. Which two values does the question give you?"),
  ChatLine.me('R = 12 Ω and I = 0.5 A'),
  ChatLine.ai('Right, both of them. Now, which formula links V, I and R?'),
];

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
  String toString() => 'ChatBeat($atMs, $visible, $typingAt)';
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

const bankTags = [("Ohm's law", 42), ('Refraction', 36), ('Lens formula', 28), ('Electric power', 19), ('Magnetism', 31), ('Class 9', 210), ('Class 10', 264)];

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

const tomorrowPlan = [PlanSlot('09:30', '10 B', 'Refraction, part 2'), PlanSlot('11:00', '9 A', 'The lens formula'), PlanSlot('14:00', '10 A', 'Unit test review')];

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

const studentQuestionPlace = 'Physics · Question 4 of 10';
const studentQuestionTime = 'About 3 min';

/// The question, as text and variable runs (variables are set as tags).
const studentQuestion = [('A wire has resistance ', false), ('12 Ω', true), (' and carries ', false), ('0.5 A', true), ('. What is the voltage across it?', false)];

class StudentOption {
  const StudentOption(this.key, this.answer, {this.correct = false});
  final String key;
  final String answer;
  final bool correct;
}

const studentOptions = [StudentOption('A', '24 V'), StudentOption('B', '6 V', correct: true), StudentOption('C', '12.5 V')];

/// Pilo's scripted reply to a tapped option: it starts from what went right and hints
/// before it answers.
String piloReplyFor(StudentOption option) {
  if (option.correct) return 'Yes. 0.5 × 12 = 6, so the voltage is 6 V. Nicely done.';
  if (option.answer.contains('24')) return 'Close. You divided 12 by 0.5. Try multiplying instead: V = I × R.';
  return 'Not quite. Which formula links V, I and R?';
}

// ---------------------------------------------------------------------------
// Closing and footer
// ---------------------------------------------------------------------------

