import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/dto/rest/user_dto.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/repositories/auth_repository.dart';
import 'package:tarklo/repositories/dio_helpers.dart';
import 'package:universal_html/html.dart' as html;

/// The server said to wait before sending another email (429).
class TooSoon implements Exception {
  const TooSoon(this.retryAfterSeconds);

  final int? retryAfterSeconds;
}

/// The auth calls the sign-in screen makes itself, outside the auth bloc.
abstract interface class AuthLinks {
  /// Creates an email account. The server sends the verification email; no session yet.
  Future<void> register({required String name, required String email, required String password});

  /// POST /auth/resend-verification (not wrapped by AuthRepository). Throws [TooSoon] on 429.
  Future<void> resendVerification(String email);

  /// POST /auth/forgot-password. Always succeeds for a well-formed address.
  Future<void> forgotPassword(String email);
}

class ApiAuthLinks implements AuthLinks {
  ApiAuthLinks({TarkloApi? api, Dio? dio, AuthRepository? repository}) : _api = api, _dio = dio, _repository = repository;

  final TarkloApi? _api;
  final Dio? _dio;
  final AuthRepository? _repository;

  @override
  Future<void> register({required String name, required String email, required String password}) async {
    // The same split the auth bloc's AttemptEmailSignUp uses: first word, then the rest.
    final (first, last) = UserDto.splitDisplayName(name);
    await (_repository ?? AuthRepository()).register(firstName: first, lastName: last, email: email, password: password);
  }

  @override
  Future<void> resendVerification(String email) async {
    final dio = _dio ?? ApiClient.instance.dio;
    final Response<dynamic> response;
    try {
      response = await dio.post<dynamic>('/auth/resend-verification', data: {'email': email});
    } on DioException catch (error) {
      throw apiExceptionFrom(error);
    }
    if (response.statusCode == 429) {
      final data = response.data;
      final retry = data is Map ? data['retryAfterSeconds'] : null;
      throw TooSoon(retry is num ? retry.toInt() : null);
    }
    requireSuccess(response, fallback: requestFailedMessage);
  }

  @override
  Future<void> forgotPassword(String email) async {
    await (_api ?? TarkloApi.instance).auth.forgotPassword(email);
  }
}

/// What the screen keeps between reloads: the language (localStorage `tarklo-lang`, shared
/// with the landing page, as in the wireframe) and the address a link was sent to
/// (sessionStorage, so reloading Check your inbox brings the same step back).
abstract interface class SignInMemory {
  String? read(String key);
  void write(String key, String? value);
}

class BrowserSignInMemory implements SignInMemory {
  const BrowserSignInMemory();

  static const langKey = 'tarklo-lang';
  static const sentToKey = 'tarklo-sent-to';

  html.Storage _store(String key) => key == langKey ? html.window.localStorage : html.window.sessionStorage;

  @override
  String? read(String key) {
    try {
      return _store(key)[key];
    } catch (_) {
      return null;
    }
  }

  @override
  void write(String key, String? value) {
    try {
      if (value == null || value.isEmpty) {
        _store(key).remove(key);
      } else {
        _store(key)[key] = value;
      }
    } catch (_) {}
  }
}

/// For tests, and wherever storage is blocked.
class MapSignInMemory implements SignInMemory {
  final Map<String, String> values = {};

  @override
  String? read(String key) => values[key];

  @override
  void write(String key, String? value) {
    if (value == null || value.isEmpty) {
      values.remove(key);
    } else {
      values[key] = value;
    }
  }
}
