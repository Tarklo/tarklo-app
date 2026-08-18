part of 'rag_document_bloc.dart';

@immutable
sealed class RagDocumentState {}

final class RagDocumentInitial extends RagDocumentState {}

class RagDocumentsLoading extends RagDocumentState {}

class RagDocumentAdding extends RagDocumentState {}

class RagDocumentDeleting extends RagDocumentState {}

class RagDocumentFailure extends RagDocumentState {
  final String message;

  RagDocumentFailure(this.message);
}

class RagAddCorpusDocumentSuccess extends RagDocumentState {
  final AddCorpusDocumentResponse? response;

  RagAddCorpusDocumentSuccess(this.response);
}

class RagDeleteCorpusDocumentSuccess extends RagDocumentState {
  final DeleteCorpusDocumentResponse? response;

  RagDeleteCorpusDocumentSuccess(this.response);
}

class RagListCorpusContentSuccess extends RagDocumentState {
  final ListCorpusContentResponse? response;

  RagListCorpusContentSuccess(this.response);
}
