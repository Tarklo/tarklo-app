import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/reports/state/reports_cubit.dart';

import 'fixtures.dart';

void main() {
  late FakeAdapter adapter;

  ReportsCubit cubitWith(Future<ResponseBody> Function(RequestOptions) respond) {
    final dio = fakeDio(respond);
    adapter = dio.httpClientAdapter as FakeAdapter;
    return ReportsCubit(api: TarkloApi(dio: dio));
  }

  List<String> calls() => [for (final r in adapter.requests) '${r.path}${r.queryParameters.isEmpty ? '' : ' ${r.queryParameters}'}'];

  test('start loads the classes and the all-classes overview', () async {
    final cubit = cubitWith(reportsServer());
    await cubit.start();
    final s = cubit.state;
    expect(s.classesLoad, Load.ready);
    expect(s.classes.map((c) => c.name), ['10 B', '10 A', '9 C']);
    expect(s.overviewLoad, Load.ready);
    expect(s.overview!.classes.length, 3);
    expect(s.contextOverview, same(s.overview));
    expect(s.route, '/reports');
    expect(calls(), ['/classes {archived: false}', '/reports/overview {weeks: 12}']);
  });

  test('a class tab loads its overview and reuses the cached all-classes one', () async {
    final cubit = cubitWith(reportsServer());
    await cubit.start();
    await cubit.selectClass(2);
    final s = cubit.state;
    expect(s.overview!.classes.single.id, 2);
    expect(s.contextOverview!.classes.length, 3);
    expect(s.route, '/reports?class=2');
    expect(calls().last, '/reports/overview {classId: 2, weeks: 12}');
    expect(calls().where((c) => c.startsWith('/reports/overview')).length, 2);

    // Back to All classes comes from the cache.
    await cubit.selectClass(null);
    expect(cubit.state.overview!.classes.length, 3);
    expect(calls().where((c) => c.startsWith('/reports/overview')).length, 2);
  });

  test('a slow response for an old filter never replaces the newer one', () async {
    final slow = Completer<ResponseBody>();
    final cubit = cubitWith(reportsServer(override: (o) => o.path == '/reports/overview' && o.queryParameters['classId'] == 1 ? slow.future : null));
    await cubit.start();
    final first = cubit.selectClass(1);
    await cubit.selectClass(3);
    slow.complete(jsonBody(overviewJson(classId: 1)));
    await first;
    expect(cubit.state.classId, 3);
    expect(cubit.state.overview!.classes.single.id, 3);
  });

  test('the period reloads with the new weeks and goes in the route', () async {
    final cubit = cubitWith(reportsServer());
    await cubit.start(classId: 1);
    await cubit.selectWeeks(4);
    expect(cubit.state.overview!.weeks, 4);
    expect(cubit.state.route, '/reports?class=1&weeks=4');
    await cubit.selectWeeks(7); // not a period: falls back to the default
    expect(cubit.state.weeks, 12);
  });

  test('an unknown class in the route falls back to all classes', () async {
    final cubit = cubitWith(reportsServer());
    await cubit.start(classId: 99);
    expect(cubit.state.classId, isNull);
    expect(cubit.state.route, '/reports');
  });

  test('no classes: nothing else is fetched', () async {
    final cubit = cubitWith(reportsServer(classList: []));
    await cubit.start();
    expect(cubit.state.classesLoad, Load.ready);
    expect(cubit.state.classes, isEmpty);
    expect(calls(), ['/classes {archived: false}']);
  });

  test('a failed overview shows its error and Try again reloads', () async {
    var fail = true;
    final cubit = cubitWith(reportsServer(override: (o) => o.path == '/reports/overview' && fail ? Future.value(jsonBody({'error': 'boom'}, 500)) : null));
    await cubit.start();
    expect(cubit.state.overviewLoad, Load.failed);
    expect(cubit.state.overviewError, ReportsCubit.overviewErrorText);
    fail = false;
    await cubit.retry();
    expect(cubit.state.overviewLoad, Load.ready);
  });

  test('failed classes show the classes error', () async {
    final cubit = cubitWith((o) async => throw DioException.connectionError(requestOptions: o, reason: 'refused'));
    await cubit.start();
    expect(cubit.state.classesLoad, Load.failed);
    expect(cubit.state.classesError, ReportsCubit.classesErrorText);
  });

  group('one student', () {
    test('the route with class and student opens their report', () async {
      final cubit = cubitWith(reportsServer());
      await cubit.start(classId: 1, studentId: 's-kabir');
      final s = cubit.state;
      expect(s.view, ReportsView.student);
      expect(s.student!.student.name, 'Kabir Mehta');
      expect(s.route, '/reports?class=1&student=s-kabir');
      expect(calls(), contains('/reports/students/s-kabir {classId: 1, weeks: 12}'));
    });

    test('a student without a class is found through the rosters', () async {
      final cubit = cubitWith(reportsServer());
      await cubit.start(studentId: 's-aditya');
      expect(cubit.state.studentClassId, 2);
      expect(cubit.state.studentLoad, Load.ready);
      expect(cubit.state.route, '/reports?class=2&student=s-aditya');
    });

    test('a student in none of the classes says so', () async {
      final cubit = cubitWith(reportsServer());
      await cubit.start(studentId: 's-nobody');
      expect(cubit.state.studentLoad, Load.failed);
      expect(cubit.state.studentError, ReportsCubit.studentNotFoundText);
    });

    test('the switch opens the first student to watch, and back keeps the class tab', () async {
      final cubit = cubitWith(reportsServer());
      await cubit.start(classId: 2);
      await cubit.showStudentView();
      expect(cubit.state.view, ReportsView.student);
      expect(cubit.state.studentId, 's-ishita');
      expect(cubit.state.studentClassId, 1);
      await cubit.showClasses();
      expect(cubit.state.route, '/reports?class=2');
      // The same student comes back without another request.
      final before = adapter.requests.length;
      await cubit.showStudentView();
      expect(cubit.state.studentId, 's-ishita');
      expect(adapter.requests.length, before);
    });

    test('with nobody to watch, the switch opens the first student of the class', () async {
      final cubit = cubitWith(
        reportsServer(
          override: (o) => o.path == '/reports/overview' ? Future.value(jsonBody({...overviewJson(classId: o.queryParameters['classId'] as int?), 'watchlist': <Object>[]})) : null,
        ),
      );
      await cubit.start(classId: 3);
      await cubit.showStudentView();
      expect(cubit.state.studentId, 's-meher');
      expect(cubit.state.studentClassId, 3);
    });

    test('route changes from back and forward apply once', () async {
      final cubit = cubitWith(reportsServer());
      await cubit.start();
      await cubit.applyRoute(classId: 1, studentId: 's-kabir');
      expect(cubit.state.view, ReportsView.student);
      final before = adapter.requests.length;
      await cubit.applyRoute(classId: 1, studentId: 's-kabir');
      expect(adapter.requests.length, before);
      await cubit.applyRoute(classId: 1);
      expect(cubit.state.view, ReportsView.classes);
      expect(cubit.state.classId, 1);
    });
  });
}
