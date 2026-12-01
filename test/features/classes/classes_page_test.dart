import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/classes/classes_page.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

class _Server implements HttpClientAdapter {
  _Server(this.routes);

  final Map<String, Object? Function(RequestOptions o)> routes;
  final List<String> calls = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final key = '${options.method} ${options.path}';
    calls.add(key);
    final handler = routes[key];
    if (handler == null) return _json({'error': 'Not found'}, 404);
    final body = handler(options);
    return body == null ? ResponseBody.fromString('', 204) : _json(body, 200);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(Object? data, int status) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

final _now = DateTime.now();
String _at(int days, [int hour = 17]) => DateTime(_now.year, _now.month, _now.day + days, hour).toUtc().toIso8601String();
String _day(int days) {
  final d = DateTime(_now.year, _now.month, _now.day + days);
  return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

/// The register: Aarav absent, everyone else unmarked, plus [changes].
Map<String, dynamic> _register(String date, Map<String, String> changes, {bool allPresent = false}) {
  final rows = [
    for (var i = 0; i < _names.length; i++)
      {
        'student': _u('s$i', _names[i]),
        'rollNo': '0${i + 1}',
        'status': changes['s$i'] ?? (i == 0 ? 'absent' : (allPresent ? 'present' : null)),
        'monthRate': i == 3 ? null : 80 + i * 2,
        'last5': ['present', 'late', 'absent', null, 'present'],
      },
  ];
  int n(String? s) => rows.where((r) => r['status'] == s).length;
  return {
    'date': date,
    'session': null,
    'counts': {'present': n('present'), 'late': n('late'), 'absent': n('absent'), 'unmarked': n(null)},
    'rows': rows,
  };
}

Map<String, dynamic> _u(String id, String name) => {'id': id, 'name': name, 'initials': name.split(' ').map((w) => w[0]).take(2).join()};

const _names = ['Aarav Sharma', 'Ananya Iyer', 'Kabir Mehta', 'Diya Nair', 'Rohan Patil', 'Ishita Rao', 'Vihaan Gupta', 'Saanvi Joshi'];

Map<String, dynamic> _class(int id, String name, {int students = 8, int toMark = 3}) => {
  'id': id,
  'name': name,
  'subject': 'Physics',
  'tags': ['board exam', 'section B'],
  'joinCode': 'K4X92Q',
  'isOwner': true,
  'teacher': _u('t1', 'Meera Iyer'),
  'coTeachers': [
    {'user': _u('t2', 'Arjun Rao'), 'label': 'Labs'},
  ],
  'studentCount': students,
  'toMarkCount': toMark,
  'nextDue': {'assignmentId': 2, 'title': 'Lens formula practice', 'dueAt': _at(1)},
  'studentsPreview': [for (var i = 0; i < 5 && i < students; i++) _u('s$i', _names[i])],
  'archived': false,
  'createdAt': _at(-60),
};

Map<String, dynamic> _summary(int id, String title, String status, {int? due, int handedIn = 6, int toMark = 0, int late = 0, int missing = 0}) => {
  'id': id,
  'classId': 1,
  'className': '10 B',
  'title': title,
  'dueAt': due == null ? null : _at(due),
  'status': status,
  'points': 20,
  'questionCount': 8,
  'typeMix': {'mcq': 4, 'msq': 0, 'nat': 3, 'subjective': 1},
  'studentCount': 8,
  'handedIn': handedIn,
  'late': late,
  'missing': missing,
  'toMark': toMark,
  'released': 0,
  'createdAt': _at(-10),
  'assignedAt': status == 'draft' ? null : _at(-9),
};

Map<String, dynamic> _detail(int id) => {
  ..._summary(id, 'Refraction worksheet', 'to_mark', due: -3, toMark: 3, late: 1, missing: 1),
  'kind': 'test',
  'allowLate': true,
  'lateUntil': DateTime(_now.year, _now.month, _now.day + 2, 17).toUtc().toIso8601String(),
  'instructions': '',
  'questions': [],
  'students': [
    for (var i = 0; i < _names.length; i++)
      {
        'student': _u('s$i', _names[i]),
        'rollNo': '0${i + 1}',
        'status': i == 7 ? 'missing' : (i == 6 ? 'late' : 'in'),
        'score': i < 4 ? 15 : null,
        'percent': i < 4 ? 75 : null,
        'toMark': i >= 4 && i < 7 ? 1 : 0,
        'released': false,
        'note': i == 4 ? 'Neat working on Q1.' : '',
      },
  ],
};

Map<String, Object? Function(RequestOptions)> _busyClass() => {
  'GET /classes': (_) => [_class(1, '10 B'), _class(2, '10 A', students: 0, toMark: 0)],
  'GET /classes/2/posts': (_) => [],
  'GET /classes/2/assignments': (_) => [],
  'GET /classes/2/students': (_) => [],
  'GET /classes/2/marks': (_) => {'assignments': [], 'rows': [], 'classAverage': null},
  'GET /classes/1/posts': (_) => [
    {
      'id': 1,
      'classId': 1,
      'author': _u('t1', 'Meera Iyer'),
      'authorRole': 'teacher',
      'kind': 'post',
      'title': 'Unit test on 4 December',
      'body': 'The test covers light, the human eye and electricity. Bring a geometry box.',
      'attachmentName': 'Unit test syllabus.pdf',
      'pinned': true,
      'assignment': null,
      'comments': [
        {'id': 1, 'author': _u('s2', 'Kabir Mehta'), 'body': 'Will numericals on lenses be included?', 'createdAt': _at(-2, 9)},
      ],
      'createdAt': _at(-3, 9),
      'updatedAt': _at(-3, 9),
    },
    {
      'id': 2,
      'classId': 1,
      'author': _u('t1', 'Meera Iyer'),
      'authorRole': 'teacher',
      'kind': 'assignment',
      'title': '',
      'body': '',
      'attachmentName': '',
      'pinned': false,
      'assignment': {'id': 2, 'title': 'Lens formula practice', 'dueAt': _at(1), 'points': 20},
      'comments': [],
      'createdAt': _at(-1, 9),
      'updatedAt': _at(-1, 9),
    },
  ],
  'GET /classes/1/assignments': (_) => [
    _summary(1, 'Refraction worksheet', 'to_mark', due: -3, toMark: 3, late: 1, missing: 1),
    _summary(2, 'Lens formula practice', 'coming_up', due: 1, handedIn: 3),
    _summary(3, "Ohm's law quiz", 'done', due: -8, handedIn: 8),
    _summary(4, 'Magnetic effects reading', 'draft', handedIn: 0),
  ],
  'GET /assignments/1': (_) => _detail(1),
  'GET /assignments/1/marking': (_) => {
    'questions': [
      {'questionId': 11, 'position': 1, 'type': 'mcq', 'text': 'Which instrument measures current?', 'points': 1, 'criteria': [], 'pending': 0, 'total': 2},
      {
        'questionId': 12,
        'position': 2,
        'type': 'subjective',
        'text': 'Why does a pencil look bent when you dip it in water?',
        'points': 3,
        'criteria': ['Light bends at the water–air surface', 'It bends away from the normal going into air', 'The eye traces the ray back in a straight line'],
        'idealAnswer': 'Light from the pencil refracts as it leaves the water.',
        'pending': 2,
        'total': 2,
      },
      {
        'questionId': 13,
        'position': 3,
        'type': 'fill_blank',
        'text': 'Current is measured in {{1}} and resistance in {{2}}.',
        'points': 2,
        'pending': 0,
        'total': 1,
        'blanks': [
          {
            'id': 1,
            'kind': 'text',
            'accepted': ['ampere'],
            'caseSensitive': false,
            'tolerance': 0,
          },
          {
            'id': 2,
            'kind': 'text',
            'accepted': ['ohm'],
            'caseSensitive': false,
            'tolerance': 0,
          },
        ],
        'groupId': 5,
        'groupTitle': 'A simple circuit',
        'stimulus': 'A 6 V cell drives current through a 3 ohm resistor.',
        'part': 'a',
      },
      {
        'questionId': 14,
        'position': 4,
        'type': 'nat',
        'text': 'Find the current in the circuit.',
        'points': 3,
        'pending': 1,
        'total': 1,
        'groupId': 5,
        'groupTitle': 'A simple circuit',
        'stimulus': 'A 6 V cell drives current through a 3 ohm resistor.',
        'part': 'b',
        'working': {'policy': 'required', 'methodMarks': 1},
      },
      {
        'questionId': 15,
        'position': 5,
        'type': 'match',
        'text': 'Match each instrument to what it measures.',
        'points': 2,
        'pending': 0,
        'total': 1,
        'left': ['Ammeter', 'Voltmeter'],
        'right': ['current', 'potential difference'],
        'pairs': [
          [0, 0],
          [1, 1],
        ],
      },
      {
        'questionId': 16,
        'position': 6,
        'type': 'ordering',
        'text': 'Put the steps in order.',
        'points': 2,
        'pending': 0,
        'total': 1,
        'items': ['Build the circuit', 'Switch on', 'Read the ammeter'],
      },
    ],
    'answers': [
      {
        'answerId': 104,
        'questionId': 13,
        'student': _u('s4', 'Rohan Patil'),
        'response': '(1) amp, (2) watt',
        'rawResponse': {
          'blanks': {'1': 'ampere', '2': 'volt'},
        },
        'isCorrect': false,
        'score': 1,
        'autoMarked': true,
      },
      {
        'answerId': 105,
        'questionId': 14,
        'student': _u('s4', 'Rohan Patil'),
        'response': '2 A',
        'score': null,
        'autoScore': 2,
        'attachments': [
          {'id': 501, 'name': 'working.png', 'mimeType': 'image/png', 'sizeBytes': 2048, 'url': '/api/v1/uploads/501'},
          {'id': 502, 'name': 'working.pdf', 'mimeType': 'application/pdf', 'sizeBytes': 4096, 'url': '/api/v1/uploads/502'},
        ],
        'workingMissing': false,
      },
      {
        'answerId': 106,
        'questionId': 15,
        'student': _u('s4', 'Rohan Patil'),
        'response': '',
        'rawResponse': {
          'pairs': [
            [0, 1],
            [1, 0],
          ],
        },
        'isCorrect': false,
        'score': 0,
        'autoMarked': true,
      },
      {
        'answerId': 107,
        'questionId': 16,
        'student': _u('s4', 'Rohan Patil'),
        'response': 'Build the circuit → Read the ammeter → Switch on',
        'isCorrect': false,
        'score': 1,
        'autoMarked': true,
      },
      {'answerId': 108, 'questionId': 14, 'student': _u('s5', 'Ishita Rao'), 'response': '', 'score': null, 'workingMissing': true},
      {
        'answerId': 101,
        'questionId': 12,
        'student': _u('s4', 'Rohan Patil'),
        'response': 'Because of refraction. Light changes speed in water.',
        'score': null,
        'criteriaMet': [],
        'feedback': '',
      },
      {'answerId': 102, 'questionId': 12, 'student': _u('s5', 'Ishita Rao'), 'response': '', 'score': null, 'criteriaMet': [], 'feedback': ''},
      {'answerId': 103, 'questionId': 11, 'student': _u('s4', 'Rohan Patil'), 'response': '(b) Ammeter', 'isCorrect': true, 'score': 1, 'autoMarked': true},
    ],
  },
  'GET /classes/1/students': (_) => [
    for (var i = 0; i < _names.length; i++)
      {
        'student': _u('s$i', _names[i]),
        'email': '${_names[i].split(' ').first.toLowerCase()}@school.in',
        'rollNo': '0${i + 1}',
        'average': i == 3 ? null : 50.0 + i * 6,
        'onTimeRate': 75 + i * 3,
        'trend': i == 3 ? [] : [60, 55 + i, 70, 64.5],
        'flags': i == 1 ? ['missing', 'late', 'dropping'] : [],
        'lastSeenAt': i == 0 ? null : _at(-i, 10),
        'joinedAt': _at(-50),
      },
  ],
  'GET /classes/1/attendance/days': (_) => [
    {
      'date': _day(0),
      'session': {'id': 1, 'classId': 1, 'className': '10 B', 'subject': 'Physics', 'startsAt': _at(0, 10), 'durationMinutes': 45, 'title': 'Lenses', 'material': ''},
      'marked': true,
    },
    {'date': _day(-2), 'session': null, 'marked': true},
  ],
  'GET /classes/1/attendance': (o) => _register(o.queryParameters['date'] as String? ?? _day(0), {}),
  'PUT /classes/1/attendance': (o) {
    final body = o.data as Map;
    return _register(body['date'] as String, {
      for (final r in body['records'] as List) (r as Map)['studentId'] as String: r['status'] as String,
    }, allPresent: body['allPresent'] == true);
  },
  'GET /classes/1/materials': (_) => [
    {
      'id': 1,
      'classId': 1,
      'title': 'Lens formula notes',
      'kind': 'file',
      'url': '/api/v1/uploads/9',
      'upload': {'id': 9, 'name': 'lens-notes.pdf', 'mimeType': 'application/pdf', 'sizeBytes': 120000, 'url': '/api/v1/uploads/9'},
      'author': _u('t1', 'Meera Iyer'),
      'createdAt': _at(-4, 9),
    },
    {
      'id': 2,
      'classId': 1,
      'title': 'Refraction in 3 minutes',
      'kind': 'video',
      'url': 'https://example.org/v',
      'upload': null,
      'author': _u('t1', 'Meera Iyer'),
      'createdAt': _at(-6, 9),
    },
  ],
  'DELETE /materials/2': (_) => null,
  'PUT /assignments/1/students/s4/note': (_) => null,
  'GET /classes/1/marks': (_) => {
    'assignments': [
      {'id': 3, 'title': "Ohm's law quiz", 'dueAt': _at(-8), 'points': 10},
      {'id': 1, 'title': 'Refraction worksheet', 'dueAt': _at(-3), 'points': 20},
    ],
    'rows': [
      for (var i = 0; i < _names.length; i++)
        {
          'student': _u('s$i', _names[i]),
          'rollNo': '0${i + 1}',
          'cells': [
            {'assignmentId': 3, 'score': i + 2, 'percent': (i + 2) * 10, 'status': 'in'},
            {'assignmentId': 1, 'score': i < 4 ? 15 : null, 'percent': i < 4 ? 75 : null, 'status': i == 7 ? 'missing' : 'in'},
          ],
          'average': 60.0 + i,
        },
    ],
    'classAverage': 63.5,
  },
};

Future<(GoRouter, _Server)> _pump(
  WidgetTester tester, {
  String location = '/classes',
  Size size = const Size(1280, 1600),
  Map<String, Object? Function(RequestOptions)>? routes,
  bool evening = false,
  bool motion = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final server = _Server(routes ?? _busyClass());
  final api = TarkloApi(
    dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server,
  );
  int? asInt(String? v) => v == null ? null : int.tryParse(v);
  Widget landing(String name) => Scaffold(body: Builder(builder: (context) => Text('$name ${GoRouterState.of(context).uri}')));
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/classes',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return Scaffold(
            body: ClassesView(api: api, classId: asInt(q['class']), tab: q['tab'], assignmentId: asInt(q['assignment'])),
          );
        },
      ),
      GoRoute(path: '/assignments/new', builder: (_, _) => landing('new work')),
      GoRoute(path: '/reports', builder: (_, _) => landing('reports')),
      GoRoute(path: '/zuro/voice', builder: (_, _) => landing('voice')),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: evening ? TarkloTheme.evening : TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: !motion),
        child: child!,
      ),
    ),
  );
  if (motion) {
    // Zuro's loops never settle; step through the entrances instead.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  } else {
    await tester.pumpAndSettle();
  }
  return (router, server);
}

String _uri(GoRouter r) => r.routerDelegate.currentConfiguration.uri.toString();

/// Lets toasts and Undo windows run out so no timers are left.
Future<void> _drain(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 7));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final size in const [Size(1440, 1800), Size(1280, 1800), Size(1024, 2000), Size(820, 2400), Size(380, 4000)]) {
    for (final tab in const ['stream', 'assignments', 'students', 'attendance', 'marks', 'materials']) {
      testWidgets('$tab lays out at ${size.width.toInt()}px', (tester) async {
        await _pump(tester, location: '/classes?class=1&tab=$tab', size: size);
        expect(tester.takeException(), isNull);
        expect(find.text('Your classes'), findsOneWidget);
        expect(find.text('10 B · Physics'), findsOneWidget);
        switch (tab) {
          case 'stream':
            expect(find.text('Unit test on 4 December'), findsOneWidget);
            expect(find.text('Lens formula practice'), findsWidgets);
          case 'assignments':
            expect(find.text('TO MARK'), findsOneWidget);
            expect(find.text('COMING UP'), findsWidgets);
            expect(find.text('DRAFTS'), findsOneWidget);
            expect(find.text('Mark with Zuro'), findsOneWidget);
          case 'students':
            expect(find.text('Missing work'), findsOneWidget);
            expect(find.text('No marks yet'), findsOneWidget);
          case 'attendance':
            expect(find.text('Today · 10:00'), findsOneWidget);
            expect(find.text('Present'), findsNWidgets(8));
          case 'materials':
            expect(find.text('Lens formula notes'), findsOneWidget);
            expect(find.text('Refraction in 3 minutes'), findsOneWidget);
          case 'marks':
            expect(find.text('Class average'), findsOneWidget);
            expect(find.text('Missing'), findsOneWidget);
            expect(find.text('To mark'), findsWidgets);
        }
      });
    }
  }

  for (final tab in const ['stream', 'assignments', 'marks']) {
    testWidgets('$tab lays out in the Evening theme', (tester) async {
      await _pump(tester, location: '/classes?class=1&tab=$tab', evening: true);
      expect(tester.takeException(), isNull);
      expect(find.text('10 B · Physics'), findsOneWidget);
    });
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final tab in const ['stream', 'assignments', 'students', 'attendance', 'marks', 'materials']) {
      testWidgets('$tab speaks ${lang.name}', (tester) async {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
        await _pump(tester, location: '/classes?class=1&tab=$tab');
        expect(tester.takeException(), isNull);
        expect(find.text(lang.strings.classes.page.title), findsOneWidget);
        expect(find.text('Your classes'), findsNothing);
        expect(find.text(lang.strings.classes.header.invite), findsWidgets);
      });
    }
  }

  testWidgets('with motion on, entrances, tab switches and opening an assignment run cleanly', (tester) async {
    Future<void> step() async {
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await _pump(tester, location: '/classes?class=1', motion: true);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Assignments'));
    await step();
    await tester.tap(find.text('Refraction worksheet'));
    await step();
    expect(find.text('Aarav'), findsOneWidget);
    await tester.tap(find.text('Students'));
    await step();
    await tester.tap(find.text('Marks'));
    await step();
    await tester.tap(find.text('Marks').last);
    await step();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('with motion on, the composer opens and the marking drawer marks', (tester) async {
    Future<void> step() async {
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    final (_, server) = await _pump(tester, location: '/classes?class=1', motion: true);
    await tester.tap(find.text('Share something with the class'), warnIfMissed: false);
    await step();
    expect(find.text('Title (optional)'), findsOneWidget);
    await tester.tap(find.byTooltip('Add an attachment name'));
    await step();
    expect(find.text('Attachment name, e.g. Unit test syllabus.pdf'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await step();
    expect(find.text('Title (optional)'), findsNothing);

    await tester.tap(find.text('Assignments'));
    await step();
    await tester.tap(find.text('Mark with Zuro'));
    await step();
    await tester.tap(find.text('Light bends at the water–air surface').first);
    await step();
    await tester.tap(find.bySemanticsLabel('One step more').first);
    await step();
    expect(tester.takeException(), isNull);
    expect(server.calls, contains('GET /assignments/1/marking'));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('tabs, classes and assignments go through the URL', (tester) async {
    final (router, _) = await _pump(tester);
    await tester.tap(find.text('Marks'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/classes?class=1&tab=marks');
    await tester.tap(find.text('10 A'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/classes?class=2&tab=marks');
    expect(find.text('No marks yet'), findsOneWidget);
  });

  testWidgets('opening an assignment shows its students and puts it in the URL', (tester) async {
    final (router, _) = await _pump(tester, location: '/classes?class=1&tab=assignments');
    await tester.tap(find.text('Refraction worksheet'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/classes?class=1&tab=assignments&assignment=1');
    expect(find.text('Aarav'), findsOneWidget);
    expect(find.text('Remind 1 who haven\'t handed in'), findsOneWidget);
    expect(find.text('Release 4 marks'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Start marking from Today opens the marking drawer on the written question', (tester) async {
    await _pump(tester, location: '/classes?class=1&tab=assignments&assignment=1');
    expect(find.text('Mark with Zuro'), findsWidgets);
    expect(find.text('Why does a pencil look bent when you dip it in water?'), findsOneWidget);
    expect(find.text("Zuro isn't connected yet. This will work once the Zuro service is live."), findsOneWidget);
    expect(find.text('Rohan Patil'), findsOneWidget);
    expect(find.text('No answer written.'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Light bends at the water–air surface').first);
    await tester.pumpAndSettle();
    expect(find.text('Save mark'), findsWidgets);
  });

  testWidgets('the Zuro nudge waits and says it is not connected', (tester) async {
    await _pump(tester, location: '/classes?class=1');
    expect(find.textContaining("students haven't handed in Lens formula practice"), findsOneWidget);
    await tester.tap(find.text('Send nudge'));
    await tester.pumpAndSettle();
    expect(find.text("Zuro isn't connected yet. This will work once the Zuro service is live."), findsOneWidget);
    expect(find.text('Send a reminder instead'), findsOneWidget);
  });

  testWidgets('deleting a post offers Undo', (tester) async {
    final (_, server) = await _pump(tester, location: '/classes?class=1');
    await tester.tap(find.byTooltip('Post options').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete post'));
    await tester.pumpAndSettle();
    expect(find.text('Unit test on 4 December'), findsNothing);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Unit test on 4 December'), findsOneWidget);
    await _drain(tester);
    expect(server.calls.where((c) => c.startsWith('DELETE')), isEmpty);
  });

  testWidgets('no classes yet offers New class', (tester) async {
    await _pump(tester, routes: {'GET /classes': (_) => []});
    expect(find.text('No classes yet'), findsOneWidget);
    await tester.tap(find.text('New class'));
    await tester.pumpAndSettle();
    expect(find.text('Make class'), findsOneWidget);
    await tester.tap(find.text('Make class'));
    await tester.pumpAndSettle();
    expect(find.text('Give the class a name, like 10 B.'), findsOneWidget);
  });

  testWidgets('a failed load says so and offers Try again', (tester) async {
    await _pump(tester, routes: {});
    expect(find.text("Couldn't load your classes. Check your connection and try again."), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('attendance marks a student at once, fills the rest with All present, and voice needs Zuro', (tester) async {
    final (router, server) = await _pump(tester, location: '/classes?class=1&tab=attendance');
    expect(find.textContaining('not marked'), findsOneWidget);
    await tester.tap(find.text('Late').at(1));
    await tester.pumpAndSettle();
    expect(find.text('Attendance saved'), findsOneWidget);
    expect(server.calls, contains('PUT /classes/1/attendance'));

    await tester.tap(find.text('All present'));
    await tester.pumpAndSettle();
    expect(find.text('6 more students marked present'), findsOneWidget);
    expect(find.textContaining('not marked'), findsNothing);

    await tester.tap(find.text('Take by voice'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Taking attendance by voice needs Zuro'), findsOneWidget);
    await tester.tap(find.text('Open Talk to Zuro'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/zuro/voice');
    await _drain(tester);
  });

  testWidgets('a day that fails to load offers Try again', (tester) async {
    final routes = _busyClass()..remove('GET /classes/1/attendance');
    await _pump(tester, location: '/classes?class=1&tab=attendance', routes: routes);
    expect(find.text("Couldn't load this day's register. Check your connection and try again."), findsOneWidget);
  });

  testWidgets('materials: add checks the link, and delete asks first', (tester) async {
    final (_, server) = await _pump(tester, location: '/classes?class=1&tab=materials');
    await tester.tap(find.text('Add material'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Give it a title.'), findsOneWidget);
    expect(find.text('Paste the link.'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Options for Refraction in 3 minutes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete Refraction in 3 minutes?'), findsOneWidget);
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();
    expect(find.text('Refraction in 3 minutes'), findsNothing);
    expect(server.calls, contains('DELETE /materials/2'));
  });

  testWidgets('no materials yet offers Add material', (tester) async {
    final routes = _busyClass()..['GET /classes/1/materials'] = (_) => [];
    await _pump(tester, location: '/classes?class=1&tab=materials', routes: routes);
    expect(find.text('No materials yet'), findsOneWidget);
  });

  testWidgets('the marking drawer shows blanks, method marks, working, match and ordering', (tester) async {
    await _pump(tester, location: '/classes?class=1&tab=assignments&assignment=1');
    expect(tester.takeException(), isNull);
    // Q2 is the written one; Q3a/Q3b share a group.
    await tester.tap(find.text('Q3a'));
    await tester.pumpAndSettle();
    expect(find.text('A SIMPLE CIRCUIT'), findsOneWidget);
    expect(find.text('A 6 V cell drives current through a 3 ohm resistor.'), findsOneWidget);
    expect(find.text('volt'), findsOneWidget, reason: 'read from rawResponse, not the display text');
    expect(find.text('watt'), findsNothing);
    expect(find.text('Key: (2) ohm'), findsOneWidget);

    await tester.tap(find.text('Q3b'));
    await tester.pumpAndSettle();
    expect(find.text('Auto-marked 2 of 2 — the method mark is yours'), findsOneWidget);
    expect(find.text('Working missing'), findsOneWidget);
    expect(find.text('working.pdf'), findsOneWidget);
    expect(find.bySemanticsLabel('Working photo working.png'), findsOneWidget);

    await tester.tap(find.text('Q4'));
    await tester.pumpAndSettle();
    expect(find.text('Key: current'), findsOneWidget);
    await tester.tap(find.text('Q5'));
    await tester.pumpAndSettle();
    expect(find.text('Right order: Build the circuit → Switch on → Read the ammeter'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a student\'s hand-in shows every answer and saves the overall note', (tester) async {
    final (_, server) = await _pump(tester, location: '/classes?class=1&tab=assignments');
    await tester.tap(find.text('Refraction worksheet'));
    await tester.pumpAndSettle();
    expect(find.text('Test'), findsOneWidget);
    expect(find.textContaining('Late work until'), findsOneWidget);
    await tester.tap(find.text('Rohan'));
    await tester.pumpAndSettle();
    expect(find.text('Rohan Patil'), findsOneWidget);
    expect(find.text('NOTE TO THE STUDENT'), findsOneWidget);
    expect(find.text('Rohan sees this note when you release the marks.'), findsOneWidget);
    expect(find.text('Neat working on Q1.'), findsOneWidget, reason: 'the saved note is prefilled');
    await tester.ensureVisible(find.text('Save note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Good method. Check your units.');
    await tester.tap(find.text('Save note'));
    await tester.pumpAndSettle();
    expect(server.calls, contains('PUT /assignments/1/students/s4/note'));
    expect(tester.takeException(), isNull);
    await _drain(tester);
  });
}
