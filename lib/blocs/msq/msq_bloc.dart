import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../models/questions/msq.dart';
import '../../../../repositories/msq_repository.dart';

part 'msq_event.dart';
part 'msq_state.dart';

class MSQBloc extends Bloc<MSQEvent, MSQState> {
  final MSQRepository repository;

  MSQBloc(this.repository) : super(MSQInitial()) {
    on<FetchMSQs>((event, emit) async {
      emit(MSQLoading());
      try {
        final msqs = await repository.getMSQs(bankId: event.bankId);
        emit(MSQLoaded(msqs));
      } catch (e) {
        emit(MSQError(e.toString()));
      }
    });

    on<CreateMSQ>((event, emit) async {
      try {
        await repository.createMSQ(event.msq);
        add(FetchMSQs(event.msq.bankId));
      } catch (e) {
        emit(MSQError(e.toString()));
      }
    });

    on<UpdateMSQ>((event, emit) async {
      try {
        await repository.updateMSQ(event.id, event.msq);
        add(FetchMSQs(event.msq.bankId));
      } catch (e) {
        emit(MSQError(e.toString()));
      }
    });

    on<DeleteMSQ>((event, emit) async {
      try {
        await repository.deleteMSQ(event.id);
        add(FetchMSQs(event.id));
      } catch (e) {
        emit(MSQError(e.toString()));
      }
    });

    on<SaveBulkMSQs>((event, emit) async {
      emit(MSQLoading());
      try {
        final msqs = await repository.createBulkMSQs(event.msqs);
        emit(MSQLoaded(msqs));
      } catch (e) {
        emit(MSQError(e.toString()));
      }
    });
  }
}
