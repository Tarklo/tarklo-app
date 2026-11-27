// Copy and scripted illustrations for the public landing page (/welcome).
//
// The page uses no API. Everything here is marketing copy from the wireframe
// (tarklo-design/previews/wireframes/desktop/common/landing.html). The chats and the
// Pilo demo are marketing illustrations played from these scripts; they are not live AI.
//
// Before shipping, confirm [heroClaims] and fill the footer's [pendingFooterColumns]
// (previews/README.md, WireframeDesktopCommonLanding).

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// The page sections the nav links scroll to.
enum LandingSection {
  ais('Zuro and Pilo'),
  how('How it works'),
  features('What it does'),
  students('For students');

  const LandingSection(this.label);
  final String label;
}

// ---------------------------------------------------------------------------
// Language picker
// ---------------------------------------------------------------------------

class LandingLanguage {
  const LandingLanguage(this.code, this.native, this.english);

  final String code;

  /// The name in its own script ("हिन्दी").
  final String native;

  /// The English name, shown small beside it ("Hindi").
  final String english;
}

const landingLanguages = [
  LandingLanguage('en', 'English', 'English'),
  LandingLanguage('hi', 'हिन्दी', 'Hindi'),
  LandingLanguage('mr', 'मराठी', 'Marathi'),
  LandingLanguage('ta', 'தமிழ்', 'Tamil'),
];

LandingLanguage landingLanguage(String code) => landingLanguages.firstWhere((l) => l.code == code, orElse: () => landingLanguages.first);

// ---------------------------------------------------------------------------
// Hero
// ---------------------------------------------------------------------------

const heroEyebrowBadge = 'Meet Zuro and Pilo';
const heroEyebrow = 'One classroom for teachers and students';
const heroHeadlineLead = 'Teaching is more than ';
const heroHeadlineMark = 'paperwork.';
const heroLede =
    'Tarklo makes the papers, drafts the marking and writes the reports, so teachers get their evenings back. '
    'Students get a patient tutor that helps them reason it out, one step at a time.';

/// The three claims under the hero buttons, worded exactly as the wireframe.
/// To be confirmed before shipping.
const heroClaims = ['Free to start', 'English, हिन्दी, मराठी, தமிழ்', 'Web, Android and iOS'];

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

const marqueeJobs = ['Question papers', 'Fresh variants', 'Marking and feedback', 'Report cards', 'Attendance', 'Lesson plans', 'Question banks', 'One-to-one tutoring'];

/// The pen dot after each job: cobalt, coral, mint, repeating.
enum MarqueePen { cobalt, coral, mint }

MarqueePen marqueePen(int index) => MarqueePen.values[index % MarqueePen.values.length];

// ---------------------------------------------------------------------------
// Zuro and Pilo
// ---------------------------------------------------------------------------

const aisOverline = 'Two AIs, one classroom';
const aisTitle = 'Zuro works with the teacher. Pilo sits with the student.';
const aisLede = 'They never swap places. Zuro drafts and the teacher decides. Pilo hints and the student works it out.';

enum Audience { teacher, student }

class AiPoint {
  const AiPoint(this.icon, this.text);
  final IconData icon;
  final String text;
}

const zuroTag = 'Your sharp colleague in the staff room';
const zuroPoints = [
  AiPoint(LucideIcons.fileText, 'Builds a paper from your question bank in minutes'),
  AiPoint(LucideIcons.copy, 'Makes fresh variants of any question, with the changes marked'),
  AiPoint(LucideIcons.penLine, 'Drafts marks and feedback. You check, tweak and release'),
  AiPoint(LucideIcons.chartColumn, "Writes report cards from the term's real work"),
];

const piloTag = 'A patient older classmate, any time';
const piloPoints = [
  AiPoint(LucideIcons.lightbulb, 'Gives a hint before it ever gives an answer'),
  AiPoint(LucideIcons.messageCircle, 'Asks what you tried, and starts from what you got right'),
  AiPoint(LucideIcons.footprints, 'Goes one step at a time, at your pace'),
  AiPoint(LucideIcons.languages, 'Explains in the language you think in'),
];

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

const howOverline = 'How it works';
const howTitle = 'Make it. Mark it. Watch them grow.';

class HowStep {
  const HowStep(this.title, this.body);
  final String title;
  final String body;
}

const howSteps = [
  HowStep('Make', 'Pick questions from your bank or ask Zuro. Variants keep every student honest without extra work.'),
  HowStep('Mark', 'Students submit on paper or on screen. Zuro drafts marks and feedback; you check and release.'),
  HowStep('Grow', 'Pilo picks up where each student got stuck, and you see who needs you before the next class.'),
];

// ---------------------------------------------------------------------------
// Feature bento
// ---------------------------------------------------------------------------

const featuresOverline = 'What it does';
const featuresTitle = 'Everything between the lesson and the report card.';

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

const studentsOverline = 'For students';
const studentsTitle = 'One question at a time. No red badges.';
const studentsLede = 'Student screens stay calm on purpose. Tap an answer to see how Pilo responds.';
const studentsPoints = ['One task per screen, with how long it takes', 'Feedback starts with what went right', '"Due Thursday", never "overdue"'];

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

const closingTitle = 'Give your evenings back.';
const closingLede = 'Set up your first class in a few minutes. Bring your own questions, or start with Zuro.';

const footerLine = 'Teaching is more than paperwork. Tarklo, read as तर्क लो: reason it out.';
const footerMadeFor = 'Made for teachers and students';

const footerProduct = [
  ('Zuro for teachers', LandingSection.ais),
  ('Pilo for students', LandingSection.students),
  ('What it does', LandingSection.features),
  ('How it works', LandingSection.how),
];

/// Footer links that have no destination yet. Fill before shipping.
const pendingFooterColumns = [
  ('Company', ['About', 'Contact', 'Careers']),
  ('Help', ['Help centre', 'Privacy policy', 'Terms']),
];
