import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../models/classroom.dart';
import '../../models/extended/classroom_extended.dart';
import '../../repositories/classroom_repository.dart';

part 'classroom_event.dart';
part 'classroom_state.dart';

class ClassroomBloc extends Bloc<ClassroomEvent, ClassroomState> {
  final ClassroomRepository repository;

  ClassroomBloc({required this.repository}) : super(ClassroomInitial()) {
    on<CreateClassroom>((event, emit) async {
      emit(ClassroomSingleLoading());
      try {
        final teacherId = event.teacherId;
        if (event.classroom.name.isEmpty || teacherId.isEmpty) {
          emit(ClassroomFailure(Exception('Name, teacherId, and credits are required')));
          return;
        }
        final classroomWithTeacher = Classroom(
          id: event.classroom.id,
          name: event.classroom.name,
          teacherIds: [teacherId],
          assignmentIds: event.classroom.assignmentIds,
          credits: event.classroom.credits,
          tags: event.classroom.tags,
          classroomSubject: event.classroom.classroomSubject,
        );
        final classroom = await repository.createClassroom(classroomWithTeacher);
        emit(ClassroomSingleOriginalSuccess(classroom));
        add(InitializeClassroomPaging(extended: false));
        add(FetchNextClassroomPage(pageSize: 10, extended: false, teacherId: teacherId));
      } catch (error) {
        emit(ClassroomFailure(error));
      }
    });

    on<FetchNextClassroomPage>((event, emit) async {
      final currentState = state;

      if (event.extended) {
        PagingState<int, ClassroomExtended> pagingState = currentState is ClassroomExtendedSuccess
            ? currentState.pagingState
            : PagingState<int, ClassroomExtended>();

        emit(ClassroomExtendedSuccess(pagingState.copyWith(isLoading: true)));

        try {
          final int nextOffset = (pagingState.keys?.last ?? 0) + (pagingState.pages?.lastOrNull?.length ?? 0);
          final classrooms = await repository.getExtendedClassrooms(
            limit: event.pageSize,
            offset: nextOffset,
            teacherIds: [],
          );
          final isLastPage = classrooms.length < event.pageSize;

          emit(
            ClassroomExtendedSuccess(
              pagingState.copyWith(
                pages: [...?pagingState.pages, classrooms],
                keys: [...?pagingState.keys, nextOffset],
                hasNextPage: !isLastPage,
                isLoading: false,
              ),
            ),
          );
        } catch (error) {
          emit(ClassroomFailure(error));
        }
      } else {
        PagingState<int, Classroom> pagingState = currentState is ClassroomOriginalSuccess
            ? currentState.pagingState
            : PagingState<int, Classroom>();

        emit(ClassroomOriginalSuccess(pagingState.copyWith(isLoading: true)));

        try {
          final int nextOffset = (pagingState.keys?.last ?? 0) + (pagingState.pages?.lastOrNull?.length ?? 0);
          final classrooms = await repository.getClassrooms(
            limit: event.pageSize,
            offset: nextOffset,
            teacherIds: [],
          );
          final isLastPage = classrooms.length < event.pageSize;

          emit(
            ClassroomOriginalSuccess(
              pagingState.copyWith(
                pages: [...?pagingState.pages, classrooms],
                keys: [...?pagingState.keys, nextOffset],
                hasNextPage: !isLastPage,
                isLoading: false,
              ),
            ),
          );
        } catch (error) {
          emit(ClassroomFailure(error));
        }
      }
    });

    on<InitializeClassroomPaging>((event, emit) {
      if (event.extended) {
        emit(ClassroomExtendedSuccess(PagingState<int, ClassroomExtended>(isLoading: true)));
      } else {
        emit(ClassroomOriginalSuccess(PagingState<int, Classroom>(isLoading: true)));
      }
    });

    on<FetchClassroomById>((event, emit) async {
      emit(ClassroomSingleLoading());
      try {
        if (event.extended) {
          final classroom = await repository.getExtendedClassroom(id: event.id);
          emit(ClassroomSingleExtendedSuccess(classroom));
        } else {
          final classroom = await repository.getClassroom(id: event.id);
          emit(ClassroomSingleOriginalSuccess(classroom));
        }
      } catch (error) {
        emit(ClassroomSingleFailure(error));
      }
    });

    on<UpdateClassroom>((event, emit) async {
      emit(ClassroomSingleLoading());
      try {
        final teacherId = event.teacherId;
        if (event.classroom.name.isEmpty || teacherId.isEmpty) {
          emit(ClassroomFailure(Exception('Name, teacherId, and credits are required')));
          return;
        }
        final classroomWithTeacher = Classroom(
          id: event.classroom.id,
          name: event.classroom.name,
          teacherIds: [teacherId],
          assignmentIds: event.classroom.assignmentIds,
          credits: event.classroom.credits,
          tags: event.classroom.tags,
          classroomSubject: event.classroom.classroomSubject,
        );
        final classroom = await repository.updateClassroom(event.id, classroomWithTeacher);
        emit(ClassroomSingleOriginalSuccess(classroom));
        add(InitializeClassroomPaging(extended: false));
        add(FetchNextClassroomPage(pageSize: 10, extended: false, teacherId: teacherId));
      } catch (error) {
        emit(ClassroomFailure(error));
      }
    });

    on<DeleteClassroom>((event, emit) async {
      emit(ClassroomSingleLoading());
      try {
        await repository.deleteClassroom(event.id);
        add(InitializeClassroomPaging(extended: false));
      } catch (error) {
        emit(ClassroomFailure(error));
      }
    });
  }
}
