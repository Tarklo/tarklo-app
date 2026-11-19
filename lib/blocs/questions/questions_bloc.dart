import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';

import '../../repositories/mcq_repository.dart';
import '../../repositories/msq_repository.dart';
import '../../repositories/nat_repository.dart';
import '../../repositories/subjective_repository.dart';
import '../../models/questions/mcq.dart';
import '../../models/questions/msq.dart';
import '../../models/questions/nat.dart';
import '../../models/questions/subjective.dart';

part 'questions_event.dart';
part 'questions_state.dart';

class QuestionsBloc extends Bloc<QuestionsEvent, QuestionsState> {
  final MCQRepository mcqRepository;
  final MSQRepository msqRepository;
  final NATRepository natRepository;
  final SubjectiveRepository subjectiveRepository;

  QuestionsBloc({
    required this.mcqRepository,
    required this.msqRepository,
    required this.natRepository,
    required this.subjectiveRepository,
  }) : super(QuestionsInitial()) {
    on<LoadQuestions>(_onLoadQuestions);
    on<QuestionsReset>(_onQuestionsReset);
  }

  Future<void> _onLoadQuestions(LoadQuestions event, Emitter<QuestionsState> emit) async {
    emit(QuestionsLoading());
    try {
      final results = await Future.wait([
        mcqRepository.getMCQs(bankId: event.bankId, limit: event.limit, offset: event.offset),
        msqRepository.getMSQs(bankId: event.bankId, limit: event.limit, offset: event.offset),
        natRepository.getNATs(bankId: event.bankId, limit: event.limit, offset: event.offset),
        subjectiveRepository.getSubjectives(bankId: event.bankId, limit: event.limit, offset: event.offset),
      ]);

      emit(QuestionsLoaded([
        ...results[0] as List<MCQ>,
        ...results[1] as List<MSQ>,
        ...results[2] as List<NAT>,
        ...results[3] as List<Subjective>,
      ]));
    } catch (e) {
      Logger().e('Error loading questions: $e');
      emit(QuestionsFailure(e.toString()));
    }
  }

  Future<void> _onQuestionsReset(QuestionsReset event, Emitter<QuestionsState> emit) async {
    emit(QuestionsInitial());
  }
}
