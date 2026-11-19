class AddCorpusDocumentResponse {
  final String fileId;
  final String status;
  final String message;
  final String responseTime;

  AddCorpusDocumentResponse({
    required this.fileId,
    required this.status,
    required this.message,
    required this.responseTime,
  });

  factory AddCorpusDocumentResponse.fromJson(Map<String, dynamic> json) {
    return AddCorpusDocumentResponse(
      fileId: json['fileId'],
      status: json['status'],
      message: json['message'],
      responseTime: json['responseTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fileId': fileId,
      'status': status,
      'message': message,
      'responseTime': responseTime,
    };
  }
}
