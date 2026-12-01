import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../dto/rest/json_helpers.dart';
import '../dto/rest/user_dto.dart';
import '../i18n/strings.g.dart';
import '../models/tarklo_user.dart';
import '../services/auth_session.dart';
import 'api_client.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class AuthSessionResult {
  final TarkloUser user;
  final String accessToken;
  final String refreshToken;
  final int expiresIn;

  AuthSessionResult({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
    required this.expiresIn,
  });
}

class AuthRepository {
  final Dio _client = ApiClient.instance.dio;
  final Logger _logger = Logger();

  Future<TarkloUser> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    String? role,
  }) async {
    try {
      final response = requireSuccess(
        await _client.post(
          '/auth/register',
          data: {
            'firstName': firstName,
            'lastName': lastName,
            'email': email,
            'password': password,
            'termsAccepted': true,
            'role': ?role,
          },
        ),
        fallback: t.errors.auth.register,
      );
      return UserDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error registering', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? t.errors.auth.register, statusCode: error.response?.statusCode);
    }
  }

  Future<AuthSessionResult> login({required String email, required String password}) async {
    try {
      final response = requireSuccess(
        await _client.post('/auth/login', data: {'email': email, 'password': password}),
        fallback: t.errors.auth.signIn,
      );
      return _storeSession(response);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error signing in', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? t.errors.auth.signIn, statusCode: error.response?.statusCode);
    }
  }

  Future<AuthSessionResult> loginWithGoogle(String idToken) async {
    try {
      final response = requireSuccess(
        await _client.post('/auth/google', data: {'idToken': idToken}),
        fallback: t.errors.auth.google,
      );
      return _storeSession(response);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error signing in with Google', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? t.errors.auth.google, statusCode: error.response?.statusCode);
    }
  }

  AuthSessionResult _storeSession(Response response) {
    final data = asJsonMap(response.data);
    final result = AuthSessionResult(
      user: UserDto.fromJson(asJsonMap(data['user'])),
      accessToken: jsonString(data['accessToken']),
      refreshToken: jsonString(data['refreshToken']),
      expiresIn: jsonInt(data['expiresIn']),
    );
    AuthSession.instance.setTokens(accessToken: result.accessToken, refreshToken: result.refreshToken);
    return result;
  }

  Future<void> refresh() async {
    final refreshToken = AuthSession.instance.refreshToken;
    if (refreshToken == null || refreshToken.isEmpty) {
      throw ApiException(t.errors.auth.noRefreshToken, statusCode: 401);
    }
    try {
      final response = requireSuccess(
        await _client.post('/auth/refresh', data: {'refreshToken': refreshToken}),
        fallback: t.errors.auth.refresh,
      );
      final data = asJsonMap(response.data);
      AuthSession.instance.setTokens(
        accessToken: jsonString(data['accessToken']),
        refreshToken: jsonString(data['refreshToken']),
      );
    } on DioException catch (error, stackTrace) {
      _logger.e('Error refreshing session', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? t.errors.auth.refresh, statusCode: error.response?.statusCode);
    }
  }

  Future<TarkloUser> me() async {
    try {
      final response = requireSuccess(await _client.get('/auth/me'), fallback: t.errors.auth.me);
      return UserDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching current user', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? t.errors.auth.me, statusCode: error.response?.statusCode);
    }
  }

  Future<void> logout() async {
    try {
      if (AuthSession.instance.hasAccessToken) {
        await _client.post('/auth/logout');
      }
    } catch (error, stackTrace) {
      _logger.w('Error signing out of API', error: error, stackTrace: stackTrace);
    } finally {
      AuthSession.instance.clear();
    }
  }
}
