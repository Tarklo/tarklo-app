import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/classes/classes_page.dart';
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
    ],
    'answers': [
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
    for (final tab in const ['stream', 'assignments', 'students', 'marks']) {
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
}
