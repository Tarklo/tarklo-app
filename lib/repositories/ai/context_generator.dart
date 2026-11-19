import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../constants/app_constants.dart';
import '../api_exception.dart';
import '../dio_helpers.dart';

class AIRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<String> generateContext(String question, List<String> keywords) async {
    try {
      final response = requireSuccess(
        await _client.post(
          '/ai/generate-context',
          data: {'question': question, 'keywords': keywords},
        ),
        fallback: 'Failed to generate context.',
      );
      final data = response.data;
      if (data is Map && data['content'] != null) {
        return data['content'].toString();
      }
      return data.toString();
    } on DioException catch (error, stackTrace) {
      _logger.e('Error generating context', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to generate context.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> overwriteQuestionWithContext(
    String questionId,
    String questionType,
    String contextualizedQuestion,
  ) async {
    try {
      requireSuccess(
        await _client.patch(
          '/${questionType.toLowerCase()}s/$questionId',
          data: {'question': contextualizedQuestion},
        ),
        fallback: 'Failed to overwrite question with context.',
      );
    } on DioException catch (error, stackTrace) {
      _logger.e('Error overriding question with context', error: error, stackTrace: stackTrace);
      throw ApiException(
        error.message ?? 'Failed to overwrite question with context.',
        statusCode: error.response?.statusCode,
      );
    }
  }
}
