class DeleteCorpusDocumentResponse {
  final String documentId;
  final String message;

  DeleteCorpusDocumentResponse({
    required this.documentId,
    required this.message,
  });

  factory DeleteCorpusDocumentResponse.fromJson(Map<String, dynamic> json) {
    return DeleteCorpusDocumentResponse(
      documentId: json['documentId'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'documentId': documentId, 'message': message};
  }
}
