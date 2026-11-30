import 'dart:async';

import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../services/auth_session.dart';

class ApiClient {
  ApiClient._() {
    dio = Dio(BaseOptions(baseUrl: AppConstants.backendDomain, validateStatus: (status) => status != null && status < 500));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = AuthSession.instance.accessToken;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        // validateStatus lets 4xx through, so a 401 normally arrives here rather than in onError.
        onResponse: (response, handler) async {
          if (!_canRefresh(response.statusCode, response.requestOptions)) {
            handler.next(response);
            return;
          }
          try {
            handler.next(await _refreshAndRetry(response.requestOptions) ?? response);
          } on DioException catch (error) {
            handler.reject(error);
          }
        },
        onError: (error, handler) async {
          if (!_canRefresh(error.response?.statusCode, error.requestOptions)) {
            handler.next(error);
            return;
          }
          try {
            final retried = await _refreshAndRetry(error.requestOptions);
            if (retried == null) {
              handler.next(error);
            } else {
              handler.resolve(retried);
            }
          } on DioException catch (retryError) {
            handler.next(retryError);
          }
        },
      ),
    );
  }

  static final ApiClient instance = ApiClient._();

  static const _retriedKey = 'tarkloRetriedAfterRefresh';

  late final Dio dio;

  /// Shared by concurrent 401s so the refresh token is used once.
  Completer<bool>? _refreshing;

  bool _canRefresh(int? statusCode, RequestOptions options) {
    final refreshToken = AuthSession.instance.refreshToken;
    return statusCode == 401 && options.extra[_retriedKey] != true && !options.path.contains('/auth/') && refreshToken != null && refreshToken.isNotEmpty;
  }

  /// Refreshes the tokens and replays [options] once. Returns null when the refresh fails.
  Future<Response<dynamic>?> _refreshAndRetry(RequestOptions options) async {
    // A request sent before another one already refreshed only needs the retry.
    final token = AuthSession.instance.accessToken;
    final sentWithCurrentToken = options.headers['Authorization'] == (token == null || token.isEmpty ? null : 'Bearer $token');
    if (sentWithCurrentToken && !await _refreshTokens()) return null;
    return dio.fetch<dynamic>(options.copyWith(extra: {...options.extra, _retriedKey: true}));
  }

  /// Refreshes the session once, shared with any refresh already running. For requests that
  /// don't go through [dio] (the web's streaming `fetch`). Returns false when it can't.
  Future<bool> refreshTokens() {
    final refreshToken = AuthSession.instance.refreshToken;
    if (refreshToken == null || refreshToken.isEmpty) return Future.value(false);
    return _refreshTokens();
  }

  Future<bool> _refreshTokens() async {
    final pending = _refreshing;
    if (pending != null) return pending.future;
    final completer = _refreshing = Completer<bool>();
    try {
      completer.complete(await _requestNewTokens());
    } catch (_) {
      completer.complete(false);
    } finally {
      _refreshing = null;
    }
    return completer.future;
  }

  Future<bool> _requestNewTokens() async {
    final response = await dio.post<dynamic>('/auth/refresh', data: {'refreshToken': AuthSession.instance.refreshToken});
    final data = response.data;
    if (response.statusCode != 200 || data is! Map || data['accessToken'] is! String || data['refreshToken'] is! String) return false;
    AuthSession.instance.setTokens(accessToken: data['accessToken'] as String, refreshToken: data['refreshToken'] as String);
    return true;
  }
}
