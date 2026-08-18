import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/json_helpers.dart';
import '../dto/rest/teacher_dto.dart';
import '../models/teacher.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class TeacherRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<Teacher> createTeacher({required String name, required String email}) async {
    try {
      final response = requireSuccess(
        await _client.post('/teachers', data: {'name': name, 'email': email}),
        fallback: 'Failed to create teacher.',
      );
      return TeacherDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating teacher', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create teacher.', statusCode: error.response?.statusCode);
    }
  }

  Future<Teacher> getTeacher(String id) async {
    try {
      final response = requireSuccess(
        await _client.get('/teachers/$id'),
        fallback: 'Failed to fetch teacher.',
      );
      return TeacherDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching teacher', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch teacher.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteTeacher(String id) async {
    try {
      requireSuccess(await _client.delete('/teachers/$id'), fallback: 'Failed to delete teacher.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting teacher', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete teacher.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<Teacher>> getTeachers({String? email, int limit = 10, int offset = 0}) async {
    try {
      final filters = <String, String>{
        'limit': limit.toString(),
        'offset': offset.toString(),
        if (email != null) 'email': email,
      };
      final response = requireSuccess(
        await _client.get('/teachers', queryParameters: filters),
        fallback: 'Failed to fetch teachers.',
      );
      return mapJsonList(response.data, TeacherDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching teachers', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch teachers.', statusCode: error.response?.statusCode);
    }
  }

  Future<Teacher> updateTeacher(String id, Teacher teacher) async {
    try {
      final response = requireSuccess(
        await _client.put('/teachers/$id', data: TeacherDto.toJson(teacher)),
        fallback: 'Failed to update teacher.',
      );
      return TeacherDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating teacher', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update teacher.', statusCode: error.response?.statusCode);
    }
  }
}
