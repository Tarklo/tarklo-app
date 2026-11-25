import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';
import '../../../../models/questions/mcq.dart';
import '../../../../models/questions/variation_spec.dart';
import '../../repositories/ai/variation_generator.dart';

part 'mcq_variation_event.dart';
part 'mcq_variation_state.dart';

class MCQVariationBloc extends Bloc<MCQVariationEvent, MCQVariationState> {
  final VariationRepository mcqVariationRepository;

  MCQVariationBloc(this.mcqVariationRepository) : super(MCQVariationInitial()) {
    on<GenerateMCQVariations>(_onGenerateMCQVariations);
    on<MCQVariationReset>(_onMCQVariationReset);
  }

  Future<void> _onGenerateMCQVariations(
    GenerateMCQVariations event,
    Emitter<MCQVariationState> emit,
  ) async {
    emit(MCQVariationLoading());
    try {
      final variations = await mcqVariationRepository.generateMCQVariations(event.mcq, spec: event.spec);
      emit(MCQVariationSuccess(variations));
    } catch (e) {
      Logger().e('Error generating MCQ variations: $e');
      emit(MCQVariationFailure(e.toString()));
    }
  }

  Future<void> _onMCQVariationReset(
    MCQVariationReset event,
    Emitter<MCQVariationState> emit,
  ) async {
    emit(MCQVariationInitial());
  }
}
