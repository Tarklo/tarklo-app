import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/papers.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Question papers (teacher-only).
class PapersApi {
  PapersApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Most recently updated first.
  Future<List<PaperSummary>> listPapers({PaperStatus? status}) => getJson(_dio, '/papers', query: {'status': status?.wire}, parse: (data) => readList(data, PaperSummary.fromJson));

  Future<PaperDetail> createPaper(NewPaperInput input) => postJson(_dio, '/papers', body: input.toJson(), parse: _detail);

  /// Items whose question no longer exists are dropped by the server.
  Future<PaperDetail> getPaper(int paperId) => getJson(_dio, '/papers/$paperId', parse: _detail);

  Future<PaperDetail> updatePaper(int paperId, PaperPatch patch) => putJson(_dio, '/papers/$paperId', body: patch.toJson(), parse: _detail);

  /// Replaces every section. A question may appear once per paper; editing a ready paper moves it back to draft.
  Future<PaperDetail> updateSections(int paperId, List<SectionInput> sections) => putJson(
    _dio,
    '/papers/$paperId/sections',
    body: {
      'sections': [for (final s in sections) s.toJson()],
    },
    parse: _detail,
  );

  Future<void> deletePaper(int paperId) => deleteJson(_dio, '/papers/$paperId');

  static PaperDetail _detail(dynamic data) => PaperDetail.fromJson(asJson(data));
}
