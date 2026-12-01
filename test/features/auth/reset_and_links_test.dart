import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/auth/state/auth_links.dart';
import 'package:tarklo/features/auth/state/auth_message.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/features/auth/state/reset_password_cubit.dart';

class _Adapter implements HttpClientAdapter {
  _Adapter(this.respond);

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

ResponseBody _json(Object? data, [int status = 200]) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

Dio _dio(Future<ResponseBody> Function(RequestOptions options) respond) =>
    Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (status) => status != null && status < 500))..httpClientAdapter = _Adapter(respond);

List<RequestOptions> _requests(Dio dio) => (dio.httpClientAdapter as _Adapter).requests;

void main() {
  group('reset password', () {
    ResetPasswordCubit make(Dio dio, {String? token = 'tok'}) => ResetPasswordCubit(
      token: token,
      api: TarkloApi(dio: dio),
      settle: Duration.zero,
    );

    test('a missing token is a bad link from the start', () {
      final cubit = ResetPasswordCubit(token: '  ');
      expect(cubit.state.stage, ResetStage.badLink);
      cubit.close();
    });

    test('checks length and the match before calling the server', () async {
      final dio = _dio((_) async => _json({'message': 'ok'}));
      final cubit = make(dio);
      await cubit.submit(password: 'short', confirm: 'short');
      expect(cubit.state.errors[ResetField.password]?.message, AuthMessage.errPass);
      expect(cubit.state.errors[ResetField.password]?.message.of(AppLocale.en.strings), 'Use at least 8 characters.');
      await cubit.submit(password: 'long enough', confirm: 'long enougH');
      expect(cubit.state.errors[ResetField.confirm]?.message, AuthMessage.errMismatch);
      expect(cubit.state.errors[ResetField.confirm]?.message.of(AppLocale.en.strings), 'The two passwords don’t match.');
      expect(_requests(dio), isEmpty);
      cubit.clearError(ResetField.confirm);
      expect(cubit.state.errors, isEmpty);
      await cubit.close();
    });

    test('success turns the button mint, then shows Password changed', () async {
      final dio = _dio((_) async => _json({'message': 'password updated'}));
      final cubit = make(dio);
      await cubit.submit(password: 'new password', confirm: 'new password');
      expect(cubit.state.success, isTrue);
      final request = _requests(dio).single;
      expect(request.path, '/auth/reset-password');
      expect(request.data, {'token': 'tok', 'password': 'new password'});
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.stage, ResetStage.changed);
      await cubit.close();
    });

    test('an expired token says so and offers a new link', () async {
      final dio = _dio((_) async => _json({'error': 'invalid or expired token', 'code': 'VALIDATION_ERROR'}, 400));
      final cubit = make(dio);
      await cubit.submit(password: 'new password', confirm: 'new password');
      expect(cubit.state.errors[ResetField.form]?.message, AuthMessage.errResetExpired);
      expect(cubit.state.errors[ResetField.form]?.message.of(AppLocale.en.strings), 'This reset link has expired or was already used. Ask for a new one.');
      expect(cubit.state.linkProblem, isTrue);
      expect(cubit.state.busy, isFalse);
      await cubit.close();
    });

    test('offline keeps the fields and says to check the connection', () async {
      final dio = _dio((options) async => throw DioException.connectionError(requestOptions: options, reason: 'refused'));
      final cubit = make(dio);
      await cubit.submit(password: 'new password', confirm: 'new password');
      expect(cubit.state.errors[ResetField.form]?.message, AuthMessage.errOffline);
      expect(cubit.state.linkProblem, isFalse);
      expect(cubit.state.stage, ResetStage.choose);
      await cubit.close();
    });
  });

  group('auth links', () {
    test('resend verification posts the address', () async {
      final dio = _dio((_) async => _json({'message': 'verification email sent'}));
      await ApiAuthLinks(dio: dio).resendVerification('meera@school.edu');
      final request = _requests(dio).single;
      expect(request.path, '/auth/resend-verification');
      expect(request.data, {'email': 'meera@school.edu'});
    });

    test('a 429 carries the wait from the server', () async {
      final dio = _dio((_) async => _json({'error': 'resend not available yet', 'code': 'COOLDOWN', 'retryAfterSeconds': 45}, 429));
      await expectLater(ApiAuthLinks(dio: dio).resendVerification('a@b.co'), throwsA(isA<TooSoon>().having((e) => e.retryAfterSeconds, 'retryAfterSeconds', 45)));
    });

    test('other failures become an ApiException', () async {
      final dio = _dio((_) async => _json({'error': 'email is required'}, 400));
      await expectLater(ApiAuthLinks(dio: dio).resendVerification(''), throwsA(isA<ApiException>().having((e) => e.statusCode, 'statusCode', 400)));
    });

    test('forgot password goes through the typed client', () async {
      final dio = _dio((_) async => _json({'message': 'ok'}));
      await ApiAuthLinks(api: TarkloApi(dio: dio)).forgotPassword('meera@school.edu');
      expect(_requests(dio).single.path, '/auth/forgot-password');
    });
  });

  group('memory', () {
    test('the map store keeps and clears values', () {
      final m = MapSignInMemory()..write('k', 'v');
      expect(m.read('k'), 'v');
      m.write('k', '');
      expect(m.read('k'), isNull);
    });

    test('the browser store works off the web too', () {
      const m = BrowserSignInMemory();
      m.write(BrowserSignInMemory.langKey, 'hi');
      expect(m.read(BrowserSignInMemory.langKey), anyOf('hi', isNull));
      m.write(BrowserSignInMemory.langKey, null);
    });
  });
}
