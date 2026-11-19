import 'package:lumen_slate/dto/agents/assessor_agent_response.dart';
import 'package:lumen_slate/dto/agents/report_card_response.dart';

import 'assignment_generator_response.dart';
import 'assignment_generator_tailored_response.dart';

class AIRawResponse {
  final String message;
  final String teacherId;
  final String agentName;
  final dynamic data;
  final String sessionId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double responseTime;
  final String role;
  final String feedback;

  AIRawResponse({
    required this.message,
    required this.teacherId,
    required this.agentName,
    required this.data,
    required this.sessionId,
    required this.createdAt,
    required this.updatedAt,
    required this.responseTime,
    required this.role,
    required this.feedback,
  });

  factory AIRawResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] == null) {
      throw ArgumentError('Data field cannot be null');
    }
    final String agentName = json['agentName'] as String;
    final Map<String, dynamic> dataMap = json['data'] as Map<String, dynamic>;
    final dynamic data;

    if (agentName == 'assignment_generator_general') {
      data = AssignmentGeneratorResponse.fromJson(dataMap);
    } else if (agentName == 'assignment_generator_tailored') {
      data = AssignmentGeneratorTailoredResponse.fromJson(dataMap);
    } else if (agentName == 'assessor_agent') {
      data = AssessorAgentResponse.fromJson(dataMap);
    } else if (agentName == 'report_card_generator') {
      data = ReportCardResponse.fromJson(dataMap);
    } else if (agentName == 'general_chat_agent') {
      data = {};
    } else {
      throw ArgumentError('Unknown agent name: $agentName');
    }

    return AIRawResponse(
      message: json['message'] as String,
      teacherId: json['teacherId'] as String,
      agentName: json['agentName'] as String,
      data: data,
      sessionId: json['sessionId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      responseTime: double.tryParse(json['responseTime'].toString()) ?? 0.0,
      role: json['role'] as String,
      feedback: json['feedback'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'teacherId': teacherId,
      'agentName': agentName,
      'data': data.toJson(),
      'sessionId': sessionId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'responseTime': responseTime,
      'role': role,
      'feedback': feedback,
    };
  }
}
