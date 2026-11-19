import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lumen_slate/common/components/base_message/message_barrel.dart';
import 'package:lumen_slate/dto/agents/agent_response.dart';
import '../../repositories/ai/agent_repository.dart';
import '../../dto/agents/agent_call_request.dart';
import '../../dto/agents/assessor_agent_response.dart';
import '../../dto/agents/assignment_generator_response.dart';
import '../../dto/agents/report_card_response.dart';

part 'chat_agent_event.dart';
part 'chat_agent_state.dart';

class ChatAgentBloc extends Bloc<ChatAgentEvent, ChatAgentState> {
  final AgentRepository repository;

  (TextResponseMessage, AgentResponseMessage?) extractResponseMessage(
    AIRawResponse response,
  ) {
    final textMessage = TextResponseMessage(response: response);

    AgentResponseMessage? specializedMessage;

    if (response.agentName == 'assignment_generator_general') {
      specializedMessage = AssignmentGeneratorGeneralResponseMessage(
        response: response.data as AssignmentGeneratorResponse,
      );
    } else if (response.agentName == 'assessor_agent') {
      specializedMessage = AssessmentGeneratorResponseMessage(
        response: response.data as AssessorAgentResponse,
      );
    } else if (response.agentName == 'report_card_generator') {
      specializedMessage = ReportCardGeneratorResponseMessage(
        response: response.data as ReportCardResponse,
      );
    }

    return (textMessage, specializedMessage);
  }

  ChatAgentBloc({required this.repository}) : super(ChatAgentInitial()) {
    on<CallAgent>((event, emit) async {
      PagingState<int, BaseMessage> pagingState;
      if (state is ChatAgentStateUpdated) {
        pagingState = (state as ChatAgentStateUpdated).state;
      } else {
        pagingState = PagingState<int, BaseMessage>();
      }

      final userMessage = TextRequestMessage(
        content: event.messageString,
        senderName: 'User',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        teacherId: event.teacherId,
        sessionId: '',
      );

      final List<List<BaseMessage>> updatedPages = List.from(pagingState.pages ?? []);
      if (updatedPages.isNotEmpty) {
        updatedPages[updatedPages.length - 1] = [userMessage, ...updatedPages.last];
      } else {
        updatedPages.add([userMessage]);
      }

      emit(
        ChatAgentStateUpdated(
          pagingState.copyWith(pages: updatedPages, isLoading: true, error: null),
        ),
      );

      try {
        final rawResponse = await repository.callAgent(
          payload: AgentCallRequest(
            teacherId: event.teacherId,
            message: event.messageString + (event.attachments ?? ''),
            file: event.file,
            role: 'user',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );
        final (TextResponseMessage, AgentResponseMessage?) messages = extractResponseMessage(rawResponse);

        final List<List<BaseMessage>> replyPages = List.from(updatedPages);
        if (replyPages.isNotEmpty) {
          replyPages[replyPages.length - 1] = [
            messages.$1,
            if (messages.$2 != null) messages.$2!,
            ...replyPages.last,
          ];
        } else {
          replyPages.add([
            messages.$1,
            if (messages.$2 != null) messages.$2!,
          ]);
        }

        emit(ChatAgentStateUpdated(pagingState.copyWith(pages: replyPages, isLoading: false)));
      } catch (error) {
        emit(ChatAgentFailure(error.toString()));
      }
    });

    on<FetchAgentChatHistory>((event, emit) async {
      PagingState<int, BaseMessage> pagingState;
      if (state is ChatAgentStateUpdated) {
        pagingState = (state as ChatAgentStateUpdated).state;
      } else {
        pagingState = PagingState<int, BaseMessage>();
      }

      if (pagingState.isLoading || !pagingState.hasNextPage) return;

      emit(ChatAgentStateUpdated(pagingState.copyWith(isLoading: true, error: null)));

      try {
        final int nextOffset = (pagingState.keys?.last ?? 0) + (pagingState.pages?.lastOrNull?.length ?? 0);
        final history = await repository.fetchChatHistory(
          teacherId: event.teacherId,
          limit: event.pageSize,
          offset: nextOffset,
        );
        final messages = history
            .map((rawResponse) {
              final (textMessage, specializedMessage) = extractResponseMessage(rawResponse);
              return [textMessage, ?specializedMessage];
            })
            .expand((pair) => pair)
            .toList();
        final isLastPage = messages.length < event.pageSize;

        emit(
          ChatAgentStateUpdated(
            pagingState.copyWith(
              pages: [...?pagingState.pages, messages],
              keys: [...pagingState.keys ?? [], nextOffset],
              hasNextPage: !isLastPage,
              isLoading: false,
            ),
          ),
        );
      } catch (error) {
        emit(ChatAgentFailure(error.toString()));
      }
    });
  }
}
