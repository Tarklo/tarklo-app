import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:lumen_slate/constants/app_constants.dart';

import '../../dto/agents/agent_call_request.dart';
import '../../dto/agents/agent_response.dart';
import '../../dto/rest/json_helpers.dart';
import '../api_exception.dart';
import '../dio_helpers.dart';

class AgentRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<AIRawResponse> callAgent({required AgentCallRequest payload}) async {
    try {
      final response = requireSuccess(
        await _client.post(
          '/ai/agent',
          data: await payload.toFormData(),
          options: Options(contentType: 'multipart/form-data'),
        ),
        fallback: 'Failed to get agent response.',
      );
      return AIRawResponse.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error calling agent', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to get agent response.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<AIRawResponse>> fetchChatHistory({
    required String teacherId,
    int limit = 20,
    int offset = 0,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [];
  }
}
