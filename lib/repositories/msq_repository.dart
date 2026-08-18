import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/json_helpers.dart';
import '../dto/rest/msq_dto.dart';
import '../models/questions/msq.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class MSQRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<MSQ> createMSQ(MSQ msq) async {
    try {
      final response = requireSuccess(
        await _client.post('/msqs', data: MsqDto.toJson(msq, forCreation: true)),
        fallback: 'Failed to create MSQ.',
      );
      return MsqDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating MSQ', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create MSQ.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<MSQ>> getMSQs({String? bankId, int limit = 10, int offset = 0}) async {
    try {
      final queryParams = {
        'limit': limit.toString(),
        'offset': offset.toString(),
        if (bankId != null) 'bankId': bankId,
      };
      final response = requireSuccess(
        await _client.get('/msqs', queryParameters: queryParams),
        fallback: 'Failed to fetch MSQs.',
      );
      return mapJsonList(response.data, MsqDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching MSQs', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch MSQs.', statusCode: error.response?.statusCode);
    }
  }

  Future<MSQ> updateMSQ(String id, MSQ msq) async {
    try {
      final response = requireSuccess(
        await _client.put('/msqs/$id', data: MsqDto.toJson(msq)),
        fallback: 'Failed to update MSQ.',
      );
      return MsqDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating MSQ', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update MSQ.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteMSQ(String id) async {
    try {
      requireSuccess(await _client.delete('/msqs/$id'), fallback: 'Failed to delete MSQ.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting MSQ', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete MSQ.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<MSQ>> createBulkMSQs(List<MSQ> msqs) async {
    try {
      final response = requireSuccess(
        await _client.post('/msqs/bulk', data: msqs.map((msq) => MsqDto.toJson(msq, forCreation: true)).toList()),
        fallback: 'Failed to save bulk MSQs.',
      );
      return mapJsonList(response.data, MsqDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating bulk MSQs', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to save bulk MSQs.', statusCode: error.response?.statusCode);
    }
  }
}
