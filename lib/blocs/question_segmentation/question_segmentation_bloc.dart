import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';
import '../../repositories/ai/question_segmentation_repository.dart';

part 'question_segmentation_event.dart';
part 'question_segmentation_state.dart';

class QuestionSegmentationBloc extends Bloc<QuestionSegmentationEvent, QuestionSegmentationState> {
  final QuestionSegmentationRepository questionSegmentationRepository;

  QuestionSegmentationBloc(this.questionSegmentationRepository) : super(QuestionSegmentationInitial()) {
    on<SegmentQuestion>(_onSegmentQuestion);
    on<QuestionSegmentationReset>(_onQuestionSegmentationReset);
    on<OverrideQuestionWithParts>(_onOverrideQuestionWithParts);
    on<AddQuestionWithParts>(_onAddQuestionWithParts);
  }

  Future<void> _onSegmentQuestion(
    SegmentQuestion event,
    Emitter<QuestionSegmentationState> emit,
  ) async {
    emit(QuestionSegmentationLoading());
    try {
      final segmentedQuestions = await questionSegmentationRepository.segmentQuestion(event.question);
      emit(QuestionSegmentationSuccess(segmentedQuestions));
    } catch (e) {
      Logger().e('Error segmenting question: $e');
      emit(QuestionSegmentationFailure(e.toString()));
    }
  }

  Future<void> _onQuestionSegmentationReset(
    QuestionSegmentationReset event,
    Emitter<QuestionSegmentationState> emit,
  ) async {
    emit(QuestionSegmentationInitial());
  }

  Future<void> _onOverrideQuestionWithParts(
    OverrideQuestionWithParts event,
    Emitter<QuestionSegmentationState> emit,
  ) async {
    emit(QuestionOverrideLoading());
    try {
      await questionSegmentationRepository.overrideQuestion(
        event.questionId,
        event.questionType,
        event.segmentedQuestions,
      );
      emit(QuestionOverrideSuccess('Question successfully overridden with multiple parts.'));
    } catch (e) {
      Logger().e('Error overriding question: $e');
      emit(QuestionOverrideFailure(e.toString()));
    }
  }

  Future<void> _onAddQuestionWithParts(
    AddQuestionWithParts event,
    Emitter<QuestionSegmentationState> emit,
  ) async {
    emit(AddQuestionLoading());
    try {
      await questionSegmentationRepository.addQuestionWithParts(
        event.questionType,
        event.bankId,
        event.segmentedQuestions,
        event.questionData,
      );
      emit(AddQuestionSuccess('New question with multiple parts successfully added.'));
    } catch (e) {
      Logger().e('Error adding question: $e');
      emit(AddQuestionFailure(e.toString()));
    }
  }
}
