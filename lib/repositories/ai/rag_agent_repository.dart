import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:lumen_slate/constants/app_constants.dart';
import 'package:lumen_slate/dto/rag/add_corpus_file_request.dart';

import '../../dto/rag/add_corpus_document_response.dart';
import '../../dto/rag/delete_corpus_document_response.dart';
import '../../dto/rag/list_corpus_content_response.dart';
import '../../dto/rag/rag_agent_request.dart';
import '../../dto/rag/rag_agent_response.dart';
import '../../dto/rest/json_helpers.dart';
import '../api_exception.dart';
import '../dio_helpers.dart';

class RagAgentRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<RagAgentResponse> callRagAgent({required RagAgentRequest payload}) async {
    try {
      final response = requireSuccess(
        await _client.post('/ai/rag-agent', data: payload.toJson()),
        fallback: 'Failed to get rag agent response.',
      );
      return RagAgentResponse.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error calling rag agent', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to get rag agent response.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<RagAgentResponse>> fetchRagChatHistory({
    required String teacherId,
    int limit = 20,
    int offset = 0,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [];
  }

  Future<AddCorpusDocumentResponse> addCorpusDocument(AddCorpusFileRequest payload) async {
    try {
      final response = requireSuccess(
        await _client.post('/ai/rag-agent/add-corpus-document', data: await payload.toFormData()),
        fallback: 'Failed to add corpus document.',
      );
      return AddCorpusDocumentResponse.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error adding corpus document', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to add corpus document.', statusCode: error.response?.statusCode);
    }
  }

  Future<DeleteCorpusDocumentResponse> deleteCorpusDocument(String id) async {
    try {
      final response = requireSuccess(
        await _client.delete('/ai/documents/$id'),
        fallback: 'Failed to delete corpus document.',
      );
      return DeleteCorpusDocumentResponse.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting corpus document', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete corpus document.', statusCode: error.response?.statusCode);
    }
  }

  Future<ListCorpusContentResponse> listCorpusContent({required String corpusName}) async {
    try {
      final response = requireSuccess(
        await _client.get('/ai/rag-agent/$corpusName/documents'),
        fallback: 'Failed to list corpus content.',
      );
      return ListCorpusContentResponse.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error listing corpus content', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to list corpus content.', statusCode: error.response?.statusCode);
    }
  }

  Future<String?> getFileUrl({required String id}) async {
    try {
      final response = requireSuccess(
        await _client.get('/ai/documents/view/$id'),
        fallback: 'Failed to get file URL.',
      );
      final data = response.data;
      if (data is Map) {
        return asJsonMap(data)['url']?.toString();
      }
      return data?.toString();
    } on DioException catch (error, stackTrace) {
      _logger.e('Error getting file URL', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to get file URL.', statusCode: error.response?.statusCode);
    }
  }
}
