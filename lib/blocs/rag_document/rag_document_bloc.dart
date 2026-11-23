import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/dto/rag/add_corpus_file_request.dart';
import '../../repositories/ai/rag_agent_repository.dart';
import '../../dto/rag/add_corpus_document_response.dart';
import '../../dto/rag/delete_corpus_document_response.dart';
import '../../dto/rag/list_corpus_content_response.dart';

part 'rag_document_event.dart';
part 'rag_document_state.dart';

class RagDocumentBloc extends Bloc<RagDocumentEvent, RagDocumentState> {
  final RagAgentRepository ragAgentRepository;

  RagDocumentBloc({required this.ragAgentRepository}) : super(RagDocumentInitial()) {
    on<AddCorpusDocument>((event, emit) async {
      emit(RagDocumentAdding());
      try {
        final _ = await ragAgentRepository.addCorpusDocument(
          AddCorpusFileRequest(corpusName: event.corpusName, file: event.file),
        );
        add(ListCorpusContent(corpusName: event.corpusName));
      } catch (e) {
        emit(RagDocumentFailure('Error adding document'));
      }
    });

    on<DeleteCorpusDocument>((event, emit) async {
      emit(RagDocumentDeleting());
      try {
        final _ = await ragAgentRepository.deleteCorpusDocument(event.id);

        add(ListCorpusContent(corpusName: event.corpusName));
      } catch (e) {
        emit(RagDocumentFailure('Error deleting document'));
      }
    });

    on<ListCorpusContent>((event, emit) async {
      if (!event.async) {
        emit(RagDocumentsLoading());
      }
      try {
        final result = await ragAgentRepository.listCorpusContent(corpusName: event.corpusName);
        emit(RagListCorpusContentSuccess(result));
      } catch (e) {
        emit(RagDocumentFailure('Error listing corpus content'));
      }
    });
  }
}
