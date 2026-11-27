import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../dto/rest/json_helpers.dart';
import '../dto/rest/user_dto.dart';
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
        fallback: 'Failed to register.',
      );
      return UserDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error registering', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to register.', statusCode: error.response?.statusCode);
    }
  }

  Future<AuthSessionResult> login({required String email, required String password}) async {
    try {
      final response = requireSuccess(
        await _client.post('/auth/login', data: {'email': email, 'password': password}),
        fallback: 'Failed to sign in.',
      );
      return _storeSession(response);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error signing in', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to sign in.', statusCode: error.response?.statusCode);
    }
  }

  Future<AuthSessionResult> loginWithGoogle(String idToken) async {
    try {
      final response = requireSuccess(
        await _client.post('/auth/google', data: {'idToken': idToken}),
        fallback: 'Failed to sign in with Google.',
      );
      return _storeSession(response);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error signing in with Google', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to sign in with Google.', statusCode: error.response?.statusCode);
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
      throw ApiException('Missing refresh token.', statusCode: 401);
    }
    try {
      final response = requireSuccess(
        await _client.post('/auth/refresh', data: {'refreshToken': refreshToken}),
        fallback: 'Failed to refresh session.',
      );
      final data = asJsonMap(response.data);
      AuthSession.instance.setTokens(
        accessToken: jsonString(data['accessToken']),
        refreshToken: jsonString(data['refreshToken']),
      );
    } on DioException catch (error, stackTrace) {
      _logger.e('Error refreshing session', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to refresh session.', statusCode: error.response?.statusCode);
    }
  }

  Future<TarkloUser> me() async {
    try {
      final response = requireSuccess(await _client.get('/auth/me'), fallback: 'Failed to fetch current user.');
      return UserDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching current user', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch current user.', statusCode: error.response?.statusCode);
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
