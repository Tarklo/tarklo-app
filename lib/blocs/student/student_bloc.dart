import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../models/students.dart';
import '../../repositories/student_repository.dart';

part 'student_event.dart';
part 'student_state.dart';

class StudentBloc extends Bloc<StudentEvent, StudentState> {
  final StudentRepository repository;

  StudentBloc({required this.repository}) : super(StudentInitial()) {
    on<FetchNextStudentPage>((event, emit) async {
      final currentState = state;
      PagingState<int, Student> pagingState = currentState is StudentOriginalSuccess
          ? currentState.pagingState
          : PagingState<int, Student>();

      emit(StudentOriginalSuccess(pagingState.copyWith(isLoading: true)));

      try {
        final int nextOffset = (pagingState.keys?.last ?? 0) + (pagingState.pages?.lastOrNull?.length ?? 0);
        final students = await repository.getStudents(
          limit: event.pageSize,
          offset: nextOffset,
          classIds: event.classIds,
          email: event.email,
          rollNo: event.rollNo,
          searchQuery: event.searchQuery,
        );
        final isLastPage = students.length < event.pageSize;

        emit(
          StudentOriginalSuccess(
            pagingState.copyWith(
              pages: [...?pagingState.pages, students],
              keys: [...?pagingState.keys, nextOffset],
              hasNextPage: !isLastPage,
              isLoading: false,
            ),
          ),
        );
      } catch (error) {
        emit(StudentFailure(error));
      }
    });

    on<InitializeStudentPaging>((event, emit) {
      emit(StudentOriginalSuccess(PagingState<int, Student>(isLoading: true)));
    });

    on<FetchStudentById>((event, emit) async {
      emit(StudentSingleLoading());
      try {
        final student = await repository.getStudent(id: event.id);
        emit(StudentSingleOriginalSuccess(student));
      } catch (error) {
        emit(StudentSingleFailure(error));
      }
    });

    on<SearchStudents>((event, emit) async {
      emit(StudentOriginalSuccess(PagingState<int, Student>(isLoading: true)));

      try {
        final students = await repository.getStudents(
          limit: 10,
          offset: 0,
          classIds: event.classIds,
          email: event.email,
          rollNo: event.rollNo,
          searchQuery: event.searchQuery,
        );
        final isLastPage = students.length < 10;

        emit(
          StudentOriginalSuccess(
            PagingState<int, Student>(pages: [students], keys: [0], hasNextPage: !isLastPage, isLoading: false),
          ),
        );
      } catch (error) {
        emit(StudentFailure(error));
      }
    });
  }
}
