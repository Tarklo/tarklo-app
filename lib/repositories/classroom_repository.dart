import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/classroom_dto.dart';
import '../dto/rest/classroom_extended_dto.dart';
import '../dto/rest/json_helpers.dart';
import '../models/classroom.dart';
import '../models/extended/classroom_extended.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class ClassroomRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<Classroom> createClassroom(Classroom classroom) async {
    try {
      final response = requireSuccess(
        await _client.post('/classrooms', data: ClassroomDto.toJson(classroom)),
        fallback: 'Failed to create classroom.',
      );
      return ClassroomDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating Classroom', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create classroom.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<Classroom>> getClassrooms({
    required List<String> teacherIds,
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final queryParams = {
        'teacherIds': teacherIds,
        'limit': limit.toString(),
        'offset': offset.toString(),
        'extended': 'false',
      };
      final response = requireSuccess(
        await _client.get('/classrooms', queryParameters: queryParams),
        fallback: 'Failed to fetch classrooms.',
      );
      return mapJsonList(response.data, ClassroomDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Classrooms', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch classrooms.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<ClassroomExtended>> getExtendedClassrooms({
    required List<String> teacherIds,
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final queryParams = {
        'teacherIds': teacherIds,
        'limit': limit.toString(),
        'offset': offset.toString(),
        'extended': 'true',
      };
      final response = requireSuccess(
        await _client.get('/classrooms', queryParameters: queryParams),
        fallback: 'Failed to fetch classrooms.',
      );
      return mapJsonList(response.data, ClassroomExtendedDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching extended Classrooms', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch classrooms.', statusCode: error.response?.statusCode);
    }
  }

  Future<Classroom> getClassroom({required String id}) async {
    try {
      final response = requireSuccess(
        await _client.get('/classrooms/$id', queryParameters: {'extended': 'false'}),
        fallback: 'Failed to fetch classroom.',
      );
      return ClassroomDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Classroom', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch classroom.', statusCode: error.response?.statusCode);
    }
  }

  Future<ClassroomExtended> getExtendedClassroom({required String id}) async {
    try {
      final response = requireSuccess(
        await _client.get('/classrooms/$id', queryParameters: {'extended': 'true'}),
        fallback: 'Failed to fetch classroom.',
      );
      return ClassroomExtendedDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching extended Classroom', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch classroom.', statusCode: error.response?.statusCode);
    }
  }

  Future<Classroom> updateClassroom(String id, Classroom classroom) async {
    try {
      final response = requireSuccess(
        await _client.put('/classrooms/$id', data: ClassroomDto.toJson(classroom)),
        fallback: 'Failed to update classroom.',
      );
      return ClassroomDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating Classroom', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update classroom.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteClassroom(String id) async {
    try {
      requireSuccess(await _client.delete('/classrooms/$id'), fallback: 'Failed to delete classroom.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting Classroom', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete classroom.', statusCode: error.response?.statusCode);
    }
  }
}
