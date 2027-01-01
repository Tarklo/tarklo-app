// Pure copy and routing rules for the student's Today, kept apart from the widgets so they can be tested.

import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart' show IconData;
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../api/api.dart';
import '../../../../i18n/app_locale.dart';
import '../../../../ui/ui.dart';
import 'today_text.dart';

/// Where an in-progress piece of work picks up.
class ResumePoint extends Equatable {
  const ResumePoint({required this.assignmentId, required this.doodleHints, this.questionId, this.position});

  final int assignmentId;
  final bool doodleHints;

  /// The first question without a saved answer; null when every question has one.
  final int? questionId;
  final int? position;

  @override
  List<Object?> get props => [assignmentId, doodleHints, questionId, position];
}

/// The first question (by position) with no saved, non-empty answer.
ResumePoint resumePointOf(StudentAssignmentDetail detail) {
  final questions = [...detail.questions]..sort((a, b) => a.position.compareTo(b.position));
  for (final q in questions) {
    final draft = q.draft;
    if (draft == null || draft.response.isEmpty) {
      return ResumePoint(assignmentId: detail.id, doodleHints: detail.doodleHints, questionId: q.id, position: q.position);
    }
  }
  return ResumePoint(assignmentId: detail.id, doodleHints: detail.doodleHints);
}

/// A button's words and where it goes.
typedef TodayAction = ({String label, String location});

/// The first homework's one primary action. In-progress work with Doodle hints on goes straight to the
/// next question with Doodle beside it; anything else opens the work.
TodayAction primaryActionFor(StudentAssignment item, ResumePoint? resume) {
  final work = '/student/assignments/${item.id}';
  if (item.status != StudentAssignmentStatus.inProgress) return (label: t.student.today.homework.start, location: work);
  final r = resume;
  if (r != null && r.assignmentId == item.id && r.doodleHints && r.questionId != null) {
    return (label: t.student.today.homework.continueQ(n: r.position ?? 0), location: '/student/doodle/question?assignment=${item.id}&question=${r.questionId}');
  }
  return (label: t.student.today.homework.continueWork, location: work);
}

/// "Thursday, 26 November. 3 things due this week. 4 days in a row."
String todayLine(TodayStudent today) {
  final parts = <String>[tkLongDate(today.date), weekLoadLine(today.week)];
  final streak = streakLine(today.streak);
  if (streak != null) parts.add(streak);
  return '${parts.join(t.student.today.line.join)}${t.student.today.line.end}';
}

/// What is still to hand in this week. Never says "overdue".
String weekLoadLine(TodayWeek week) {
  final left = week.due - week.handedIn;
  final f = t.student.today.line;
  if (week.due == 0) return f.none;
  if (left <= 0) return f.allHandedIn;
  return f.left(n: left);
}

String? streakLine(int streak) => switch (streak) {
  <= 0 => null,
  1 => t.student.today.line.streakStart,
  _ => t.student.today.line.streakDays(n: streak),
};

/// "Physics · Ms Iyer · Due today, 23:59 · 2 of 5 done".
String homeworkMeta(StudentAssignment h, {DateTime? now}) {
  final parts = <String>[
    classLabel(h.classSubject, h.className),
    if (h.teacherName.isNotEmpty) h.teacherName,
    todayDue(h.dueAt, now: now),
    if (h.status == StudentAssignmentStatus.inProgress) t.student.today.counts.done(done: h.answered, total: h.questionCount) else questionsText(h.questionCount),
  ];
  return parts.join(' · ');
}

/// The subject when there is one ("Physics"), else the class name.
String classLabel(String subject, String name) => subject.trim().isNotEmpty ? subject.trim() : name;

/// A class's pen: stable per class, so the same class wears the same colour on every student screen.
TkTone classTone(int classId) => const [TkTone.cobalt, TkTone.mint, TkTone.coral][classId % 3];

/// An icon for a subject; a book for anything not listed.
IconData subjectIcon(String subject) {
  final s = subject.toLowerCase();
  bool has(List<String> words) => words.any(s.contains);
  if (has(['physics'])) return LucideIcons.zap;
  if (has(['math', 'algebra', 'geometry'])) return LucideIcons.sigma;
  if (has(['chem'])) return LucideIcons.flaskConical;
  if (has(['bio', 'science'])) return LucideIcons.leaf;
  if (has(['history', 'civics', 'social'])) return LucideIcons.landmark;
  if (has(['geo'])) return LucideIcons.globe;
  if (has(['computer', 'coding'])) return LucideIcons.code;
  if (has(['english', 'hindi', 'tamil', 'language', 'sanskrit', 'french'])) return LucideIcons.bookOpenText;
  if (has(['music'])) return LucideIcons.music;
  if (has(['art'])) return LucideIcons.palette;
  return LucideIcons.bookOpen;
}

/// A doubt's status as a calm pill: answered and solved in mint, in class in cobalt, waiting in neutral.
({String label, IconData icon, TkTone tone}) doubtStatus(DoubtStatus status) => switch (status) {
  DoubtStatus.answered => (label: t.student.today.doubts.status.answered, icon: LucideIcons.check, tone: TkTone.mint),
  DoubtStatus.solved => (label: t.student.today.doubts.status.solved, icon: LucideIcons.checkCheck, tone: TkTone.mint),
  DoubtStatus.inClass => (label: t.student.today.doubts.status.inClass, icon: LucideIcons.usersRound, tone: TkTone.cobalt),
  DoubtStatus.withdrawn => (label: t.student.today.doubts.status.withdrawn, icon: LucideIcons.x, tone: TkTone.neutral),
  DoubtStatus.open => (label: t.student.today.doubts.status.waiting, icon: LucideIcons.clock, tone: TkTone.neutral),
};

/// Where a doubt came from: "Q3 · Ohm's law practice", "More time · Ray diagrams quiz", or the class.
String doubtContext(Doubt d) {
  final where = d.where;
  if (d.kind == DoubtKind.extension) return t.student.today.doubts.moreTime(name: where == null ? d.classInfo.name : where.assignmentTitle);
  if (where == null) return '${classLabel(d.classInfo.subject, d.classInfo.name)} · ${todayAgo(d.lastMessageAt)}';
  return where.position > 0 ? 'Q${where.position} · ${where.assignmentTitle}' : where.assignmentTitle;
}
