import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../models/assignments.dart';
import '../../models/extended/assignment_extended.dart';
import '../../repositories/assignment_repository.dart';

part 'assignment_event.dart';
part 'assignment_state.dart';

class AssignmentBloc extends Bloc<AssignmentEvent, AssignmentState> {
  final AssignmentRepository repository;

  AssignmentBloc({required this.repository}) : super(AssignmentInitial()) {
    on<FetchNextAssignmentPage>((event, emit) async {
      final currentState = state;
      if (event.extended) {
        PagingState<int, AssignmentExtended> pagingState = currentState is AssignmentExtendedSuccess
            ? currentState.pagingState
            : PagingState<int, AssignmentExtended>();

        emit(AssignmentExtendedSuccess(pagingState.copyWith(isLoading: true)));

        try {
          final int nextOffset = (pagingState.keys?.last ?? 0) + (pagingState.pages?.lastOrNull?.length ?? 0);
          final assignments = await repository.getExtendedAssignments(
            teacherId: event.teacherId,
            limit: event.pageSize,
            offset: nextOffset,
            searchQuery: event.searchQuery,
          );
          final isLastPage = assignments.length < event.pageSize;

          emit(
            AssignmentExtendedSuccess(
              pagingState.copyWith(
                pages: [...?pagingState.pages, assignments],
                keys: [...?pagingState.keys, nextOffset],
                hasNextPage: !isLastPage,
                isLoading: false,
              ),
            ),
          );
        } catch (error) {
          emit(AssignmentFailure(error));
        }
      } else {
        PagingState<int, Assignment> pagingState = currentState is AssignmentOriginalSuccess
            ? currentState.pagingState
            : PagingState<int, Assignment>();

        emit(AssignmentOriginalSuccess(pagingState.copyWith(isLoading: true)));

        try {
          final int nextOffset = (pagingState.keys?.last ?? 0) + (pagingState.pages?.lastOrNull?.length ?? 0);
          final assignments = await repository.getAssignments(
            teacherId: event.teacherId,
            limit: event.pageSize,
            offset: nextOffset,
            searchQuery: event.searchQuery,
          );
          final isLastPage = assignments.length < event.pageSize;

          emit(
            AssignmentOriginalSuccess(
              pagingState.copyWith(
                pages: [...?pagingState.pages, assignments],
                keys: [...?pagingState.keys, nextOffset],
                hasNextPage: !isLastPage,
                isLoading: false,
              ),
            ),
          );
        } catch (error) {
          emit(AssignmentFailure(error));
        }
      }
    });
    on<InitializeAssignmentPaging>((event, emit) async {
      if (event.extended) {
        emit(AssignmentExtendedSuccess(PagingState<int, AssignmentExtended>(isLoading: true)));

        try {
          final assignments = await repository.getExtendedAssignments(
            teacherId: event.teacherId,
            limit: 3,
            offset: 0,
          );
          final isLastPage = assignments.length < 3;

          emit(
            AssignmentExtendedSuccess(
              PagingState<int, AssignmentExtended>(
                pages: [assignments],
                keys: [0],
                hasNextPage: !isLastPage,
                isLoading: false,
              ),
            ),
          );
        } catch (error) {
          emit(AssignmentFailure(error));
        }
      } else {
        emit(AssignmentOriginalSuccess(PagingState<int, Assignment>(isLoading: true)));

        try {
          final assignments = await repository.getAssignments(
            teacherId: event.teacherId,
            limit: 3,
            offset: 0,
          );
          final isLastPage = assignments.length < 3;

          emit(
            AssignmentOriginalSuccess(
              PagingState<int, Assignment>(
                pages: [assignments],
                keys: [0],
                hasNextPage: !isLastPage,
                isLoading: false,
              ),
            ),
          );
        } catch (error) {
          emit(AssignmentFailure(error));
        }
      }
    });
    on<SearchAssignments>((event, emit) async {
      if (event.extended) {
        emit(AssignmentExtendedSuccess(PagingState<int, AssignmentExtended>(isLoading: true)));

        try {
          final assignments = await repository.getExtendedAssignments(
            teacherId: event.teacherId,
            limit: 3,
            offset: 0,
            searchQuery: event.searchQuery,
          );
          final isLastPage = assignments.length < 3;

          emit(
            AssignmentExtendedSuccess(
              PagingState<int, AssignmentExtended>(
                pages: [assignments],
                keys: [0],
                hasNextPage: !isLastPage,
                isLoading: false,
              ),
            ),
          );
        } catch (error) {
          emit(AssignmentFailure(error));
        }
      } else {
        emit(AssignmentOriginalSuccess(PagingState<int, Assignment>(isLoading: true)));

        try {
          final assignments = await repository.getAssignments(
            teacherId: event.teacherId,
            limit: 3,
            offset: 0,
            searchQuery: event.searchQuery,
          );
          final isLastPage = assignments.length < 3;

          emit(
            AssignmentOriginalSuccess(
              PagingState<int, Assignment>(
                pages: [assignments],
                keys: [0],
                hasNextPage: !isLastPage,
                isLoading: false,
              ),
            ),
          );
        } catch (error) {
          emit(AssignmentFailure(error));
        }
      }
    });
    on<FetchAssignmentById>((event, emit) async {
      emit(AssignmentSingleLoading());
      try {
        if (event.extended) {
          final assignment = await repository.getExtendedAssignment(id: event.id);
          emit(AssignmentSingleExtendedSuccess(assignment));
        } else {
          final assignment = await repository.getAssignment(id: event.id);
          emit(AssignmentSingleOriginalSuccess(assignment));
        }
      } catch (error) {
        emit(AssignmentSingleFailure(error));
      }
    });
  }
}
