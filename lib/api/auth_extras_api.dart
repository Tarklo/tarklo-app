import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Password reset (public endpoints). Both return the server's message.
class AuthExtrasApi {
  AuthExtrasApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Always succeeds, whether or not the email exists.
  Future<String> forgotPassword(String email) => postJson(_dio, '/auth/forgot-password', body: {'email': email}, parse: _message);

  /// 400 for a bad, expired or used token, or a password under 8 characters.
  Future<String> resetPassword({required String token, required String password}) =>
      postJson(_dio, '/auth/reset-password', body: {'token': token, 'password': password}, parse: _message);

  static String _message(dynamic data) => readString(asJson(data)['message']);
}
