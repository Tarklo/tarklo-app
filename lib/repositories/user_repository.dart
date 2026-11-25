import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../dto/rest/json_helpers.dart';
import '../dto/rest/user_dto.dart';
import '../models/tarklo_user.dart';
import 'api_client.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class UserRepository {
  final Dio _client = ApiClient.instance.dio;
  final Logger _logger = Logger();

  Future<TarkloUser> createUser({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    String? role,
    String? displayPictureUrl,
  }) async {
    try {
      final response = requireSuccess(
        await _client.post(
          '/users',
          data: {
            'firstName': firstName,
            'lastName': lastName,
            'email': email,
            'password': password,
            'termsAccepted': true,
            'role': ?role,
            'displayPictureUrl': ?displayPictureUrl,
          },
        ),
        fallback: 'Failed to create user.',
      );
      return UserDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating user', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create user.', statusCode: error.response?.statusCode);
    }
  }

  Future<TarkloUser> getUser(String id) async {
    try {
      final response = requireSuccess(await _client.get('/users/$id'), fallback: 'Failed to fetch user.');
      return UserDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching user', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch user.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteUser(String id) async {
    try {
      requireSuccess(await _client.delete('/users/$id'), fallback: 'Failed to delete user.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting user', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete user.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<TarkloUser>> getUsers({
    String? email,
    String? role,
    String? searchQuery,
    String? rollNo,
    String? classIds,
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final filters = <String, String>{
        'limit': limit.toString(),
        'offset': offset.toString(),
        if (email != null && email.isNotEmpty) 'email': email,
        if (role != null && role.isNotEmpty) 'role': role,
        if (searchQuery != null && searchQuery.isNotEmpty) 'q': searchQuery,
        if (rollNo != null && rollNo.isNotEmpty) 'rollNo': rollNo,
        if (classIds != null && classIds.isNotEmpty) 'classIds': classIds,
      };
      final response = requireSuccess(await _client.get('/users', queryParameters: filters), fallback: 'Failed to fetch users.');
      return mapJsonList(response.data, UserDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching users', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch users.', statusCode: error.response?.statusCode);
    }
  }

  Future<TarkloUser> updateUser(TarkloUser user, {String? role}) async {
    try {
      final payload = UserDto.toUpdateJson(user);
      if (role != null) {
        payload['role'] = role;
      }
      final response = requireSuccess(await _client.put('/users/${user.id}', data: payload), fallback: 'Failed to update user.');
      return UserDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating user', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update user.', statusCode: error.response?.statusCode);
    }
  }
}
