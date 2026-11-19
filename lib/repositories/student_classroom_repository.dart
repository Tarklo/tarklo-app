import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/classroom_dto.dart';
import '../dto/rest/json_helpers.dart';
import '../models/classroom.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class StudentClassroomRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<List<Classroom>> getStudentClassrooms({
    required String studentId,
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final response = requireSuccess(
        await _client.get(
          '/students/$studentId/classrooms',
          queryParameters: {'limit': limit, 'offset': offset},
        ),
        fallback: 'Failed to fetch student classrooms.',
      );
      final data = response.data;
      if (data is Map) {
        return mapJsonList(asJsonMap(data)['classrooms'], ClassroomDto.fromJson);
      }
      return mapJsonList(data, ClassroomDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching student classrooms', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch student classrooms.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> joinClassroom({
    required String studentId,
    required String classroomCode,
  }) async {
    try {
      requireSuccess(
        await _client.post(
          '/students/$studentId/join-classroom',
          data: {'classroomCode': classroomCode},
        ),
        fallback: 'Failed to join classroom.',
      );
    } on DioException catch (error, stackTrace) {
      _logger.e('Error joining classroom', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to join classroom.', statusCode: error.response?.statusCode);
    }
  }
}
