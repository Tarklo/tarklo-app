import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/json_helpers.dart';
import '../dto/rest/question_bank_dto.dart';
import '../models/question_bank.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class QuestionBankRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<QuestionBank> createQuestionBank(String name, String topic, String teacherId, List<String> tags) async {
    try {
      final response = requireSuccess(
        await _client.post(
          '/question-banks',
          data: {'name': name, 'topic': topic, 'teacherId': teacherId, 'tags': tags},
        ),
        fallback: 'Failed to create question bank.',
      );
      return QuestionBankDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating Question Bank', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create question bank.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<QuestionBank>> getQuestionBanks({
    required String teacherId,
    int limit = 10,
    int offset = 0,
    String? searchQuery,
  }) async {
    try {
      final queryParams = {
        'limit': limit.toString(),
        'offset': offset.toString(),
        'teacherId': teacherId,
        if (searchQuery != null && searchQuery.isNotEmpty) 'q': searchQuery,
      };
      final response = requireSuccess(
        await _client.get('/question-banks', queryParameters: queryParams),
        fallback: 'Failed to fetch question banks.',
      );
      return mapJsonList(response.data, QuestionBankDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Question Banks', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch question banks.', statusCode: error.response?.statusCode);
    }
  }

  Future<QuestionBank> getQuestionBank(String id) async {
    try {
      final response = requireSuccess(
        await _client.get('/question-banks/$id'),
        fallback: 'Failed to fetch question bank.',
      );
      return QuestionBankDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Question Bank', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch question bank.', statusCode: error.response?.statusCode);
    }
  }

  Future<QuestionBank> updateQuestionBank(String id, QuestionBank questionBank) async {
    try {
      final response = requireSuccess(
        await _client.put('/question-banks/$id', data: QuestionBankDto.toJson(questionBank)),
        fallback: 'Failed to update question bank.',
      );
      return QuestionBankDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating Question Bank', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update question bank.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteQuestionBank(String id) async {
    try {
      requireSuccess(await _client.delete('/question-banks/$id'), fallback: 'Failed to delete question bank.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting Question Bank', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete question bank.', statusCode: error.response?.statusCode);
    }
  }
}
