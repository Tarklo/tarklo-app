import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/services/auth_session.dart';

class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.respond);

  final Future<ResponseBody> Function(RequestOptions options) respond;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) {
    requests.add(options);
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(Object? data, [int status = 200]) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

Dio fakeDio(Future<ResponseBody> Function(RequestOptions options) respond) =>
    Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (status) => status != null && status < 500))..httpClientAdapter = FakeAdapter(respond);

void main() {
  group('client helpers', () {
    test('drop null query params and parse the body', () async {
      final dio = fakeDio((_) async => json([]));
      final questions = await BanksApi(dio: dio).listQuestions(type: QuestionType.msq, sort: QuestionSort.points);
      expect(questions, isEmpty);
      final request = (dio.httpClientAdapter as FakeAdapter).requests.single;
      expect(request.path, '/questions');
      expect(request.queryParameters, {'type': 'msq', 'sort': 'points'});
    });

    test('4xx becomes ApiException with the server message', () async {
      final dio = fakeDio((_) async => json({'error': 'Already handed in', 'code': 'CONFLICT'}, 409));
      await expectLater(
        AssignmentsApi(dio: dio).submit(9, [AnswerInput.mcq(1, 0)]),
        throwsA(isA<ApiException>().having((e) => e.statusCode, 'statusCode', 409).having((e) => e.message, 'message', 'Already handed in')),
      );
    });

    test('connection errors become a friendly offline message', () async {
      final dio = fakeDio((options) async => throw DioException.connectionError(requestOptions: options, reason: 'refused'));
      await expectLater(ClassesApi(dio: dio).listClasses(), throwsA(isA<ApiException>().having((e) => e.message, 'message', offlineMessage)));
    });

    test('204 endpoints complete', () async {
      final dio = fakeDio((_) async => ResponseBody.fromString('', 204));
      await NotificationsApi(dio: dio).markRead();
      final request = (dio.httpClientAdapter as FakeAdapter).requests.single;
      expect(request.data, <String, dynamic>{});
    });
  });

  group('ApiClient 401 refresh', () {
    final dio = ApiClient.instance.dio;
    late int refreshCalls;

    setUp(() {
      refreshCalls = 0;
      AuthSession.instance.setTokens(accessToken: 'old', refreshToken: 'refresh-1');
      dio.httpClientAdapter = FakeAdapter((options) async {
        if (options.path == '/auth/refresh') {
          refreshCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 10));
          return json({'accessToken': 'new', 'refreshToken': 'refresh-2', 'expiresIn': 3600});
        }
        final authorised = options.headers['Authorization'] == 'Bearer new';
        return authorised ? json({'unread': 0, 'items': []}) : json({'error': 'unauthorized'}, 401);
      });
    });

    tearDown(AuthSession.instance.clear);

    test('concurrent 401s share one refresh and each request is retried', () async {
      final api = NotificationsApi(dio: dio);
      final results = await Future.wait([api.listNotifications(), api.listNotifications(), api.listNotifications()]);
      expect(results, hasLength(3));
      expect(refreshCalls, 1);
      expect(AuthSession.instance.accessToken, 'new');
      expect(AuthSession.instance.refreshToken, 'refresh-2');
    });

    test('without a refresh token the 401 is returned as is', () async {
      AuthSession.instance.refreshToken = null;
      await expectLater(NotificationsApi(dio: dio).listNotifications(), throwsA(isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401)));
      expect(refreshCalls, 0);
    });

    test('a failed refresh returns the original 401', () async {
      dio.httpClientAdapter = FakeAdapter((options) async {
        if (options.path == '/auth/refresh') {
          refreshCalls++;
          return json({'error': 'invalid refresh token'}, 401);
        }
        return json({'error': 'unauthorized'}, 401);
      });
      await expectLater(NotificationsApi(dio: dio).listNotifications(), throwsA(isA<ApiException>().having((e) => e.message, 'message', 'unauthorized')));
      expect(refreshCalls, 1);
    });
  });
}
