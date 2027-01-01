import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';

/// Parses, serialises and parses again; the two serialisations must match.
void expectRoundTrip<T>(Map<String, dynamic> json, T Function(Map<String, dynamic>) fromJson, Map<String, dynamic> Function(T) toJson) {
  final first = toJson(fromJson(json));
  final second = toJson(fromJson(first));
  expect(second, first);
}

void main() {
  group('QuestionSummary', () {
    final natJson = <String, dynamic>{
      'type': 'nat',
      'id': 41,
      'bankId': 3,
      'bankName': 'Electricity',
      'text': 'A 2 Ω resistor carries 3 A. What is the voltage?',
      'points': 2.0,
      'difficulty': ' Medium ',
      'tags': ['ohm'],
      'options': null,
      'answerIndex': null,
      'answerIndices': null,
      'answer': '6 V',
      'idealAnswer': null,
      'criteria': null,
      'hasVariables': true,
      'updatedAt': '2026-11-20T09:30:00Z',
    };

    test('parses nulls, mixed number types and loose difficulty', () {
      final q = QuestionSummary.fromJson(natJson);
      expect(q.type, QuestionType.nat);
      expect(q.type.label, 'Numerical');
      expect(q.type.iconName, 'hash');
      expect(q.points, 2);
      expect(q.difficulty, Difficulty.medium);
      expect(q.options, isEmpty);
      expect(q.answerIndices, isEmpty);
      expect(q.criteria, isEmpty);
      expect(q.answerIndex, isNull);
      expect(q.idealAnswer, isNull);
      expect(q.answer, '6 V');
      expect(q.updatedAt.isAtSameMomentAs(DateTime.utc(2026, 11, 20, 9, 30)), isTrue);
      expect(q.updatedAt.isUtc, isFalse);
      expect(q.ref, const QuestionRef(type: QuestionType.nat, questionId: 41));
    });

    test('missing keys and unknown enums fall back safely', () {
      final q = QuestionSummary.fromJson({'type': 'matching', 'id': 7, 'difficulty': 'brutal'});
      expect(q.type, QuestionType.subjective);
      expect(q.difficulty, Difficulty.none);
      expect(q.tags, isEmpty);
      expect(q.text, '');
    });

    test('round-trips', () {
      expectRoundTrip(natJson, QuestionSummary.fromJson, (q) => q.toJson());
      final mcq = QuestionSummary.fromJson({
        ...natJson,
        'type': 'mcq',
        'options': ['Voltmeter', 'Ammeter'],
        'answerIndex': 1,
        'answer': null,
      });
      expect(mcq.toJson()['answerIndex'], 1);
      expect(mcq.toJson()['answer'], isNull);
      expectRoundTrip(mcq.toJson(), QuestionSummary.fromJson, (q) => q.toJson());
    });
  });

  group('ReportOverview', () {
    final json = <String, dynamic>{
      'classes': [
        {'id': 12, 'name': '10 A', 'studentCount': 32},
      ],
      'weeks': 12,
      'from': '2026-09-07',
      'to': '2026-11-26',
      'average': 71.4,
      'averageChange': -2,
      'onTimeRate': null,
      'onTimeChange': null,
      'answersMarked': 410,
      'autoMarked': 300,
      'weekly': [
        {
          'weekStart': '2026-11-23',
          'overall': 68.5,
          'byClass': [
            {'classId': 12, 'average': null},
          ],
        },
      ],
      'chapters': [
        {'bankId': 3, 'name': 'Electricity', 'average': 54.2, 'answered': 96},
      ],
      'weakestChapter': {'bankId': 3, 'name': 'Electricity', 'average': 54.2, 'classId': null, 'className': ''},
      'latestTest': null,
      'byType': {'mcq': 80, 'msq': 61.5, 'nat': null, 'subjective': 58.1},
      'watchlist': [
        {
          'student': {'id': 'u-1', 'name': 'Kabir Shah', 'initials': 'KS'},
          'classId': 12,
          'className': '10 A',
          'average': 52.0,
          'drop': 19.4,
          'trend': [70, null, 55.5],
          'weakestChapter': 'Electricity',
        },
      ],
    };

    test('parses dates, nullable pct and nested objects', () {
      final report = ReportOverview.fromJson(json);
      expect(report.from, DateTime(2026, 9, 7));
      expect(report.weekly.single.weekStart, DateTime(2026, 11, 23));
      expect(report.averageChange, -2.0);
      expect(report.onTimeRate, isNull);
      expect(report.weekly.single.byClass.single.average, isNull);
      expect(report.weakestChapter!.classId, isNull);
      expect(report.latestTest, isNull);
      expect(report.byType.of(QuestionType.mcq), 80.0);
      expect(report.byType.nat, isNull);
      expect(report.watchlist.single.trend, [70.0, 55.5]);
    });

    test('round-trips with dates as YYYY-MM-DD', () {
      final out = ReportOverview.fromJson(json).toJson();
      expect(out['from'], '2026-09-07');
      expect((out['weekly'] as List).single['weekStart'], '2026-11-23');
      expectRoundTrip(json, ReportOverview.fromJson, (r) => r.toJson());
    });
  });

  group('AssignmentDetail', () {
    final json = <String, dynamic>{
      'id': 9,
      'classId': 12,
      'className': '10 A',
      'title': 'Lens worksheet',
      'dueAt': '2026-11-25T18:30:00Z',
      'status': 'to_mark',
      'points': 10,
      'questionCount': 2,
      'typeMix': {'mcq': 1, 'msq': 0, 'nat': 0, 'subjective': 1},
      'studentCount': 30,
      'handedIn': 27,
      'late': 2,
      'missing': 3,
      'toMark': 20,
      'released': 0,
      'createdAt': '2026-11-18T08:00:00Z',
      'assignedAt': '2026-11-18T08:05:00Z',
      'instructions': 'Show working.',
      'allowLate': false,
      'shuffle': true,
      'doodleHints': false,
      'showAnswers': true,
      'sourcePaperId': null,
      'questions': [
        {
          'id': 100,
          'position': 1,
          'type': 'mcq',
          'sourceQuestionId': 41,
          'bankId': 3,
          'bankName': 'Light',
          'text': 'Which lens converges light?',
          'points': 2,
          'difficulty': 'easy',
          'options': ['Concave', 'Convex'],
          'answerIndex': 1,
          'answerIndices': [],
          'answer': null,
          'idealAnswer': null,
          'criteria': [],
        },
        {
          'id': 101,
          'position': 2,
          'type': 'subjective',
          'sourceQuestionId': 7,
          'bankId': 3,
          'bankName': 'Light',
          'text': 'Explain refraction.',
          'points': 8,
          'difficulty': '',
          'options': [],
          'answerIndex': null,
          'answerIndices': [],
          'answer': null,
          'idealAnswer': 'Light bends when…',
          'criteria': ['Mentions speed change', 'Draws normal'],
        },
      ],
      'students': [
        {
          'student': {'id': 'u-1', 'name': 'Kabir Shah', 'initials': 'KS'},
          'rollNo': '01',
          'status': 'in',
          'submittedAt': '2026-11-24T10:00:00Z',
          'score': null,
          'percent': null,
          'toMark': 1,
          'released': false,
        },
      ],
    };

    test('parses summary and detail fields', () {
      final detail = AssignmentDetail.fromJson(json);
      expect(detail.status, AssignmentStatus.toMark);
      expect(detail.typeMix.total, 2);
      expect(detail.allowLate, isFalse);
      expect(detail.sourcePaperId, isNull);
      expect(detail.questions.first.answerIndex, 1);
      expect(detail.questions.last.difficulty, Difficulty.none);
      expect(detail.questions.last.criteria, hasLength(2));
      expect(detail.students.single.status, SubmissionStatus.handedIn);
      expect(detail.students.single.score, isNull);
    });

    test('copyWith keeps the detail type and its fields', () {
      final AssignmentSummary edited = AssignmentDetail.fromJson(json).copyWith(title: 'Lens worksheet v2', toMark: 19);
      expect(edited, isA<AssignmentDetail>());
      edited as AssignmentDetail;
      expect(edited.title, 'Lens worksheet v2');
      expect(edited.toMark, 19);
      expect(edited.questions, hasLength(2));
      expect(edited.instructions, 'Show working.');
    });

    test('round-trips', () => expectRoundTrip(json, AssignmentDetail.fromJson, (d) => d.toJson()));
  });

  group('ChatMessage', () {
    final json = <String, dynamic>{
      'id': 5,
      'role': 'folio',
      'text': 'Here are three questions.',
      'steps': ['Read the chapter', 'Picked weak spots'],
      'card': {
        'kind': 'questions',
        'items': [
          {'text': 'What is a lens?', 'points': 2},
        ],
      },
      'sources': ['Light.pdf'],
      'createdAt': '2026-11-26T05:00:00Z',
    };

    test('parses a card', () {
      final message = ChatMessage.fromJson(json);
      expect(message.role, ChatRole.folio);
      expect(message.card!.kind, ChatCardKind.questions);
      expect(message.card!.items.single['points'], 2);
      expect(message.steps, hasLength(2));
    });

    test('unknown card kind and missing card are safe', () {
      expect(
        ChatMessage.fromJson({
          ...json,
          'card': {'kind': 'chart', 'items': null},
        }).card!.kind,
        ChatCardKind.unknown,
      );
      expect(ChatMessage.fromJson({...json, 'card': null}).card, isNull);
    });

    test('round-trips', () => expectRoundTrip(json, ChatMessage.fromJson, (m) => m.toJson()));
  });

  group('MarksGrid', () {
    final json = <String, dynamic>{
      'assignments': [
        {'id': 9, 'title': 'Lens worksheet', 'dueAt': '2026-11-25T18:30:00Z', 'points': 10},
        {'id': 10, 'title': 'Draft quiz', 'dueAt': null, 'points': 5},
      ],
      'rows': [
        {
          'student': {'id': 'u-1', 'name': 'Kabir Shah', 'initials': 'KS'},
          'rollNo': '01',
          'cells': [
            {'assignmentId': 9, 'score': 7.5, 'percent': 75, 'status': 'late'},
            {'assignmentId': 10, 'score': null, 'percent': null, 'status': 'none'},
          ],
          'average': 75,
        },
      ],
      'classAverage': null,
    };

    test('parses scores, nullable pct and statuses', () {
      final grid = MarksGrid.fromJson(json);
      expect(grid.assignments.last.dueAt, isNull);
      final cells = grid.rows.single.cells;
      expect(cells.first.score, 7.5);
      expect(cells.first.percent, 75.0);
      expect(cells.first.status, SubmissionStatus.late);
      expect(cells.last.score, isNull);
      expect(cells.last.status, SubmissionStatus.none);
      expect(grid.classAverage, isNull);
    });

    test('round-trips', () => expectRoundTrip(json, MarksGrid.fromJson, (g) => g.toJson()));
  });

  group('request inputs', () {
    test('NewAssignmentInput omits null optionals and sends status', () {
      final body = NewAssignmentInput(
        classIds: const [12, 13],
        title: 'Lens worksheet',
        dueAt: DateTime.utc(2026, 11, 30, 12),
        assign: true,
        questions: [AssignmentQuestionInput.fromRef(const QuestionRef(type: QuestionType.mcq, questionId: 41))],
      ).toJson();
      expect(body.containsKey('instructions'), isFalse);
      expect(body.containsKey('sourcePaperId'), isFalse);
      expect(body['dueAt'], '2026-11-30T12:00:00.000Z');
      expect(body['status'], 'assigned');
      expect(body['allowLate'], isTrue);
      expect(body['questions'], [
        {'type': 'mcq', 'questionId': 41},
      ]);
    });

    test('patches only send what changed', () {
      expect(const PaperPatch(status: PaperStatus.ready).toJson(), {'status': 'ready'});
      expect(const AssignmentPatch(assign: true).toJson(), {'status': 'assigned'});
      expect(const ClassPatch(archived: true).toJson(), {'archived': true});
      expect(const MarkInput(score: 1.5).toJson(), {'score': 1.5});
    });

    test('answer inputs use the contract response shapes', () {
      expect(AnswerInput.msq(3, [0, 2]).toJson(), {
        'questionId': 3,
        'response': {
          'choices': [0, 2],
        },
      });
      expect(AnswerInput.nat(4, '6 V').toJson()['response'], {'value': '6 V'});
    });
  });
}
