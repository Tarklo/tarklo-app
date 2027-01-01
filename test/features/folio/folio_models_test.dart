import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/folio/state/folio_models.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

ChatSummary chat(int id, DateTime at) => ChatSummary(id: id, title: 'Chat $id', lastMessageAt: at, createdAt: at);

ChatMessage msg(int id, ChatRole role) => ChatMessage(id: id, role: role, text: 'm$id', createdAt: DateTime(2026));

void main() {
  group('groupChats', () {
    // Thursday 26 Nov 2026, mid-afternoon.
    final now = DateTime(2026, 11, 26, 15);

    test('puts chats in Today, Yesterday, This week (from Monday) and Earlier', () {
      final groups = groupChats([
        chat(1, DateTime(2026, 11, 26, 9)),
        chat(2, DateTime(2026, 11, 25, 22)),
        chat(3, DateTime(2026, 11, 23, 8)), // Monday
        chat(4, DateTime(2026, 11, 22, 20)), // Sunday, last week
        chat(5, DateTime(2026, 10, 2)),
      ], now: now);
      expect([for (final g in groups) g.age], ChatAge.values);
      final en = AppLocale.en.strings.folio.chats.groups;
      expect([for (final g in groups) g.label], [en.today, en.yesterday, en.thisWeek, en.earlier]);
      expect([for (final g in groups) g.label], ['Today', 'Yesterday', 'This week', 'Earlier']);
      expect(
        [for (final g in groups) g.chats.map((c) => c.id).toList()],
        [
          [1],
          [2],
          [3],
          [4, 5],
        ],
      );
    });

    test('sorts latest first inside a group and skips empty groups', () {
      final groups = groupChats([chat(1, DateTime(2026, 11, 26, 8)), chat(2, DateTime(2026, 11, 26, 14))], now: now);
      expect(groups, hasLength(1));
      expect(groups.single.chats.map((c) => c.id), [2, 1]);
    });

    test('on a Monday, Sunday is Yesterday and nothing else is this week', () {
      final monday = DateTime(2026, 11, 23, 10);
      expect(chatGroupFor(DateTime(2026, 11, 22, 23), monday), ChatAge.yesterday);
      expect(chatGroupFor(DateTime(2026, 11, 21, 23), monday), ChatAge.earlier);
    });
  });

  test('titleFromMessage keeps the first 60 characters on one line', () {
    expect(titleFromMessage('  Plan a lesson\n on lenses  '), 'Plan a lesson on lenses');
    final long = 'a' * 70;
    expect(titleFromMessage(long), 'a' * 60);
  });

  test('formatBytes reads like a file manager', () {
    expect(formatBytes(820), '820 B');
    expect(formatBytes(320 * 1024), '320 KB');
    expect(formatBytes(2516582), '2.4 MB');
    expect(formatBytes(3 * 1024 * 1024), '3 MB');
  });

  test('mimeTypeFor maps common teaching files', () {
    expect(mimeTypeFor('Syllabus.PDF'), 'application/pdf');
    expect(mimeTypeFor('worksheet.docx'), 'application/vnd.openxmlformats-officedocument.wordprocessingml.document');
    expect(mimeTypeFor('notes'), 'application/octet-stream');
  });

  test('documentForSource matches the document name before the page', () {
    final docs = [FolioDocument(id: 5, name: 'NCERT Physics Ch 10 · Light', createdAt: DateTime(2026))];
    expect(documentForSource('NCERT Physics Ch 10 · Light · p. 164', docs)?.id, 5);
    expect(documentForSource('Lab manual · p. 2', docs), isNull);
  });

  group('itemsFromMessages', () {
    test('a thread that ends on the teacher gets the not-connected notice', () {
      final items = itemsFromMessages([msg(1, ChatRole.teacher), msg(2, ChatRole.folio), msg(3, ChatRole.teacher)]);
      expect(items.map((i) => i.runtimeType), [TeacherItem, FolioItem, TeacherItem, NoticeItem]);
    });

    test('a thread Folio answered last has no notice', () {
      expect(itemsFromMessages([msg(1, ChatRole.teacher), msg(2, ChatRole.folio)]).whereType<NoticeItem>(), isEmpty);
      expect(itemsFromMessages(const []), isEmpty);
    });
  });

  group('card items', () {
    test('questions read text, marks and difficulty, numbering from 1', () {
      final q = QuestionCardItem.fromJson({'text': 'Find R.', 'marks': '2', 'difficulty': ' Medium '}, 1);
      expect((q.number, q.text, q.points, q.difficulty), (2, 'Find R.', 2, 'medium'));
      final numbered = QuestionCardItem.fromJson({'question': 'Q', 'number': 7, 'points': 1.5, 'type': 'NAT'}, 0);
      expect((numbered.number, numbered.text, numbered.points, numbered.type), (7, 'Q', 1.5, 'nat'));
    });

    test('students link to their report when Folio names the class', () {
      final s = StudentCardItem.fromJson({
        'student': {'id': 'u-1', 'name': 'Riya Pillai'},
        'classId': 7,
        'lines': ['35% on ray diagrams', 'Missed 1'],
      });
      expect((s.id, s.name, s.initials), ('u-1', 'Riya Pillai', 'RP'));
      expect(s.lines, ['35% on ray diagrams', 'Missed 1']);
      expect(s.reportLink, '/reports?class=7&student=u-1');
      expect(StudentCardItem.fromJson({'name': 'Om', 'summary': '41%'}).reportLink, isNull);
    });

    test('plan steps read a time and what happens', () {
      final p = PlanCardItem.fromJson({'at': '0–5', 'activity': 'Recall the mirror formula'});
      expect((p.time, p.text), ('0–5', 'Recall the mirror formula'));
    });
  });

  group('buildSuggestions', () {
    test('falls back to general starters without data', () {
      final s = buildSuggestions();
      expect(s.map((x) => x.kind), SuggestionKind.values);
      expect(s.every((x) => x.chip == null), isTrue);
    });

    test('points at the class, the batch to mark and the student who needs help', () {
      final today = HomeToday.fromJson({
        'teacher': {'firstName': 'Meera', 'lastName': 'Iyer', 'subjects': <String>[]},
        'date': '2026-11-26',
        'tasks': {'done': 0, 'total': 1, 'minutesLeft': 10},
        'nextUp': {'assignmentId': 41, 'title': 'Refraction worksheet', 'classId': 7, 'className': '10 B', 'toMark': 9, 'writtenToMark': 14, 'estimateMinutes': 20, 'sample': null},
        'tomorrow': {
          'date': '2026-11-27',
          'sessions': [
            {'id': 1, 'classId': 7, 'className': '10 B', 'subject': 'Physics', 'startsAt': '2026-11-27T09:30:00', 'durationMinutes': 40, 'title': 'The human eye', 'material': ''},
          ],
        },
        'needsYou': {
          'classId': 8,
          'className': '9 A',
          'bankId': 12,
          'chapter': 'electricity',
          'average': 48.0,
          'students': [
            {'id': 'u-1', 'name': 'Riya Pillai', 'initials': 'RP'},
          ],
        },
        'week': {'days': <Object>[], 'estimatedMinutesSaved': 0},
        'counts': {'classes': 2, 'students': 60, 'toMark': 9},
      });
      final s = buildSuggestions(today: today);
      expect(s.map((x) => x.text), [
        'Make a 20 mark test on electricity for 9 A',
        'Help me mark Refraction worksheet',
        'Plan tomorrow’s lesson: The human eye',
        'Why is Riya slipping on electricity?',
      ]);
      expect(s[1].sub, '14 written answers waiting');
      expect(s[1].chip?.kind, ContextChipKind.assignment);
      expect(s[3].chip?.id, 'u-1');
    });
  });

  test('phases map to the shared mascot states', () {
    expect(FolioPhase.idle.mascot, MascotState.ready);
    expect(FolioPhase.processing.mascot, MascotState.processing);
    expect(FolioPhase.waiting.mascot, MascotState.waiting);
    expect(FolioPhase.processing.busy, isTrue);
    expect(FolioPhase.waiting.busy, isFalse);
  });
}
