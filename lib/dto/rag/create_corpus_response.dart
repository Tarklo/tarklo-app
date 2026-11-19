class CreateCorpusResponse {
  final bool corpusCreated;
  final String corpusName;
  final String displayName;
  final String message;
  final String status;

  CreateCorpusResponse({
    required this.corpusCreated,
    required this.corpusName,
    required this.displayName,
    required this.message,
    required this.status,
  });

  factory CreateCorpusResponse.fromJson(Map<String, dynamic> json) {
    return CreateCorpusResponse(
      corpusCreated: json['corpusCreated'],
      corpusName: json['corpusName'],
      displayName: json['displayName'],
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'corpusCreated': corpusCreated,
      'corpusName': corpusName,
      'displayName': displayName,
      'message': message,
      'status': status,
    };
  }
}