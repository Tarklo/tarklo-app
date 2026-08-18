import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../constants/app_constants.dart';
import '../../dto/rest/json_helpers.dart';
import '../api_exception.dart';
import '../dio_helpers.dart';

class QuestionSegmentationRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<List<String>> segmentQuestion(String question) async {
    try {
      final response = requireSuccess(
        await _client.post('/ai/segment-question', data: {'question': question}),
        fallback: 'Failed to segment question.',
      );
      final segmentedText = asJsonMap(response.data)['segmentedQuestion']?.toString() ?? '';
      return segmentedText
          .split('\n')
          .where((line) => line.trim().isNotEmpty)
          .map((line) => line.trim())
          .toList();
    } on DioException catch (error, stackTrace) {
      _logger.e('Error segmenting question', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to segment question.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> overrideQuestion(String questionId, String questionType, List<String> segmentedQuestions) async {
    try {
      requireSuccess(
        await _client.patch(
          '/${questionType.toLowerCase()}s/$questionId',
          data: {'question': _formatMultiPartQuestion(segmentedQuestions)},
        ),
        fallback: 'Failed to override question.',
      );
    } on DioException catch (error, stackTrace) {
      _logger.e('Error overriding question', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to override question.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> addQuestionWithParts(
    String questionType,
    String bankId,
    List<String> segmentedQuestions,
    Map<String, dynamic> questionData,
  ) async {
    try {
      final newQuestionData = Map<String, dynamic>.from(questionData)
        ..['question'] = _formatMultiPartQuestion(segmentedQuestions)
        ..['bankId'] = bankId;
      requireSuccess(
        await _client.post('/${questionType.toLowerCase()}s', data: newQuestionData),
        fallback: 'Failed to add question with parts.',
      );
    } on DioException catch (error, stackTrace) {
      _logger.e('Error adding question with parts', error: error, stackTrace: stackTrace);
      if (error.response?.data != null) {
        _logger.e('Error response data: ${error.response?.data}');
      }
      throw ApiException(error.message ?? 'Failed to add question with parts.', statusCode: error.response?.statusCode);
    }
  }

  String _formatMultiPartQuestion(List<String> segmentedQuestions) {
    final buffer = StringBuffer();
    for (int i = 0; i < segmentedQuestions.length; i++) {
      buffer.write('${i + 1}. ${segmentedQuestions[i]}');
      if (i < segmentedQuestions.length - 1) {
        buffer.write('\n\n');
      }
    }
    return buffer.toString();
  }
}
