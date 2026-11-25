import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../models/questions/msq.dart';
import '../../../../models/questions/variation_spec.dart';
import '../../../../repositories/ai/variation_generator.dart';

part 'msq_variation_event.dart';
part 'msq_variation_state.dart';

class MSQVariationBloc extends Bloc<MSQVariationEvent, MSQVariationState> {
  final VariationRepository msqVariationRepository;

  MSQVariationBloc(this.msqVariationRepository) : super(MSQVariationInitial()) {
    on<GenerateMSQVariations>(_onGenerateMSQVariations);
    on<MSQVariationReset>(_onMSQVariationReset);
  }

  Future<void> _onGenerateMSQVariations(
    GenerateMSQVariations event,
    Emitter<MSQVariationState> emit,
  ) async {
    emit(MSQVariationLoading());
    try {
      final variations = await msqVariationRepository.generateMSQVariations(event.msq, spec: event.spec);
      emit(MSQVariationSuccess(variations));
    } catch (e) {
      Logger().e('Error generating MSQ variations: $e');
      emit(MSQVariationFailure(e.toString()));
    }
  }

  Future<void> _onMSQVariationReset(
    MSQVariationReset event,
    Emitter<MSQVariationState> emit,
  ) async {
    emit(MSQVariationInitial());
  }
}
