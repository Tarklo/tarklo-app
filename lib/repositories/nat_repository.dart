import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/json_helpers.dart';
import '../dto/rest/nat_dto.dart';
import '../models/questions/nat.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class NATRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<NAT> createNAT(NAT nat) async {
    try {
      final response = requireSuccess(
        await _client.post('/banks/${nat.bankId}/nat', data: NatDto.toJson(nat, forCreation: true)),
        fallback: 'Failed to create NAT.',
      );
      return NatDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating NAT', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create NAT.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<NAT>> getNATs({String? bankId, int limit = 10, int offset = 0}) async {
    try {
      final path = (bankId != null && bankId.isNotEmpty) ? '/banks/$bankId/nat' : '/nat';
      final response = requireSuccess(await _client.get(path), fallback: 'Failed to fetch NATs.');
      return pageItems(mapJsonList(response.data, NatDto.fromJson), limit, offset);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching NATs', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch NATs.', statusCode: error.response?.statusCode);
    }
  }

  Future<NAT> updateNAT(String id, NAT nat) async {
    try {
      final response = requireSuccess(await _client.put('/nat/$id', data: NatDto.toJson(nat)), fallback: 'Failed to update NAT.');
      return NatDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating NAT', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update NAT.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteNAT(String id) async {
    try {
      requireSuccess(await _client.delete('/nat/$id'), fallback: 'Failed to delete NAT.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting NAT', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete NAT.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<NAT>> createBulkNATs(List<NAT> nats) async {
    final created = <NAT>[];
    for (final nat in nats) {
      created.add(await createNAT(nat));
    }
    return created;
  }
}
