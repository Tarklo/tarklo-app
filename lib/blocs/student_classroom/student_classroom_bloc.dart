import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../models/classroom.dart';
import '../../repositories/student_classroom_repository.dart';

part 'student_classroom_event.dart';
part 'student_classroom_state.dart';

class StudentClassroomBloc extends Bloc<StudentClassroomEvent, PagingState<int, Classroom>> {
  final StudentClassroomRepository repository;

  StudentClassroomBloc({required this.repository}) : super(PagingState()) {
    on<InitializeStudentClassroomPaging>((event, emit) async {
      emit(PagingState(isLoading: true));
      try {
        final classrooms = await repository.getStudentClassrooms(
          studentId: event.studentId,
          limit: event.pageSize,
          offset: 0,
        );
        final isLastPage = classrooms.length < event.pageSize;
        emit(PagingState<int, Classroom>(pages: [classrooms], keys: [0], hasNextPage: !isLastPage, isLoading: false));
      } catch (error) {
        emit(PagingState(error: error, isLoading: false));
      }
    });

    on<SearchStudentClassrooms>((event, emit) async {
      emit(PagingState(isLoading: true));
      try {
        final classrooms = await repository.getStudentClassrooms(
          studentId: event.studentId,
          limit: event.pageSize,
          offset: 0,
        );
        final isLastPage = classrooms.length < event.pageSize;
        emit(PagingState<int, Classroom>(pages: [classrooms], keys: [0], hasNextPage: !isLastPage, isLoading: false));
      } catch (error) {
        emit(PagingState(error: error, isLoading: false));
      }
    });

    on<FetchNextStudentClassroomPage>((event, emit) async {
      final state = this.state;
      if (state.isLoading || !(state.hasNextPage)) return;

      emit(state.copyWith(isLoading: true, error: null));
      try {
        final int nextOffset = (state.keys?.last ?? 0) + (state.pages?.lastOrNull?.length ?? 0);
        final classrooms = await repository.getStudentClassrooms(
          studentId: event.studentId,
          limit: event.pageSize,
          offset: nextOffset,
        );
        final isLastPage = classrooms.length < event.pageSize;
        emit(
          state.copyWith(
            pages: [...?state.pages, classrooms],
            keys: [...state.keys ?? [], nextOffset],
            hasNextPage: !isLastPage,
            isLoading: false,
          ),
        );
      } catch (error) {
        emit(state.copyWith(error: error, isLoading: false));
      }
    });

    on<JoinStudentClassroom>((event, emit) async {
      try {
        await repository.joinClassroom(studentId: event.studentId, classroomCode: event.classroomCode);
        add(InitializeStudentClassroomPaging(studentId: event.studentId));
        add(SearchStudentClassrooms(studentId: event.studentId));
      } catch (_) {}
    });
  }
}
