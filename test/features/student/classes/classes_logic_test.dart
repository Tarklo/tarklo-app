import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/classes/state/classes_logic.dart';
import 'package:tarklo/ui/ui.dart';

import 'fakes.dart';

StudentAssignment _w(Map<String, dynamic> j) => StudentAssignment.fromJson(j);

void main() {
  test('tabs and the URL', () {
    expect(StudentClassTab.fromWire('materials'), StudentClassTab.materials);
    expect(StudentClassTab.fromWire('nonsense'), StudentClassTab.stream);
    expect(StudentClassTab.fromWire(null), StudentClassTab.stream);
    expect(studentClassesLocation(), '/student/classes');
    expect(studentClassesLocation(classId: 4), '/student/classes?class=4');
    expect(studentClassesLocation(classId: 4, tab: StudentClassTab.people), '/student/classes?class=4&tab=people');
    expect(studentClassesLocation(code: 'K4X92Q'), '/student/classes?code=K4X92Q');
  });

  test('subjects take their icon and pen; marigold is never used', () {
    expect(subjectLook('Physics').icon, LucideIcons.zap);
    expect(subjectLook('Physics').tone, TkTone.cobalt);
    expect(subjectLook('Mathematics').tone, TkTone.mint);
    expect(subjectLook('Chemistry').icon, LucideIcons.flaskConical);
    expect(subjectLook('English').icon, LucideIcons.languages);
    for (final s in ['', 'Yoga', 'Astronomy club', 'Woodwork']) {
      expect(subjectLook(s).tone, isNot(TkTone.marigold));
      expect(subjectLook(s).tone, subjectLook(s).tone, reason: 'stable');
    }
  });

  test('class titles', () {
    expect(classTitle('10 B', 'Physics'), 'Physics · 10 B');
    expect(classTitle('10 B', ''), '10 B');
    expect(classTitle('Physics 10 B', 'Physics'), 'Physics 10 B');
  });

  test('codes normalise to six upper-case letters and digits', () {
    expect(normaliseCode('k4x-92q'), 'K4X92Q');
    expect(normaliseCode(' k4 x9 2q 77'), 'K4X92Q');
    expect(normaliseCode('ab'), 'AB');
  });

  test('to do counts only open work of the class', () {
    final all = [_w(work(1, 1, 'a')), _w(work(2, 1, 'b', status: 'in_progress')), _w(work(3, 1, 'c', status: 'marked', score: 5)), _w(work(4, 2, 'd'))];
    expect(toDoCount(all, 1), 2);
    expect(toDoCount(all, 3), 0);
    expect(toDoLabel(0), 'All done');
    expect(toDoLabel(2), '2 to do');
  });

  test('classwork lists open work soonest first, then the rest newest first', () {
    final all = [
      _w(work(1, 1, 'later', days: 5)),
      _w(work(2, 1, 'old marked', status: 'marked', days: -9, score: 4)),
      _w(work(3, 1, 'soon', days: 1)),
      _w(work(4, 1, 'recent handed in', status: 'handed_in', days: -1)),
      _w(work(5, 2, 'other class')),
    ];
    expect(classworkFor(all, 1).map((a) => a.title), ['soon', 'later', 'recent handed in', 'old marked']);
    expect(comingUp(all, 1).map((a) => a.title), ['soon', 'later']);
  });

  test('statuses stay calm: missed says what can still be done, never overdue', () {
    final missed = workStatus(_w(work(1, 1, 'm', status: 'missing', days: -3, lateUntil: at(2))));
    expect(missed.label, 'Missed');
    expect(missed.tone, isNot(TkTone.coral));
    expect(missed.note, startsWith('You can still hand it in until'));
    expect(workStatus(_w(work(1, 1, 'm', status: 'missing', days: -3))).note, isNull);
    final marked = workStatus(_w(work(1, 1, 'x', status: 'marked', score: 7)));
    expect(marked.label, '7 / 10');
    expect(marked.tone, TkTone.mint);
    expect(workStatus(_w(work(1, 1, 'x', status: 'in_progress'))).label, 'Started · 2 of 5');
    expect(workStatus(_w(work(1, 1, 'x', status: 'handed_in'))).label, 'Waiting for marks');
    for (final s in StudentAssignmentStatus.values) {
      expect(workStatus(_w(work(1, 1, 'x', status: s.wire))).label.toLowerCase(), isNot(contains('overdue')));
    }
  });

  test('the joined line names what is waiting', () {
    final w = [_w(work(1, 1, 'Ohm’s law practice', days: 0)), _w(work(2, 1, 'b', days: 3))];
    expect(waitingLine(w, 'Meera Iyer'), startsWith('Ohm’s law practice is waiting, due today'));
    expect(waitingLine(w, 'Meera Iyer'), endsWith('1 more after that.'));
    expect(waitingLine(const [], 'Meera Iyer'), 'Nothing is waiting yet. Homework from Meera Iyer shows up here.');
  });

  test('posts: pinned first, then newest first', () {
    final posts = [Post.fromJson(post(1, 1, 'old', days: -3)), Post.fromJson(post(2, 1, 'pin', days: -5, pinned: true)), Post.fromJson(post(3, 1, 'new'))];
    expect(pinnedFirst(posts).map((p) => p.body), ['pin', 'new', 'old']);
  });

  test('classmates comment by first name; teachers by full name', () {
    final k = ClassSummary.fromJson(klass(1, '10 B', 'Physics'));
    expect(commenterName(const UserRef(id: 't1', name: 'Meera Iyer', initials: 'MI'), k), 'Meera Iyer');
    expect(commenterName(const UserRef(id: 's2', name: 'Sana Qureshi', initials: 'SQ'), k), 'Sana');
    expect(
      commenterName(
        const UserRef(id: 's1', name: 'Aarav Shah', initials: 'AS'),
        k,
        meId: 's1',
      ),
      'You',
    );
  });

  test('the timetable folds sessions at the same time into one row', () {
    DateTime day(int weekday, int hour) => DateTime(2026, 11, 30 + weekday - 1, hour); // Mon 30 Nov 2026
    Session s(int id, int weekday, int hour, {String title = '', int classId = 1}) =>
        Session(id: id, classId: classId, startsAt: day(weekday, hour), durationMinutes: 45, title: title);
    final rows = timetableFor([s(1, 3, 10), s(2, 1, 10), s(3, 5, 10), s(4, 4, 12, title: 'Lab'), s(5, 2, 9, classId: 2)], 1);
    expect(rows, const [TimetableRow('Mon, Wed, Fri', '10:00'), TimetableRow('Lab · Thu', '12:00')]);
  });

  test('materials describe themselves and match post attachments', () {
    final file = ClassMaterial.fromJson(material(1, 1, 'Notes', 'file', upload: {'id': 5, 'name': 'notes.pdf', 'mimeType': 'application/pdf', 'sizeBytes': 2516582, 'url': ''}));
    final link = ClassMaterial.fromJson(material(2, 1, 'Simulator', 'link', url: 'https://www.phet.colorado.edu/x'));
    expect(materialMeta(file), startsWith('PDF · 2.4 MB · '));
    expect(materialMeta(link), startsWith('Link · phet.colorado.edu'));
    expect(fileSize(900), '900 B');
    expect(fileSize(20480), '20 KB');
    expect(materialNamed([file, link], 'NOTES.PDF'), file);
    expect(materialNamed([file, link], 'simulator'), link);
    expect(materialNamed([file, link], 'missing'), isNull);
  });
}
