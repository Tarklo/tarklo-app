import 'package:uuid/uuid.dart';

import '../../models/questions/mcq.dart';
import '../../models/questions/msq.dart';
import '../../models/questions/nat.dart';
import '../../models/questions/subjective.dart';
import '../rest/json_helpers.dart';
import '../rest/mcq_dto.dart';
import '../rest/msq_dto.dart';
import '../rest/nat_dto.dart';
import '../rest/subjective_dto.dart';

class GeneratedQuestionsResponse {
  final String corpusUsed;
  final List<MCQ> mcqs;
  final List<MSQ> msqs;
  final List<NAT> nats;
  final List<Subjective> subjectives;
  final int totalQuestionsGenerated;

  GeneratedQuestionsResponse({
    required this.corpusUsed,
    required this.mcqs,
    required this.msqs,
    required this.nats,
    required this.subjectives,
    required this.totalQuestionsGenerated,
  });

  factory GeneratedQuestionsResponse.fromJson(Map<String, dynamic> json) {
    const bankId = 'd624d970-2bbf-41cc-9ddc-f95358f74cbf';
    return GeneratedQuestionsResponse(
      corpusUsed: json['corpusUsed'] ?? '',
      mcqs: mapJsonList(json['mcqs'], (e) {
        return McqDto.fromJson({
          ...e,
          'id': const Uuid().v4(),
          'bankId': bankId,
          'variableIds': const <String>[],
        });
      }),
      msqs: mapJsonList(json['msqs'], (e) {
        return MsqDto.fromJson({
          ...e,
          'id': const Uuid().v4(),
          'bankId': bankId,
          'variableIds': const <String>[],
        });
      }),
      nats: mapJsonList(json['nats'], (e) {
        return NatDto.fromJson({
          ...e,
          'id': const Uuid().v4(),
          'bankId': bankId,
          'variableIds': const <String>[],
        });
      }),
      subjectives: mapJsonList(json['subjectives'], (e) {
        return SubjectiveDto.fromJson({
          ...e,
          'id': const Uuid().v4(),
          'bankId': bankId,
          'variableIds': const <String>[],
        });
      }),
      totalQuestionsGenerated: json['totalQuestionsGenerated'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'corpusUsed': corpusUsed,
      'mcqs': mcqs.map((e) => McqDto.toJson(e)).toList(),
      'msqs': msqs.map((e) => MsqDto.toJson(e)).toList(),
      'nats': nats.map(NatDto.toJson).toList(),
      'subjectives': subjectives.map(SubjectiveDto.toJson).toList(),
      'totalQuestionsGenerated': totalQuestionsGenerated,
    };
  }
}
