import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';

/// Parses, serialises and parses again; the two serialisations must match.
void expectRoundTrip<T>(Map<String, dynamic> json, T Function(Map<String, dynamic>) fromJson, Map<String, dynamic> Function(T) toJson) {
  final first = toJson(fromJson(json));
  final second = toJson(fromJson(first));
  expect(second, first);
}

Map<String, dynamic> summary(String type, int id, Map<String, dynamic> extra) => {
  'type': type,
  'id': id,
  'bankId': 3,
  'bankName': 'Electricity',
  'text': 'Q$id',
  'points': 2,
  'difficulty': 'easy',
  'tags': <String>[],
  'groupId': null,
  'position': 0,
  'preset': '',
  'working': {'policy': 'none', 'methodMarks': 0},
  'options': <String>[],
  'answerIndex': null,
  'answerIndices': <int>[],
  'answer': null,
  'idealAnswer': null,
  'criteria': <String>[],
  'criteriaPoints': <num>[],
  'expectedWords': null,
  'blanks': <Object>[],
  'left': <String>[],
  'right': <String>[],
  'pairs': <Object>[],
  'matchMode': null,
  'scoring': null,
  'items': <String>[],
  'title': '',
  'stimulus': '',
  'children': <Object>[],
  'hasVariables': false,
  'updatedAt': '2026-11-20T09:30:00Z',
  ...extra,
};

const kabir = {'id': 'u-1', 'name': 'Kabir Shah', 'initials': 'KS'};

void main() {
  group('ItemType', () {
    test('wire names, labels and icons', () {
      expect(QuestionType.fillBlank.wire, 'fill_blank');
      expect(QuestionType.fillBlank.pathSegment, 'fill-blank');
      expect(QuestionType.match.label, 'Match the following');
      expect(QuestionType.ordering.iconName, 'list-ordered');
      expect(ItemType.group.label, 'Question group');
      expect(ItemType.group.iconName, 'layers');
      expect(ItemType.fromWire('group'), ItemType.group);
      expect(ItemType.fromWire('match'), QuestionType.match);
      expect(ItemType.fromWire('nonsense'), QuestionType.subjective);
      expect(QuestionType.fromWire('group'), QuestionType.subjective);
      expect(ItemType.values, hasLength(8));
      expect(ItemType.group.order, 7);
      expect(ItemType.group.questionType, isNull);
      expect(QuestionType.ordering.isObjective, isTrue);
    });

    test('QuestionRef takes either kind and round-trips', () {
      const ref = QuestionRef(type: QuestionType.mcq, questionId: 1);
      expect(ref.type, ItemType.mcq);
      final group = QuestionRef.fromJson({'type': 'group', 'questionId': 9});
      expect(group.isGroup, isTrue);
      expect(group.toJson(), {'type': 'group', 'questionId': 9});
    });

    test('TypeMix counts the new types', () {
      final mix = TypeMix.fromJson({'mcq': 1, 'msq': 0, 'nat': 0, 'subjective': 2, 'fillBlank': 3, 'match': 1, 'ordering': 1, 'group': 2});
      expect(mix.count(QuestionType.fillBlank), 3);
      expect(mix.count(ItemType.group), 2);
      expect(mix.total, 10);
      expect(TypeMix.fromJson({'mcq': 1}).fillBlank, 0);
    });
  });

  group('QuestionSummary new types', () {
    final groupJson = summary('group', 5, {
      'text': '',
      'points': 7,
      'title': 'Circuit A',
      'stimulus': 'A 6 V cell drives the circuit below.',
      'children': [
        summary('fill_blank', 11, {
          'groupId': 5,
          'position': 1,
          'text': 'Current is measured in {{1}} with an {{2}}.',
          'blanks': [
            {
              'id': 1,
              'kind': 'text',
              'accepted': ['ampere', 'A'],
              'caseSensitive': false,
              'tolerance': 0,
            },
            {
              'id': 2,
              'kind': 'number',
              'accepted': ['2.5'],
              'caseSensitive': false,
              'tolerance': 0.1,
            },
          ],
        }),
        summary('match', 12, {
          'groupId': 5,
          'position': 2,
          'left': ['Voltmeter', 'Ammeter'],
          'right': ['Series', 'Parallel', 'Either'],
          'pairs': [
            [0, 1],
            [1, 0],
          ],
          'matchMode': 'one_to_one',
          'scoring': 'per_pair',
        }),
        summary('ordering', 13, {
          'groupId': 5,
          'position': 3,
          'items': ['Close switch', 'Read meter', 'Open switch'],
          'scoring': 'adjacent_pairs',
          'working': {'policy': 'required', 'methodMarks': 1},
        }),
        summary('subjective', 14, {
          'groupId': 5,
          'position': 4,
          'preset': 'essay',
          'idealAnswer': 'Because…',
          'criteria': ['States Ohm', 'Uses units'],
          'criteriaPoints': [1, 0.5],
          'expectedWords': {'min': 80, 'max': 120},
        }),
      ],
    });

    test('parses a group with each new type as children', () {
      final g = QuestionSummary.fromJson(groupJson);
      expect(g.type, ItemType.group);
      expect(g.isGroup, isTrue);
      expect(g.questionType, isNull);
      expect(g.ref, const QuestionRef(type: ItemType.group, questionId: 5));
      expect(g.title, 'Circuit A');
      expect(g.children, hasLength(4));
      expect(g.parts, hasLength(4));

      final fill = g.children[0];
      expect(fill.type, QuestionType.fillBlank);
      expect(fill.groupId, 5);
      expect(fill.position, 1);
      expect(fill.blanks.first.accepted, ['ampere', 'A']);
      expect(fill.blanks.last.kind, BlankKind.number);
      expect(fill.blanks.last.tolerance, 0.1);

      final match = g.children[1];
      expect(match.pairs, const [MatchPair(0, 1), MatchPair(1, 0)]);
      expect(match.matchMode, MatchMode.oneToOne);
      expect(match.scoring, Scoring.perPair);
      expect(match.right, hasLength(3));

      final order = g.children[2];
      expect(order.items.first, 'Close switch');
      expect(order.scoring, Scoring.adjacentPairs);
      expect(order.working, const WorkingPolicy(policy: WorkingMode.required, methodMarks: 1));

      final essay = g.children[3];
      expect(essay.preset, Preset.essay);
      expect(essay.criteriaPoints, [1.0, 0.5]);
      expect(essay.expectedWords, const WordRange(min: 80, max: 120));
    });

    test('missing new fields fall back to empty values', () {
      final q = QuestionSummary.fromJson({'type': 'mcq', 'id': 1, 'pairs': 'bad', 'working': null, 'preset': 'unknown'});
      expect(q.groupId, isNull);
      expect(q.preset, Preset.none);
      expect(q.working, WorkingPolicy.none);
      expect(q.pairs, isEmpty);
      expect(q.children, isEmpty);
      expect(q.matchMode, isNull);
      expect(q.scoring, isNull);
    });

    test('round-trips recursively', () {
      expectRoundTrip(groupJson, QuestionSummary.fromJson, (q) => q.toJson());
      final out = QuestionSummary.fromJson(groupJson).toJson();
      expect(((out['children'] as List)[1] as Map)['pairs'], [
        [0, 1],
        [1, 0],
      ]);
    });

    test('QuestionGroup parses its children', () {
      final group = QuestionGroup.fromJson({
        'id': 5,
        'bankId': 3,
        'bankName': 'Electricity',
        'title': 'Circuit A',
        'stimulus': 'A 6 V cell…',
        'difficulty': 'Medium',
        'tags': ['circuits'],
        'points': 7,
        'children': groupJson['children'],
        'createdAt': '2026-11-20T09:00:00Z',
        'updatedAt': '2026-11-20T09:30:00Z',
      });
      expect(group.children.map((c) => c.type), [QuestionType.fillBlank, QuestionType.match, QuestionType.ordering, QuestionType.subjective]);
      expect(group.difficulty, Difficulty.medium);
      expect(group.ref.toString(), 'group:5');
    });
  });

  group('per-type question DTOs', () {
    test('match DTO reads the server field names', () {
      final q = BankQuestion.parse(QuestionType.match, {
        'id': 12,
        'bankId': 3,
        'question': 'Match the meters.',
        'points': 2,
        'difficulty': '',
        'tags': [],
        'isActive': true,
        'groupId': null,
        'position': 0,
        'preset': '',
        'working': {'policy': 'optional', 'methodMarks': 0},
        'left': ['A', 'B'],
        'right': ['x', 'y'],
        'pairs': [
          [0, 1],
        ],
        'matchMode': 'many_to_many',
        'scoring': 'per_row',
        'createdAt': '2026-11-20T09:00:00Z',
        'updatedAt': '2026-11-20T09:30:00Z',
      });
      expect(q, isA<MatchQuestion>());
      q as MatchQuestion;
      expect(q.text, 'Match the meters.');
      expect(q.matchMode, MatchMode.manyToMany);
      expect(q.scoring, Scoring.perRow);
      expect(q.working.policy, WorkingMode.optional);
      expect(q.toJson().containsKey('variableConfig'), isFalse);
      expect(q.toInput().toJson()['pairs'], [
        [0, 1],
      ]);
    });

    test('subjective DTO keeps snake_case grading criteria', () {
      final q = SubjectiveQuestion.fromJson({
        'id': 14,
        'bankId': 3,
        'question': 'Explain.',
        'points': 4,
        'idealAnswer': 'Because…',
        'gradingCriteria': {
          'keywords': ['ohm'],
          'rubric_items': [
            {'description': 'States law', 'points': 2},
          ],
          'min_word_count': 40,
        },
        'expectedWords': null,
        'variableConfig': {},
      });
      expect(q.gradingCriteria.rubricItems.single.points, 2);
      expect(q.gradingCriteria.minWordCount, 40);
      expect(q.expectedWords, isNull);
      expect(q.toJson()['gradingCriteria'], {
        'keywords': ['ohm'],
        'rubric_items': [
          {'description': 'States law', 'points': 2},
        ],
        'min_word_count': 40,
      });
    });
  });

  group('assignment shapes', () {
    test('AssignmentDetail parses kind, late window and group parts', () {
      final detail = AssignmentDetail.fromJson({
        'id': 9,
        'classId': 12,
        'title': 'Circuits test',
        'kind': 'test',
        'lateUntil': '2026-11-28T18:30:00Z',
        'fromDoubtId': null,
        'estimatedMinutes': 11,
        'createdAt': '2026-11-18T08:00:00Z',
        'questions': [
          {
            'id': 100,
            'position': 1,
            'type': 'match',
            'sourceQuestionId': 12,
            'bankId': 3,
            'text': 'Match',
            'points': 2,
            'groupId': 5,
            'groupTitle': 'Circuit A',
            'stimulus': 'A 6 V cell…',
            'part': 'b',
            'left': ['A'],
            'right': ['x'],
            'pairs': [
              [0, 0],
            ],
            'matchMode': 'one_to_one',
            'scoring': 'all_or_nothing',
          },
        ],
      });
      expect(detail.kind, AssignmentKind.test);
      expect(detail.lateUntil!.isAtSameMomentAs(DateTime.utc(2026, 11, 28, 18, 30)), isTrue);
      expect(detail.estimatedMinutes, 11);
      final q = detail.questions.single;
      expect(q.part, 'b');
      expect(q.inGroup, isTrue);
      expect(q.scoring, Scoring.allOrNothing);
      expect(AssignmentSummary.fromJson({'kind': 'homework'}).kind, AssignmentKind.worksheet);
    });

    final studentJson = <String, dynamic>{
      'id': 9,
      'classId': 12,
      'className': '10 A',
      'title': 'Circuits',
      'dueAt': '2026-11-28T18:30:00Z',
      'points': 6,
      'questionCount': 2,
      'status': 'in_progress',
      'score': null,
      'percent': null,
      'answered': 1,
      'kind': 'worksheet',
      'estimatedMinutes': 9,
      'lateUntil': null,
      'teacherName': 'Ms Iyer',
      'classSubject': 'Physics',
      'fromDoubtId': null,
      'note': null,
      'instructions': '',
      'doodleHints': true,
      'questions': [
        {
          'id': 100,
          'position': 1,
          'type': 'match',
          'text': 'Match the meters.',
          'points': 2,
          'options': [],
          'groupId': null,
          'groupTitle': '',
          'stimulus': '',
          'part': '',
          'blankIds': [],
          'left': ['Voltmeter', 'Ammeter'],
          'right': [
            {'index': 1, 'text': 'Parallel'},
            {'index': 0, 'text': 'Series'},
          ],
          'items': [],
          'working': {'policy': 'none', 'methodMarks': 0},
          'preset': '',
          'expectedWords': null,
          'draft': {
            'response': {
              'pairs': [
                [0, 1],
              ],
            },
            'flagged': true,
          },
        },
        {
          'id': 101,
          'position': 2,
          'type': 'ordering',
          'text': 'Put the steps in order.',
          'points': 4,
          'items': [
            {'index': 2, 'text': 'Open switch'},
            {'index': 0, 'text': 'Close switch'},
            {'index': 1, 'text': 'Read meter'},
          ],
          'working': {'policy': 'required', 'methodMarks': 1},
          'draft': null,
        },
      ],
      'submission': null,
      'answerKey': [],
    };

    test('StudentQuestion match and ordering', () {
      final detail = StudentAssignmentDetail.fromJson(studentJson);
      expect(detail.status, StudentAssignmentStatus.inProgress);
      expect(detail.answered, 1);
      expect(detail.teacherName, 'Ms Iyer');
      expect(detail.note, '');
      final match = detail.questions.first;
      expect(match.type, QuestionType.match);
      expect(match.left, ['Voltmeter', 'Ammeter']);
      expect(match.right.map((o) => o.index), [1, 0]);
      expect(match.draft!.flagged, isTrue);
      expect(match.draft!.parsed.pairs, const [MatchPair(0, 1)]);
      final order = detail.questions.last;
      expect(order.items.map((i) => i.text), ['Open switch', 'Close switch', 'Read meter']);
      expect(order.items.first.index, 2);
      expect(order.working.policy, WorkingMode.required);
      expect(order.draft, isNull);
    });

    test('student detail round-trips', () => expectRoundTrip(studentJson, StudentAssignmentDetail.fromJson, (d) => d.toJson()));

    test('released answers carry criteria, autoScore and attachments', () {
      final submission = StudentSubmission.fromJson({
        'submittedAt': '2026-11-27T10:00:00Z',
        'released': true,
        'note': 'Good work.',
        'answers': [
          {
            'questionId': 101,
            'response': {
              'text': 'Ohm…',
              'attachments': [77],
            },
            'score': 3.5,
            'isCorrect': null,
            'feedback': '',
            'criteria': [
              {'text': 'States law', 'points': 2, 'met': true},
              {'text': 'Units', 'points': 1, 'met': false},
            ],
            'autoScore': 2.5,
            'attachments': [
              {'id': 77, 'name': 'working.jpg', 'mimeType': 'image/jpeg', 'sizeBytes': 2048, 'url': '/api/v1/uploads/77'},
            ],
          },
        ],
      });
      final answer = submission.answers.single;
      expect(submission.note, 'Good work.');
      expect(answer.criteria.first.met, isTrue);
      expect(answer.criteria.last.points, 1.0);
      expect(answer.autoScore, 2.5);
      expect(answer.attachments.single.isImage, isTrue);
      expect(answer.parsed.attachments, [77]);
    });

    test('MarkingAnswer working fields', () {
      final a = MarkingAnswer.fromJson({'answerId': 1, 'questionId': 100, 'student': kabir, 'autoScore': 1.5, 'attachments': [], 'workingMissing': true});
      expect(a.autoScore, 1.5);
      expect(a.workingMissing, isTrue);
      expect(a.attachments, isEmpty);
    });
  });

  group('doubts', () {
    final detailJson = <String, dynamic>{
      'id': 31,
      'kind': 'mark_query',
      'status': 'in_class',
      'student': kabir,
      'class': {'id': 12, 'name': '10 A', 'subject': 'Physics'},
      'where': {'assignmentId': 9, 'assignmentTitle': 'Circuits', 'questionId': 100, 'position': 1, 'questionText': 'Match the meters.'},
      'text': 'Why did I lose a mark?',
      'language': 'en',
      'textEnglish': null,
      'doodleNote': ['Tried hint 1'],
      'shareChat': true,
      'doodleChatId': 4,
      'messages': 2,
      'createdAt': '2026-11-26T08:00:00Z',
      'lastMessageAt': '2026-11-26T09:00:00Z',
      'answeredAt': null,
      'thread': [
        {'id': 1, 'author': kabir, 'role': 'student', 'text': 'Why?', 'createdAt': '2026-11-26T08:00:00Z'},
        {
          'id': 2,
          'author': {'id': 't-1', 'name': 'Asha Iyer', 'initials': 'AI'},
          'role': 'teacher',
          'text': 'See pair 2.',
          'createdAt': '2026-11-26T09:00:00Z',
        },
      ],
      'chat': [
        {'id': 8, 'role': 'doodle', 'text': 'Think about series.', 'hint': 1, 'createdAt': '2026-11-26T07:50:00Z'},
      ],
    };

    test('DoubtDetail parses thread, chat and where', () {
      final d = DoubtDetail.fromJson(detailJson);
      expect(d.kind, DoubtKind.markQuery);
      expect(d.status, DoubtStatus.inClass);
      expect(d.status.isOpen, isTrue);
      expect(d.classInfo.subject, 'Physics');
      expect(d.where!.questionId, 100);
      expect(d.thread.last.role, AuthorRole.teacher);
      expect(d.chat.single.role, DoodleRole.doodle);
      expect(d.chat.single.hint, 1);
      expect(d.answeredAt, isNull);
    });

    test('unknown enums and a missing where are safe', () {
      final d = Doubt.fromJson({...detailJson, 'kind': 'other', 'status': 'gone', 'where': null});
      expect(d.kind, DoubtKind.doubt);
      expect(d.status, DoubtStatus.open);
      expect(d.where, isNull);
    });

    test('round-trips', () => expectRoundTrip(detailJson, DoubtDetail.fromJson, (d) => d.toJson()));
  });

  group('TodayStudent', () {
    final json = <String, dynamic>{
      'firstName': 'Kabir',
      'date': '2026-11-26',
      'streak': 4,
      'homework': [
        {'id': 9, 'classId': 12, 'title': 'Circuits', 'status': 'in_progress', 'answered': 1, 'estimatedMinutes': 9},
      ],
      'justMarked': null,
      'posts': [
        {
          'class': {'id': 12, 'name': '10 A', 'subject': 'Physics'},
          'post': {'id': 3, 'author': kabir, 'title': 'Lab', 'body': 'Bring notebooks', 'attachmentName': '', 'pinned': true, 'createdAt': '2026-11-25T08:00:00Z'},
        },
      ],
      'timetable': [
        {
          'session': {'id': 7, 'classId': 12, 'className': '10 A', 'subject': 'Physics', 'startsAt': '2026-11-26T04:00:00Z', 'durationMinutes': 45, 'title': 'Ohm', 'material': ''},
          'attendance': null,
          'now': true,
        },
      ],
      'doubts': {
        'open': 1,
        'answered': 2,
        'latest': [
          {
            'id': 31,
            'kind': 'doubt',
            'status': 'answered',
            'student': kabir,
            'class': {'id': 12, 'name': '10 A', 'subject': 'Physics'},
            'text': 'Why?',
            'createdAt': '2026-11-26T08:00:00Z',
            'lastMessageAt': '2026-11-26T09:00:00Z',
          },
        ],
      },
      'week': {'handedIn': 2, 'due': 3, 'average': null},
    };

    test('parses homework as StudentAssignment and nested sections', () {
      final today = TodayStudent.fromJson(json);
      expect(today.date, DateTime(2026, 11, 26));
      final HomeworkItem hw = today.homework.single;
      expect(hw, isA<StudentAssignment>());
      expect(hw.status, StudentAssignmentStatus.inProgress);
      expect(today.justMarked, isNull);
      expect(today.posts.single.post.classId, 12);
      expect(today.posts.single.post.pinned, isTrue);
      expect(today.timetable.single.now, isTrue);
      expect(today.timetable.single.attendance, isNull);
      expect(today.doubts.latest.single.status, DoubtStatus.answered);
      expect(today.week.average, isNull);
    });

    test('round-trips', () => expectRoundTrip(json, TodayStudent.fromJson, (t) => t.toJson()));

    test('StudentProgress parses goal, streak and lost marks', () {
      final p = StudentProgress.fromJson({
        'classes': [
          {'id': 12, 'name': '10 A', 'subject': 'Physics'},
        ],
        'average': 72.5,
        'averageChange': null,
        'onTime': {'onTime': 8, 'total': 10, 'missed': 1},
        'streak': {'current': 4, 'best': 9},
        'lostMarks': [
          {'type': 'fill_blank', 'lost': 1.5, 'possible': 6},
        ],
        'activity': [
          {'date': '2026-11-25', 'count': 3},
        ],
        'goal': {'targetPercent': 85},
        'doodleMinutes': null,
      });
      expect(p.streak.best, 9);
      expect(p.lostMarks.single.type, QuestionType.fillBlank);
      expect(p.goal, const StudyGoal(targetPercent: 85));
      expect(p.activity.single.date, DateTime(2026, 11, 25));
    });

    test('HomeToday reads doubts and defaults when missing', () {
      expect(HomeToday.fromJson({'date': '2026-11-26'}).doubts.open, 0);
      final home = HomeToday.fromJson({
        'date': '2026-11-26',
        'doubts': {
          'open': 3,
          'students': [kabir],
          'topGroup': {
            'key': '12:100',
            'class': {'id': 12, 'name': '10 A'},
            'where': null,
            'count': 2,
            'students': [kabir],
            'doubtIds': [31, 32],
          },
        },
      });
      expect(home.doubts.topGroup!.doubtIds, [31, 32]);
      expect(home.doubts.topGroup!.classInfo.subject, '');
    });
  });

  group('settings', () {
    test('defaults when fields are missing', () {
      final s = UserSettings.fromJson(const {});
      expect(s.doodleSpeed, DoodleSpeed.normal);
      expect(s.englishLines, isFalse);
      expect(s.notifications.newHomework, isTrue);
      expect(s.notifications.quietFrom, '21:00');
      expect(s.notifications.quietTo, '07:00');
      expect(s.privacy.teachersSeeDoodleChats, isFalse);
      expect(s.goal, isNull);
      expect(s.family.weeklySummary, isFalse);
    });

    test('parses a full document', () {
      final s = UserSettings.fromJson({
        'firstName': 'Kabir',
        'doodleSpeed': 'fast',
        'notifications': {'newHomework': false, 'dueTomorrow': true, 'marks': true, 'doubtReplies': false, 'quietFrom': '22:00', 'quietTo': '06:30'},
        'privacy': {'teachersSeeDoodleChats': true, 'classmatesSeeFullName': false},
        'goal': {'targetPercent': 80},
        'family': {'weeklySummary': true},
      });
      expect(s.doodleSpeed, DoodleSpeed.fast);
      expect(s.notifications.newHomework, isFalse);
      expect(s.notifications.quietTo, '06:30');
      expect(s.goal!.targetPercent, 80);
      expect(s.family.weeklySummary, isTrue);
    });
  });

  group('classes additions', () {
    test('attendance sheet keeps unmarked as null', () {
      final sheet = AttendanceSheet.fromJson({
        'date': '2026-11-26',
        'session': null,
        'counts': {'present': 20, 'late': 1, 'absent': 2, 'unmarked': 9},
        'rows': [
          {
            'student': kabir,
            'rollNo': '01',
            'status': null,
            'monthRate': 92.5,
            'last5': ['present', null, 'late'],
          },
        ],
      });
      expect(sheet.counts.total, 32);
      expect(sheet.rows.single.status, isNull);
      expect(sheet.rows.single.last5, [AttendanceStatus.present, null, AttendanceStatus.late]);
    });

    test('ClassSummary muted and teacherName', () {
      final c = ClassSummary.fromJson({'id': 1, 'name': '10 A', 'teacher': kabir, 'muted': true, 'teacherName': 'Ms Iyer', 'createdAt': '2026-01-01T00:00:00Z'});
      expect(c.muted, isTrue);
      expect(c.teacherName, 'Ms Iyer');
    });
  });

  group('request bodies omit nulls', () {
    test('question inputs', () {
      expect(const McqInput(points: 2).toJson(), {'points': 2});
      expect(const FillBlankInput().toJson(), isEmpty);
      expect(const MatchInput().toJson(), isEmpty);
      expect(const OrderingInput().toJson(), isEmpty);
      expect(const SubjectiveInput(expectedWords: WordRange.clear).toJson(), {
        'expectedWords': {'min': 0, 'max': 0},
      });

      expect(
        const FillBlankInput(
          question: 'Current is measured in {{1}}.',
          points: 1,
          groupId: 5,
          working: WorkingPolicy(policy: WorkingMode.optional),
          blanks: [
            Blank(id: 1, accepted: ['ampere']),
          ],
        ).toJson(),
        {
          'question': 'Current is measured in {{1}}.',
          'points': 1,
          'groupId': 5,
          'working': {'policy': 'optional', 'methodMarks': 0},
          'blanks': [
            {
              'id': 1,
              'kind': 'text',
              'accepted': ['ampere'],
              'caseSensitive': false,
              'tolerance': 0.0,
            },
          ],
        },
      );
      expect(const MatchInput(left: ['A'], right: ['x'], pairs: [MatchPair(0, 0)], matchMode: MatchMode.manyToMany, scoring: Scoring.perRow, preset: Preset.none).toJson(), {
        'preset': '',
        'left': ['A'],
        'right': ['x'],
        'pairs': [
          [0, 0],
        ],
        'matchMode': 'many_to_many',
        'scoring': 'per_row',
      });
      expect(const OrderingInput(items: ['a', 'b'], scoring: Scoring.perPosition, difficulty: Difficulty.hard).toJson(), {
        'difficulty': 'hard',
        'items': ['a', 'b'],
        'scoring': 'per_position',
      });
      expect(const NatInput(answer: '6 V', tolerance: 0.1).toJson(), {'answer': '6 V', 'tolerance': 0.1});
    });

    test('groups, assignments, doubts and settings', () {
      expect(const NewGroupInput(title: 'Circuit A').toJson(), {'title': 'Circuit A', 'stimulus': ''});
      expect(const GroupPatch(stimulus: 'New').toJson(), {'stimulus': 'New'});
      expect(const AssignmentPatch(kind: AssignmentKind.quiz).toJson(), {'kind': 'quiz'});
      final body = NewAssignmentInput(
        classIds: const [12],
        title: 'Practice',
        kind: AssignmentKind.practiceSet,
        fromDoubtId: 31,
        questions: [AssignmentQuestionInput.fromRef(const QuestionRef(type: ItemType.group, questionId: 5))],
      ).toJson();
      expect(body['kind'], 'practice_set');
      expect(body['fromDoubtId'], 31);
      expect(body.containsKey('lateUntil'), isFalse);
      expect(body['questions'], [
        {'type': 'group', 'questionId': 5},
      ]);
      expect(const NewDoubtInput(classId: 12, text: 'Help').toJson(), {'classId': 12, 'text': 'Help'});
      expect(const UserSettingsPatch(englishLines: true).toJson(), {'englishLines': true});
      expect(const UserSettingsPatch(clearGoal: true).toJson(), {'goal': null});
      expect(const UserSettingsPatch(goal: StudyGoal(targetPercent: 90)).toJson(), {
        'goal': {'targetPercent': 90},
      });
    });

    test('answer inputs for every type', () {
      expect(AnswerInput.fillBlank(1, {1: 'ampere', 2: 'ohm'}).response, {
        'blanks': {'1': 'ampere', '2': 'ohm'},
      });
      expect(AnswerInput.match(2, const [MatchPair(0, 2), MatchPair(1, 3)]).response, {
        'pairs': [
          [0, 2],
          [1, 3],
        ],
      });
      expect(AnswerInput.ordering(3, [2, 0, 1]).response, {
        'order': [2, 0, 1],
      });
      expect(AnswerInput.mcq(4, 1).response, {'choice': 1});
      expect(AnswerInput.subjective(5, 'Ohm', attachments: [77]).response, {
        'text': 'Ohm',
        'attachments': [77],
      });
      expect(AnswerInput.nat(6, '6 V').withAttachments([8]).parsed.attachments, [8]);
      expect(AnswerInput.fillBlank(1, {1: 'ampere'}).parsed.blanks, {1: 'ampere'});
      expect(const AnswerResponse({}).isEmpty, isTrue);
      expect(AnswerInput.ordering(3, [1, 0]).parsed.isEmpty, isFalse);
    });
  });
}
