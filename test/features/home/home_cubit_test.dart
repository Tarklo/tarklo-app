import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/home/state/home_cubit.dart';

import 'home_fixtures.dart';

void main() {
  test('loads the day from /home/today', () async {
    final (api, adapter) = fakeApi((_) async => jsonBody(busyDayJson()));
    final cubit = HomeCubit(api: api);
    expect(cubit.state, const HomeLoading());
    await cubit.load();
    final state = cubit.state as HomeLoaded;
    expect(adapter.requests.single.path, '/home/today');
    expect(state.today.teacher.firstName, 'Meera');
    expect(state.today.nextUp!.writtenToMark, 9);
    expect(state.today.tomorrow.sessions, hasLength(3));
    expect(state.isNewTeacher, isFalse);
    await cubit.close();
  });

  test('a teacher with no classes is new', () async {
    final (api, _) = fakeApi((_) async => jsonBody(newTeacherJson()));
    final cubit = HomeCubit(api: api);
    await cubit.load();
    expect((cubit.state as HomeLoaded).isNewTeacher, isTrue);
    await cubit.close();
  });

  test('offline reads as a load failure with what to do next', () async {
    final (api, _) = fakeApi((o) async => throw DioException.connectionError(requestOptions: o, reason: 'refused'));
    final cubit = HomeCubit(api: api);
    await cubit.load();
    expect(cubit.state, const HomeError(HomeCubit.loadFailedMessage));
    await cubit.close();
  });

  test("a 4xx keeps the server's words", () async {
    final (api, _) = fakeApi((_) async => jsonBody({'error': 'Only teachers have a Today page', 'code': 'FORBIDDEN'}, 403));
    final cubit = HomeCubit(api: api);
    await cubit.load();
    expect(cubit.state, const HomeError('Only teachers have a Today page'));
    await cubit.close();
  });

  test('Later hides Next up until shown again, and survives a reload', () async {
    final (api, _) = fakeApi((_) async => jsonBody(busyDayJson()));
    final cubit = HomeCubit(api: api);
    cubit.hideNextUp();
    expect(cubit.state, const HomeLoading(), reason: 'nothing to hide before the day loads');
    await cubit.load();
    cubit.hideNextUp();
    expect((cubit.state as HomeLoaded).nextUpHidden, isTrue);
    await cubit.load();
    expect((cubit.state as HomeLoaded).nextUpHidden, isTrue);
    cubit.showNextUp();
    expect((cubit.state as HomeLoaded).nextUpHidden, isFalse);
    await cubit.close();
  });

  test('retry after an error loads again', () async {
    var fail = true;
    final (api, adapter) = fakeApi((o) async {
      if (fail) throw DioException.connectionError(requestOptions: o, reason: 'refused');
      return jsonBody(quietDayJson());
    });
    final cubit = HomeCubit(api: api);
    await cubit.load();
    expect(cubit.state, isA<HomeError>());
    fail = false;
    final states = <Object>[];
    final sub = cubit.stream.listen(states.add);
    await cubit.load();
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    expect(states.first, const HomeLoading());
    expect(states.last, isA<HomeLoaded>());
    expect(adapter.requests, hasLength(2));
    await cubit.close();
  });
}
