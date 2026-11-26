import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/student/progress/state/progress_cubit.dart';

import 'progress_fakes.dart';

void main() {
  ProgressCubit cubitFor(FakeServer server) => ProgressCubit(api: apiFor(server), saveDelay: Duration.zero, savedFor: const Duration(hours: 1));

  test('start loads progress, settings and guardians', () async {
    final server = FakeServer(progressRoutes());
    final cubit = cubitFor(server);
    await cubit.start();
    final s = cubit.state;
    expect(s.load, ProgressLoad.ready);
    expect(s.classes.map((c) => c.subject), ['Physics', 'Maths', 'Chemistry']);
    expect(s.progress!.marks.length, 4);
    expect(s.goal, 80);
    expect(s.weeklySummary, isTrue);
    expect(s.guardians!.single.name, 'Rajesh Shah');
    expect(server.calls, containsAll(['GET /me/progress', 'GET /me/settings', 'GET /me/guardians']));
    await cubit.close();
  });

  test('a subject loads its own numbers once, then comes from the cache', () async {
    final server = FakeServer(progressRoutes());
    final cubit = cubitFor(server);
    await cubit.start();
    await cubit.selectClass(2);
    expect(cubit.state.classId, 2);
    expect(cubit.state.progress!.averageChange, -2);
    expect(cubit.state.route, '/student/progress?class=2');
    expect(server.calls.last, 'GET /me/progress {classId: 2}');
    await cubit.selectClass(null);
    await cubit.selectClass(2);
    expect(server.calls.where((c) => c.startsWith('GET /me/progress')).length, 2);
    expect(cubit.state.classes.length, 3, reason: 'filtering never hides the other subjects');
    await cubit.close();
  });

  test('a failed first load says so; a failed subject switch keeps the old numbers', () async {
    var fail = true;
    final routes = progressRoutes()..['GET /me/progress'] = (o) => fail ? serverError() : progressJson(classId: o.queryParameters['classId'] as int?);
    final cubit = cubitFor(FakeServer(routes));
    await cubit.start();
    expect(cubit.state.load, ProgressLoad.failed);
    expect(cubit.state.error, ProgressCubit.loadErrorText);
    fail = false;
    await cubit.retry();
    expect(cubit.state.load, ProgressLoad.ready);
    fail = true;
    await cubit.selectClass(3);
    expect(cubit.state.switchError, ProgressCubit.loadErrorText);
    expect(cubit.state.progress, isNotNull);
    await cubit.close();
  });

  test('the goal saves as it changes and rolls back when the save fails', () async {
    final settings = settingsJson();
    final routes = progressRoutes(settings: settings);
    final server = FakeServer(routes);
    final cubit = cubitFor(server);
    await cubit.start();
    cubit.setGoal(85);
    expect(cubit.state.goal, 85);
    await pumpEventQueue();
    expect(cubit.state.goalSave, SaveStatus.saved);
    expect(server.requests.last.data, {
      'goal': {'targetPercent': 85},
    });

    routes['PUT /me/settings'] = (_) => serverError();
    cubit.setGoal(90);
    await pumpEventQueue();
    expect(cubit.state.goal, 85);
    expect(cubit.state.goalSave, SaveStatus.failed);
    expect(cubit.state.goalError, ProgressCubit.goalErrorText);
    await cubit.close();
  });

  test('the goal stays within 40 and 100, and can be removed', () async {
    final cubit = cubitFor(FakeServer(progressRoutes()));
    await cubit.start();
    cubit.setGoal(120);
    expect(cubit.state.goal, 100);
    await pumpEventQueue();
    await cubit.removeGoal();
    expect(cubit.state.goal, isNull);
    cubit.startGoal();
    expect(cubit.state.goal, 75, reason: 'a step above the 74% average');
    await pumpEventQueue();
    await cubit.close();
  });

  test('the weekly summary switch is optimistic and rolls back on failure', () async {
    final routes = progressRoutes();
    final cubit = cubitFor(FakeServer(routes));
    await cubit.start();
    final saving = cubit.setWeeklySummary(false);
    expect(cubit.state.weeklySummary, isFalse);
    expect(cubit.state.familySave, SaveStatus.saving);
    await saving;
    expect(cubit.state.weeklySummary, isFalse);
    expect(cubit.state.familySave, SaveStatus.saved);

    final gate = Completer<Object?>();
    routes['PUT /me/settings'] = (_) => gate.future;
    final failing = cubit.setWeeklySummary(true);
    expect(cubit.state.weeklySummary, isTrue);
    gate.complete(serverError());
    await failing;
    expect(cubit.state.weeklySummary, isFalse);
    expect(cubit.state.familyError, ProgressCubit.familyErrorText);
    await cubit.close();
  });

  test('settings that fail to load leave progress showing', () async {
    final routes = progressRoutes()..['GET /me/settings'] = (_) => serverError();
    final cubit = cubitFor(FakeServer(routes));
    await cubit.start();
    expect(cubit.state.load, ProgressLoad.ready);
    expect(cubit.state.settingsFailed, isTrue);
    await cubit.close();
  });
}
