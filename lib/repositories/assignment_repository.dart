import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/assignment_dto.dart';
import '../dto/rest/assignment_extended_dto.dart';
import '../dto/rest/json_helpers.dart';
import '../models/assignments.dart';
import '../models/extended/assignment_extended.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class AssignmentRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<Assignment> createAssignment(Assignment assignment) async {
    try {
      final response = requireSuccess(
        await _client.post('/assignments/', data: AssignmentDto.toJson(assignment)),
        fallback: 'Failed to create assignment.',
      );
      return AssignmentDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating Assignment', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create assignment.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<Assignment>> getAssignments({
    required String teacherId,
    int limit = 10,
    int offset = 0,
    String? searchQuery,
  }) async {
    try {
      final queryParams = {
        'teacherId': teacherId,
        'limit': limit.toString(),
        'offset': offset.toString(),
        'extended': 'false',
        if (searchQuery != null && searchQuery.isNotEmpty) 'q': searchQuery,
      };
      final response = requireSuccess(
        await _client.get('/assignments/', queryParameters: queryParams),
        fallback: 'Failed to fetch assignments.',
      );
      return mapJsonList(response.data, AssignmentDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Assignments', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch assignments.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<AssignmentExtended>> getExtendedAssignments({
    required String teacherId,
    int limit = 10,
    int offset = 0,
    String? searchQuery,
  }) async {
    try {
      final queryParams = {
        'teacherId': teacherId,
        'limit': limit.toString(),
        'offset': offset.toString(),
        'extended': 'true',
        if (searchQuery != null && searchQuery.isNotEmpty) 'q': searchQuery,
      };
      final response = requireSuccess(
        await _client.get('/assignments/', queryParameters: queryParams),
        fallback: 'Failed to fetch assignments.',
      );
      return mapJsonList(response.data, AssignmentExtendedDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching extended Assignments', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch assignments.', statusCode: error.response?.statusCode);
    }
  }

  Future<Assignment> getAssignment({required String id}) async {
    try {
      final response = requireSuccess(
        await _client.get('/assignments/$id', queryParameters: {'extended': 'false'}),
        fallback: 'Failed to fetch assignment.',
      );
      return AssignmentDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Assignment', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch assignment.', statusCode: error.response?.statusCode);
    }
  }

  Future<AssignmentExtended> getExtendedAssignment({required String id}) async {
    try {
      final response = requireSuccess(
        await _client.get('/assignments/$id', queryParameters: {'extended': 'true'}),
        fallback: 'Failed to fetch assignment.',
      );
      return AssignmentExtendedDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching extended Assignment', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch assignment.', statusCode: error.response?.statusCode);
    }
  }

  Future<Assignment> updateAssignment(String id, Assignment assignment) async {
    try {
      final response = requireSuccess(
        await _client.put('/assignments/$id', data: AssignmentDto.toJson(assignment)),
        fallback: 'Failed to update assignment.',
      );
      return AssignmentDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating Assignment', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update assignment.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteAssignment(String id) async {
    try {
      requireSuccess(await _client.delete('/assignments/$id'), fallback: 'Failed to delete assignment.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting Assignment', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete assignment.', statusCode: error.response?.statusCode);
    }
  }
}
