import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/json_helpers.dart';
import '../dto/rest/mcq_dto.dart';
import '../models/questions/mcq.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class MCQRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<MCQ> createMCQ(MCQ mcq) async {
    try {
      final response = requireSuccess(
        await _client.post('/banks/${mcq.bankId}/mcq', data: McqDto.toJson(mcq, forCreation: true)),
        fallback: 'Failed to create MCQ.',
      );
      return McqDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating MCQ', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create MCQ.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<MCQ>> getMCQs({String? bankId, int limit = 10, int offset = 0}) async {
    try {
      final path = (bankId != null && bankId.isNotEmpty) ? '/banks/$bankId/mcq' : '/mcq';
      final response = requireSuccess(await _client.get(path), fallback: 'Failed to fetch MCQs.');
      return pageItems(mapJsonList(response.data, McqDto.fromJson), limit, offset);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching MCQs', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch MCQs.', statusCode: error.response?.statusCode);
    }
  }

  Future<MCQ> updateMCQ(String id, MCQ mcq) async {
    try {
      final response = requireSuccess(await _client.put('/mcq/$id', data: McqDto.toJson(mcq)), fallback: 'Failed to update MCQ.');
      return McqDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating MCQ', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update MCQ.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteMCQ(String id) async {
    try {
      requireSuccess(await _client.delete('/mcq/$id'), fallback: 'Failed to delete MCQ.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting MCQ', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete MCQ.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<MCQ>> createBulkMCQs(List<MCQ> mcqs) async {
    final created = <MCQ>[];
    for (final mcq in mcqs) {
      created.add(await createMCQ(mcq));
    }
    return created;
  }
}
