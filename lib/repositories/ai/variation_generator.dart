import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:uuid/uuid.dart';

import '../../constants/app_constants.dart';
import '../../dto/rest/json_helpers.dart';
import '../../dto/rest/mcq_dto.dart';
import '../../dto/rest/msq_dto.dart';
import '../../models/questions/mcq.dart';
import '../../models/questions/msq.dart';
import '../../models/questions/variation_spec.dart';
import '../api_exception.dart';
import '../dio_helpers.dart';

class VariationRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<List<MCQ>> generateMCQVariations(MCQ mcq, {VariationSpec spec = const VariationSpec()}) async {
    try {
      final response = requireSuccess(
        await _client.post(
          '/ai/generate-mcq',
          data: {
            'question': mcq.question,
            'options': mcq.options,
            'answerIndex': mcq.answerIndex,
            'variationSpec': spec.toJson(),
          },
        ),
        fallback: 'Failed to generate MCQ variations.',
      );
      return mapJsonList(asJsonMap(response.data)['variations'], (item) {
        return McqDto.fromJson({
          ...item,
          'id': const Uuid().v4(),
          'bankId': mcq.bankId,
          'variableIds': const <String>[],
          'points': mcq.points,
        });
      });
    } on DioException catch (error, stackTrace) {
      _logger.e('Error generating MCQ variations', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to generate MCQ variations.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<MSQ>> generateMSQVariations(MSQ msq, {VariationSpec spec = const VariationSpec()}) async {
    try {
      final response = requireSuccess(
        await _client.post(
          '/ai/generate-msq',
          data: {
            'question': msq.question,
            'options': msq.options,
            'answerIndices': msq.answerIndices,
            'variationSpec': spec.toJson(),
          },
        ),
        fallback: 'Failed to generate MSQ variations.',
      );
      return mapJsonList(asJsonMap(response.data)['variations'], (item) {
        return MsqDto.fromJson({
          ...item,
          'id': const Uuid().v4(),
          'bankId': msq.bankId,
          'variableIds': const <String>[],
          'points': msq.points,
        });
      });
    } on DioException catch (error, stackTrace) {
      _logger.e('Error generating MSQ variations', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to generate MSQ variations.', statusCode: error.response?.statusCode);
    }
  }
}
