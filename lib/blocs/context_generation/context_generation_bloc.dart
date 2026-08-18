import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';
import '../../../../repositories/ai/context_generator.dart';
import '../../../../repositories/mcq_repository.dart';
import '../../../../repositories/msq_repository.dart';
import '../../../../repositories/nat_repository.dart';
import '../../../../repositories/subjective_repository.dart';
import '../../../../models/questions/mcq.dart';
import '../../../../models/questions/msq.dart';
import '../../../../models/questions/nat.dart';
import '../../../../models/questions/subjective.dart';

part 'context_generation_event.dart';
part 'context_generation_state.dart';

class ContextGeneratorBloc extends Bloc<ContextGeneratorEvent, ContextGeneratorState> {
  final AIRepository aiRepository;
  final MCQRepository mcqRepository;
  final MSQRepository msqRepository;
  final NATRepository natRepository;
  final SubjectiveRepository subjectiveRepository;

  ContextGeneratorBloc(
    this.aiRepository,
    this.mcqRepository,
    this.msqRepository,
    this.natRepository,
    this.subjectiveRepository,
  ) : super(ContextGeneratorInitial()) {
    on<GenerateContext>(_onGenerateContext);
    on<ContextGeneratorReset>(_onContextGeneratorReset);
    on<OverwriteQuestionWithContext>(_onOverwriteQuestionWithContext);
    on<SaveAsNewQuestionWithContext>(_onSaveAsNewQuestionWithContext);
  }

  Future<void> _onGenerateContext(
    GenerateContext event,
    Emitter<ContextGeneratorState> emit,
  ) async {
    emit(ContextGeneratorLoading());
    try {
      final response = await aiRepository.generateContext(event.question, event.keywords);
      emit(ContextGeneratorSuccess(response));
    } catch (e) {
      emit(ContextGeneratorFailure(e.toString()));
    }
  }

  Future<void> _onContextGeneratorReset(
    ContextGeneratorReset event,
    Emitter<ContextGeneratorState> emit,
  ) async {
    emit(ContextGeneratorInitial());
  }

  Future<void> _onOverwriteQuestionWithContext(
    OverwriteQuestionWithContext event,
    Emitter<ContextGeneratorState> emit,
  ) async {
    emit(ContextOverwriteLoading());
    try {
      await aiRepository.overwriteQuestionWithContext(
        event.questionId,
        event.questionType,
        event.contextualizedQuestion,
      );
      emit(ContextOverwriteSuccess('Question successfully overridden with context.'));
    } catch (e) {
      Logger().e('Error overriding question with context: $e');
      emit(ContextOverwriteFailure(e.toString()));
    }
  }

  Future<void> _onSaveAsNewQuestionWithContext(
    SaveAsNewQuestionWithContext event,
    Emitter<ContextGeneratorState> emit,
  ) async {
    emit(ContextSaveAsNewLoading());
    try {
      switch (event.questionType.toLowerCase()) {
        case 'mcq':
          await mcqRepository.createMCQ(
            MCQ(
              id: '',
              subject: 'mathematics',
              difficulty: 'easy',
              bankId: event.bankId,
              question: event.contextualizedQuestion,
              variableIds: List<String>.from(event.questionData['variableIds'] ?? []),
              points: event.questionData['points'] ?? 5,
              options: List<String>.from(event.questionData['options'] ?? []),
              answerIndex: event.questionData['answerIndex'] ?? 0,
            ),
          );
          break;
        case 'msq':
          await msqRepository.createMSQ(
            MSQ(
              id: '',
              subject: 'mathematics',
              difficulty: 'easy',
              bankId: event.bankId,
              question: event.contextualizedQuestion,
              variableIds: List<String>.from(event.questionData['variableIds'] ?? []),
              points: event.questionData['points'] ?? 5,
              options: List<String>.from(event.questionData['options'] ?? []),
              answerIndices: List<int>.from(event.questionData['answerIndices'] ?? [0]),
            ),
          );
          break;
        case 'nat':
          await natRepository.createNAT(
            NAT(
              id: '',
              subject: 'mathematics',
              difficulty: 'easy',
              bankId: event.bankId,
              question: event.contextualizedQuestion,
              variableIds: List<String>.from(event.questionData['variableIds'] ?? []),
              points: event.questionData['points'] ?? 5,
              answer: (event.questionData['answer'] ?? 0.0).toDouble(),
            ),
          );
          break;
        case 'subjective':
          await subjectiveRepository.createSubjective(
            Subjective(
              id: '',
              subject: 'mathematics',
              difficulty: 'easy',
              bankId: event.bankId,
              question: event.contextualizedQuestion,
              variableIds: List<String>.from(event.questionData['variableIds'] ?? []),
              points: event.questionData['points'] ?? 10,
              idealAnswer: event.questionData['idealAnswer'],
              gradingCriteria: event.questionData['gradingCriteria'] != null
                  ? List<String>.from(event.questionData['gradingCriteria'])
                  : null,
            ),
          );
          break;
        default:
          throw StateError('Unsupported question type: ${event.questionType}');
      }

      emit(ContextSaveAsNewSuccess('New question with context successfully saved.'));
    } catch (e) {
      Logger().e('Error saving new question with context: $e');
      emit(ContextSaveAsNewFailure(e.toString()));
    }
  }
}
