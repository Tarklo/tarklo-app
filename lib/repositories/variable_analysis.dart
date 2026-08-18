import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/mcq_dto.dart';
import '../dto/rest/msq_dto.dart';
import '../dto/rest/nat_dto.dart';
import '../dto/rest/subjective_dto.dart';
import '../models/questions/mcq.dart';
import '../models/questions/msq.dart';
import '../models/questions/nat.dart';
import '../models/questions/subjective.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class VariableAnalysisRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<Map<String, dynamic>> detectVariables(dynamic question) async {
    try {
      final response = requireSuccess(
        await _client.post('/variable-analysis', data: _toJson(question)),
        fallback: 'Failed to detect variables.',
      );
      final data = response.data;
      if (data is Map) {
        return Map<String, dynamic>.from(data);
      }
      return {};
    } on DioException catch (error, stackTrace) {
      _logger.e('Error detecting variables', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to detect variables.', statusCode: error.response?.statusCode);
    }
  }

  Map<String, dynamic> _toJson(dynamic question) {
    if (question is MCQ) return McqDto.toJson(question);
    if (question is MSQ) return MsqDto.toJson(question);
    if (question is NAT) return NatDto.toJson(question);
    if (question is Subjective) return SubjectiveDto.toJson(question);
    if (question is Map<String, dynamic>) return question;
    throw ArgumentError('Unsupported question type for variable analysis: ${question.runtimeType}');
  }
}
