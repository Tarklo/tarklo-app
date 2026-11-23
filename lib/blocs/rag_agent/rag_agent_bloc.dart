import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tarklo/dto/rag/rag_agent_response.dart';
import '../../repositories/ai/rag_agent_repository.dart';
import '../../dto/rag/rag_agent_request.dart';

part 'rag_agent_event.dart';
part 'rag_agent_state.dart';

class RagAgentBloc extends Bloc<RagAgentEvent, RagAgentState> {
  final RagAgentRepository repository;

  RagAgentBloc({required this.repository}) : super(RagAgentInitial()) {
    on<CallRagAgent>((event, emit) async {
      PagingState<int, RagAgentResponse> pagingState;
      if (state is RagAgentStateUpdate) {
        pagingState = (state as RagAgentStateUpdate).state;
      } else {
        pagingState = PagingState<int, RagAgentResponse>();
      }

      final userMessage = RagAgentResponse(
        message: event.messageString,
        data: null,
        agentName: 'user',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        teacherId: event.teacherId,
        sessionId: '',
        responseTime: 0,
        role: 'user',
        feedback: 'neutral',
      );

      final List<List<RagAgentResponse>> updatedPages = List.from(pagingState.pages ?? []);
      if (updatedPages.isNotEmpty) {
        updatedPages[updatedPages.length - 1] = [userMessage, ...updatedPages.last];
      } else {
        updatedPages.add([userMessage]);
      }

      emit(
        RagAgentStateUpdate(
          pagingState.copyWith(pages: updatedPages, isLoading: true, error: null),
        ),
      );

      try {
        final agentMessage = await repository.callRagAgent(
          payload: RagAgentRequest(
            message: event.messageString,
            teacherId: 'my_test_corpus',
            role: 'user',
            file: event.file,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );

        final List<List<RagAgentResponse>> replyPages = List.from(updatedPages);
        if (replyPages.isNotEmpty) {
          replyPages[replyPages.length - 1] = [agentMessage, ...replyPages.last];
        } else {
          replyPages.add([agentMessage]);
        }

        emit(RagAgentStateUpdate(pagingState.copyWith(pages: replyPages, isLoading: false)));
      } catch (error) {
        emit(RagAgentFailure(error.toString()));
      }
    });

    on<FetchRagAgentChatHistory>((event, emit) async {
      PagingState<int, RagAgentResponse> pagingState;
      if (state is RagAgentStateUpdate) {
        pagingState = (state as RagAgentStateUpdate).state;
      } else {
        pagingState = PagingState<int, RagAgentResponse>();
      }

      if (pagingState.isLoading || !pagingState.hasNextPage) return;

      emit(RagAgentStateUpdate(pagingState.copyWith(isLoading: true, error: null)));

      try {
        final int nextOffset = (pagingState.keys?.last ?? 0) + (pagingState.pages?.lastOrNull?.length ?? 0);
        final messages = await repository.fetchRagChatHistory(
          teacherId: event.teacherId,
          limit: event.pageSize,
          offset: nextOffset,
        );
        final isLastPage = messages.length < event.pageSize;

        emit(
          RagAgentStateUpdate(
            pagingState.copyWith(
              pages: [...?pagingState.pages, messages],
              keys: [...pagingState.keys ?? [], nextOffset],
              hasNextPage: !isLastPage,
              isLoading: false,
            ),
          ),
        );
      } catch (error) {
        emit(RagAgentFailure(error.toString()));
      }
    });
  }
}
