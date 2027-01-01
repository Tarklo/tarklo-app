import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/homework/state/homework_cubit.dart';
import 'package:tarklo/features/student/homework/state/homework_logic.dart';
import 'package:tarklo/features/student/homework/student_homework_page.dart';
import 'package:tarklo/ui/ui.dart';

import '../today/today_fixtures.dart';

/// Wednesday 2 December, mid-morning — the wireframe's day.
final now = DateTime(2026, 12, 2, 10);
final _today = DateTime(2026, 12, 2);

List<Map<String, dynamic>> homeworkList() => [
  homeworkJson(id: 11, title: 'Ohm’s law practice', status: 'in_progress', answered: 2, due: _today.add(const Duration(hours: 23, minutes: 59))),
  homeworkJson(id: 12, title: 'Quadratic equations worksheet', classId: 5, subject: 'Maths', teacher: 'Mr Rao', due: DateTime(2026, 12, 3, 17), questions: 10, kind: 'worksheet'),
  homeworkJson(id: 13, title: 'Electricity · test 3', kind: 'test', due: DateTime(2026, 12, 4, 9), questions: 8, points: 16),
  homeworkJson(id: 14, title: 'Types of chemical reactions', classId: 6, subject: 'Chemistry', teacher: 'Ms Sheikh', due: DateTime(2026, 12, 8, 17), kind: 'worksheet'),
  homeworkJson(id: 20, title: 'Lens formula practice', status: 'marked', score: 7, percent: 70, note: 'Good diagrams.', due: DateTime(2026, 11, 30, 17)),
  homeworkJson(
    id: 21,
    title: 'Acids, bases and salts quiz',
    classId: 6,
    subject: 'Chemistry',
    teacher: 'Ms Sheikh',
    status: 'handed_in',
    kind: 'quiz',
    due: DateTime(2026, 11, 27, 17),
  ),
  {...homeworkJson(id: 30, title: 'Ray diagrams quiz', status: 'missing', kind: 'quiz', due: DateTime(2026, 11, 19, 17)), 'allowLate': true, 'lateUntil': iso(DateTime(2026, 12, 4, 17))},
  homeworkJson(id: 31, title: 'Refraction worksheet', status: 'missing', due: DateTime(2026, 11, 18, 17)),
];

List<Map<String, dynamic>> classesList() => [
  {'id': 4, 'name': '10 B', 'subject': 'Physics'},
  {'id': 5, 'name': '10 B Maths', 'subject': 'Maths'},
  {'id': 6, 'name': '10 B Chem', 'subject': 'Chemistry'},
];

List<StudentAssignment> items() => homeworkList().map(StudentAssignment.fromJson).toList();

Map<String, dynamic> doubtJson(Map<String, dynamic> body) => {
  'id': 77,
  'kind': body['kind'],
  'status': 'open',
  'student': {'id': 's1', 'name': 'Aarav Shah', 'initials': 'AS'},
  'class': {'id': body['classId'], 'name': '10 B', 'subject': 'Physics'},
  'text': body['text'],
  'createdAt': iso(now),
  'lastMessageAt': iso(now),
};

Future<ResponseBody> Function(RequestOptions) server({bool classesFail = false, bool doubtFails = false, List<Map<String, dynamic>>? homework}) => (o) async {
  if (o.path == '/me/assignments') return jsonBody(homework ?? homeworkList());
  if (o.path == '/classes') return classesFail ? jsonBody({'error': 'nope'}, 500) : jsonBody(classesList());
  final m = RegExp(r'^/me/assignments/(\d+)$').firstMatch(o.path);
  if (m != null) {
    final id = int.parse(m.group(1)!);
    final row = (homework ?? homeworkList()).firstWhere((h) => h['id'] == id);
    return jsonBody({
      ...row,
      'instructions': id == 13 ? 'One sitting, about 30 minutes.' : 'Show every step.',
      'doodleHints': id != 13,
      'questions': [],
      'submission': null,
      'answerKey': [],
    });
  }
  if (o.path == '/doubts' && o.method == 'POST') {
    if (doubtFails) throw DioException.connectionError(requestOptions: o, reason: 'refused');
    final body = o.data is String ? jsonDecode(o.data as String) as Map<String, dynamic> : o.data as Map<String, dynamic>;
    return jsonBody(doubtJson(body), 201);
  }
  return jsonBody({'error': 'not found'}, 404);
};

Future<FakeAdapter> pumpHomework(
  WidgetTester tester, {
  String location = '/student/homework',
  Size size = const Size(1280, 1800),
  Future<ResponseBody> Function(RequestOptions)? respond,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final (api, adapter) = fakeApi(respond ?? server());
  final cubit = HomeworkCubit(api: api)..load();
  addTearDown(cubit.close);
  int? n(String? v) => v == null ? null : int.tryParse(v);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/student/homework',
        builder: (_, state) {
          final q = state.uri.queryParameters;
          return Scaffold(
            body: BlocProvider.value(
              value: cubit,
              child: StudentHomeworkView(assignmentId: n(q['assignment']), tab: q['tab'], classId: n(q['class']), now: now),
            ),
          );
        },
      ),
      for (final p in ['/student/assignments/:id', '/student/doubts'])
        GoRoute(
          path: p,
          builder: (_, _) => Scaffold(body: Builder(builder: (context) => Text('at ${GoRouterState.of(context).uri}'))),
        ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
    ),
  );
  await tester.pumpAndSettle();
  return adapter;
}

/// Lets a request started after a tap (the detail fetch) reach the fake server and come back.
Future<void> settle(WidgetTester tester) async {
  await tester.pumpAndSettle();
  await tester.pump(const Duration(milliseconds: 20));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('logic', () {
    test('tabs: to do, done (handed in or marked), missed', () {
      final all = items();
      expect(itemsIn(all, HomeworkTab.todo).map((a) => a.id), [11, 12, 13, 14]);
      expect(itemsIn(all, HomeworkTab.done).map((a) => a.id), [20, 21]);
      expect(itemsIn(all, HomeworkTab.missed).map((a) => a.id), [30, 31]);
      expect(itemsIn(all, HomeworkTab.todo, classId: 4).map((a) => a.id), [11, 13]);
      expect(tabCounts(all, classId: 6), {HomeworkTab.todo: 1, HomeworkTab.done: 1, HomeworkTab.missed: 0});
    });

    test('to do groups by today, the rest of this week, later', () {
      final groups = groupTodo(itemsIn(items(), HomeworkTab.todo), now);
      expect([for (final (g, rows) in groups) '${g.label}: ${rows.map((a) => a.id).join(', ')}'], ['Today: 11', 'This week: 12, 13', 'Later: 14']);
      expect(dueGroupOf(null, now), DueGroup.later);
      expect(dueGroupOf(DateTime(2026, 12, 6, 23), now), DueGroup.thisWeek, reason: 'Sunday is still this week');
      expect(dueGroupOf(DateTime(2026, 12, 7, 8), now), DueGroup.later);
    });

    test('the week strip runs Monday to Sunday with open and missed work on its day', () {
      final days = weekStrip(items(), now);
      expect(days.first.date, DateTime(2026, 11, 30));
      expect(days.last.date, DateTime(2026, 12, 6));
      expect(days.where((d) => d.isToday).single.date, _today);
      expect(days[2].items.map((a) => a.id), [11]);
      expect(days[3].items.map((a) => a.id), [12]);
      expect(days[0].items, isEmpty, reason: 'marked work is not something due');
      expect(weekStrip(items(), now, classId: 5)[4].items, isEmpty);
    });

    test('missed work can be done now while late work is accepted', () {
      final all = {for (final a in items()) a.id: a};
      expect(canStillHandIn(all[30]!, now), isTrue, reason: 'before the late deadline');
      expect(canStillHandIn(all[30]!, DateTime(2026, 12, 5)), isFalse, reason: 'after the late deadline');
      expect(canStillHandIn(all[31]!, now), isFalse, reason: 'late work not accepted');
      final openEnded = StudentAssignment.fromJson({...homeworkJson(id: 32, title: 'Units quiz', status: 'missing', due: DateTime(2026, 11, 17, 17)), 'allowLate': true});
      expect(canStillHandIn(openEnded, now), isTrue, reason: 'late work accepted with no end date');
      expect(canStillHandIn(all[11]!, now), isFalse);
    });

    test('selection, tab and URL', () {
      final all = items();
      expect(effectiveTab(all, assignmentId: 30), HomeworkTab.missed);
      expect(effectiveTab(all, tab: 'done', assignmentId: 30), HomeworkTab.done);
      expect(effectiveTab(all), HomeworkTab.todo);
      final todo = itemsIn(all, HomeworkTab.todo);
      expect(selectedIn(todo, 13, fallbackToFirst: true)!.id, 13);
      expect(selectedIn(todo, 30, fallbackToFirst: true)!.id, 11);
      expect(selectedIn(todo, null, fallbackToFirst: false), isNull);
      expect(homeworkLocation(), '/student/homework');
      expect(homeworkLocation(assignmentId: 30, tab: HomeworkTab.missed, classId: 4), '/student/homework?assignment=30&tab=missed&class=4');
      expect(homeworkLocation(tab: HomeworkTab.todo, classId: 5), '/student/homework?class=5');
    });

    test('the class filter uses subjects unless two classes share one', () {
      final classes = classesList().map(ClassSummary.fromJson).toList();
      expect(filterClasses(classes, items()).map((c) => c.label), ['Chemistry', 'Maths', 'Physics']);
      final twins = [
        ...classes,
        ClassSummary.fromJson({'id': 9, 'name': '9 A', 'subject': 'Physics'}),
      ];
      expect(filterClasses(twins, const []).map((c) => c.label), ['10 B', '9 A', 'Chemistry', 'Maths']);
      expect(effectiveClass(filterClasses(classes, const []), 99), isNull);
    });
  });

  group('cubit', () {
    test('loads homework and classes', () async {
      final (api, _) = fakeApi(server());
      final cubit = HomeworkCubit(api: api);
      await cubit.load();
      expect(cubit.state.load, HomeworkLoad.loaded);
      expect(cubit.state.items, hasLength(8));
      expect(cubit.state.classes.map((c) => c.id), [6, 5, 4]);
      await cubit.close();
    });

    test('without the class list the filter comes from the homework', () async {
      final (api, _) = fakeApi(server(classesFail: true));
      final cubit = HomeworkCubit(api: api);
      await cubit.load();
      expect(cubit.state.load, HomeworkLoad.loaded);
      expect(cubit.state.classes.map((c) => c.label), ['Chemistry', 'Maths', 'Physics']);
      await cubit.close();
    });

    test('offline reads as a load failure', () async {
      final (api, _) = fakeApi((o) async => throw DioException.connectionError(requestOptions: o, reason: 'refused'));
      final cubit = HomeworkCubit(api: api);
      await cubit.load();
      expect(cubit.state.load, HomeworkLoad.error);
      expect(cubit.state.error, HomeworkCubit.loadFailedMessage);
      await cubit.close();
    });

    test('a detail loads once', () async {
      final (api, adapter) = fakeApi(server());
      final cubit = HomeworkCubit(api: api);
      await cubit.load();
      await Future.wait([cubit.loadDetail(13), cubit.loadDetail(13)]);
      await cubit.loadDetail(13);
      expect(cubit.state.details[13]!.doodleHints, isFalse);
      expect(adapter.requests.where((r) => r.path == '/me/assignments/13'), hasLength(1));
      await cubit.close();
    });

    test('asking for more time sends an extension doubt for that work', () async {
      final (api, adapter) = fakeApi(server());
      final cubit = HomeworkCubit(api: api);
      await cubit.load();
      final missed = cubit.state.items.firstWhere((a) => a.id == 30);
      expect(await cubit.askForMoreTime(missed, '  '), 'Write a short message first.');
      expect(await cubit.askForMoreTime(missed, 'I was ill. Can I hand it in by Friday?'), isNull);
      final post = adapter.requests.singleWhere((r) => r.path == '/doubts');
      final body = post.data is String ? jsonDecode(post.data as String) : post.data;
      expect(body, {'classId': 4, 'kind': 'extension', 'assignmentId': 30, 'text': 'I was ill. Can I hand it in by Friday?'});
      expect(cubit.state.askedForTime, {30});
      await cubit.close();
    });

    test('a failed request says what to do next', () async {
      final (api, _) = fakeApi(server(doubtFails: true));
      final cubit = HomeworkCubit(api: api);
      await cubit.load();
      final missed = cubit.state.items.firstWhere((a) => a.id == 30);
      expect(await cubit.askForMoreTime(missed, 'Please'), HomeworkCubit.askFailedMessage);
      expect(cubit.state.askedForTime, isEmpty);
      await cubit.close();
    });
  });

  group('page', () {
    for (final size in const [Size(1440, 1800), Size(1280, 1800), Size(820, 2400), Size(380, 3200)]) {
      testWidgets('lays out without overflow at ${size.width.toInt()}px', (tester) async {
        await pumpHomework(tester, size: size, location: '/student/homework?assignment=11');
        expect(find.text('Homework'), findsOneWidget);
        expect(find.text('TODAY'), findsOneWidget);
        expect(find.text('THIS WEEK'), findsOneWidget);
        expect(find.text('LATER'), findsOneWidget);
        expect(find.text('2 of 5 done'), findsWidgets);
        expect(find.text('Continue'), findsOneWidget);
        expect(find.text('Doodle can help with hints on this. It won’t give answers.'), findsOneWidget);
        expect(find.textContaining('overdue', findRichText: true), findsNothing);
      });
    }

    testWidgets('on desktop the first piece opens beside the list; choosing another updates the URL', (tester) async {
      final adapter = await pumpHomework(tester);
      expect(find.text('From Ms Iyer'), findsOneWidget);
      await tester.tap(find.text('Electricity · test 3').first);
      await tester.pumpAndSettle();
      await settle(tester);
      expect(adapter.requests.map((r) => r.path), contains('/me/assignments/13'));
      expect(find.text('Start test'), findsOneWidget);
      expect(find.text('Doodle is off for this test.'), findsOneWidget);
      expect(find.text('One sitting, about 30 minutes.'), findsOneWidget);
      await tester.tap(find.text('Start test'));
      await tester.pumpAndSettle();
      expect(find.text('at /student/assignments/13'), findsOneWidget);
    });

    testWidgets('the class filter narrows the list', (tester) async {
      await pumpHomework(tester);
      await tester.tap(find.text('Maths'));
      await tester.pumpAndSettle();
      expect(find.text('Quadratic equations worksheet'), findsWidgets);
      expect(find.text('Ohm’s law practice'), findsNothing);
    });

    testWidgets('done shows marks or waiting for marks', (tester) async {
      await pumpHomework(tester, location: '/student/homework?tab=done');
      expect(find.text('7 / 10'), findsWidgets);
      expect(find.text('Waiting for marks'), findsOneWidget);
      expect(find.text('See marks'), findsOneWidget);
      expect(find.text('Note from Ms Iyer'), findsOneWidget);
    });

    testWidgets('missed work: do it now, and ask for more time in a step', (tester) async {
      final adapter = await pumpHomework(tester, location: '/student/homework?assignment=30');
      expect(find.text('Missed'), findsWidgets);
      expect(find.text('Do it now'), findsOneWidget);
      expect(find.textContaining('Ms Iyer accepts it until'), findsOneWidget);
      await tester.tap(find.text('Ask for more time'));
      await tester.pumpAndSettle();
      expect(find.text('Ask Ms Iyer for more time'), findsOneWidget);
      await tester.tap(find.text('Send to Ms Iyer'));
      await tester.pumpAndSettle();
      expect(find.text('Write a short message first.'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'I was ill that week. Can I hand it in by Friday?');
      await tester.tap(find.text('Send to Ms Iyer'));
      await tester.pumpAndSettle();
      expect(adapter.requests.where((r) => r.path == '/doubts'), hasLength(1));
      expect(find.text('Sent to Ms Iyer'), findsOneWidget);
      expect(find.textContaining('You asked Ms Iyer for more time.'), findsOneWidget);
      expect(find.text('Ask for more time'), findsNothing);
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });

    testWidgets('missed work past its late deadline only offers to ask', (tester) async {
      await pumpHomework(tester, location: '/student/homework?assignment=31');
      expect(find.text('Do it now'), findsNothing);
      expect(find.text('Ask for more time'), findsOneWidget);
    });

    testWidgets('on a phone a piece opens under its row and folds away when tapped again', (tester) async {
      await pumpHomework(tester, size: const Size(380, 3200));
      expect(find.text('Start test'), findsNothing);
      await tester.tap(find.text('Electricity · test 3'));
      await tester.pumpAndSettle();
      expect(find.text('Start test'), findsOneWidget);
      await tester.tap(find.text('Electricity · test 3').first);
      await tester.pumpAndSettle();
      expect(find.text('Start test'), findsNothing);
    });

    testWidgets('empty tabs say so', (tester) async {
      await pumpHomework(
        tester,
        respond: server(homework: []),
        location: '/student/homework?tab=missed',
      );
      expect(find.text('Nothing missed.'), findsOneWidget);
    });

    testWidgets('an error offers Try again', (tester) async {
      await pumpHomework(
        tester,
        respond: (o) async => throw DioException.connectionError(requestOptions: o, reason: 'refused'),
      );
      expect(find.text(HomeworkCubit.loadFailedMessage), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });
  });
}
