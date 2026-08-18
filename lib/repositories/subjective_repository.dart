import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/json_helpers.dart';
import '../dto/rest/subjective_dto.dart';
import '../models/questions/subjective.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class SubjectiveRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<Subjective> createSubjective(Subjective subjective) async {
    try {
      final response = requireSuccess(
        await _client.post('/subjectives', data: SubjectiveDto.toJson(subjective, forCreation: true)),
        fallback: 'Failed to create Subjective.',
      );
      return SubjectiveDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating Subjective', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create Subjective.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<Subjective>> getSubjectives({String? bankId, int limit = 10, int offset = 0}) async {
    try {
      final queryParams = {
        'limit': limit.toString(),
        'offset': offset.toString(),
        if (bankId != null) 'bankId': bankId,
      };
      final response = requireSuccess(
        await _client.get('/subjectives', queryParameters: queryParams),
        fallback: 'Failed to fetch Subjectives.',
      );
      return mapJsonList(response.data, SubjectiveDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Subjectives', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch Subjectives.', statusCode: error.response?.statusCode);
    }
  }

  Future<Subjective> updateSubjective(String id, Subjective subjective) async {
    try {
      final response = requireSuccess(
        await _client.put('/subjectives/$id', data: SubjectiveDto.toJson(subjective)),
        fallback: 'Failed to update Subjective.',
      );
      return SubjectiveDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating Subjective', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update Subjective.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteSubjective(String id) async {
    try {
      requireSuccess(await _client.delete('/subjectives/$id'), fallback: 'Failed to delete Subjective.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting Subjective', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete Subjective.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<Subjective>> createBulkSubjectives(List<Subjective> subjectives) async {
    try {
      final response = requireSuccess(
        await _client.post(
          '/subjectives/bulk',
          data: subjectives.map((subjective) => SubjectiveDto.toJson(subjective, forCreation: true)).toList(),
        ),
        fallback: 'Failed to save bulk Subjectives.',
      );
      return mapJsonList(response.data, SubjectiveDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating bulk Subjectives', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to save bulk Subjectives.', statusCode: error.response?.statusCode);
    }
  }
}
