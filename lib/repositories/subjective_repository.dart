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
        await _client.post('/banks/${subjective.bankId}/subjective', data: SubjectiveDto.toJson(subjective, forCreation: true)),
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
      final path = (bankId != null && bankId.isNotEmpty) ? '/banks/$bankId/subjective' : '/subjective';
      final response = requireSuccess(await _client.get(path), fallback: 'Failed to fetch Subjectives.');
      return pageItems(mapJsonList(response.data, SubjectiveDto.fromJson), limit, offset);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Subjectives', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch Subjectives.', statusCode: error.response?.statusCode);
    }
  }

  Future<Subjective> updateSubjective(String id, Subjective subjective) async {
    try {
      final response = requireSuccess(
        await _client.put('/subjective/$id', data: SubjectiveDto.toJson(subjective)),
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
      requireSuccess(await _client.delete('/subjective/$id'), fallback: 'Failed to delete Subjective.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting Subjective', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete Subjective.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<Subjective>> createBulkSubjectives(List<Subjective> subjectives) async {
    final created = <Subjective>[];
    for (final subjective in subjectives) {
      created.add(await createSubjective(subjective));
    }
    return created;
  }
}
