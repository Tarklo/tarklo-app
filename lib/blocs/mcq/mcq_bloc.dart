import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../models/questions/mcq.dart';
import '../../../../repositories/mcq_repository.dart';

part 'mcq_event.dart';
part 'mcq_state.dart';

class MCQBloc extends Bloc<MCQEvent, MCQState> {
  final MCQRepository repository;

  MCQBloc(this.repository) : super(MCQInitial()) {
    on<FetchMCQs>((event, emit) async {
      emit(MCQLoading());
      try {
        final mcqs = await repository.getMCQs(bankId: event.bankId);
        emit(MCQLoaded(mcqs));
      } catch (e) {
        emit(MCQError(e.toString()));
      }
    });

    on<CreateMCQ>((event, emit) async {
      try {
        await repository.createMCQ(event.mcq);
        add(FetchMCQs(event.mcq.bankId));
      } catch (e) {
        emit(MCQError(e.toString()));
      }
    });

    on<UpdateMCQ>((event, emit) async {
      try {
        await repository.updateMCQ(event.id, event.mcq);
        add(FetchMCQs(event.mcq.bankId));
      } catch (e) {
        emit(MCQError(e.toString()));
      }
    });

    on<DeleteMCQ>((event, emit) async {
      try {
        await repository.deleteMCQ(event.id);
        add(FetchMCQs(event.id));
      } catch (e) {
        emit(MCQError(e.toString()));
      }
    });

    on<SaveBulkMCQs>((event, emit) async {
      emit(MCQLoading());
      try {
        final mcqs = await repository.createBulkMCQs(event.mcqs);
        emit(MCQLoaded(mcqs));
      } catch (e) {
        emit(MCQError(e.toString()));
      }
    });
  }
}
