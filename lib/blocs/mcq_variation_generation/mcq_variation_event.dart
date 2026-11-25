part of 'mcq_variation_bloc.dart';

abstract class MCQVariationEvent extends Equatable {
  const MCQVariationEvent();

  @override
  List<Object> get props => [];
}

class GenerateMCQVariations extends MCQVariationEvent {
  final MCQ mcq;
  final VariationSpec spec;

  const GenerateMCQVariations(this.mcq, {this.spec = const VariationSpec()});

  @override
  List<Object> get props => [mcq, spec];
}

class MCQVariationReset extends MCQVariationEvent {
  const MCQVariationReset();

  @override
  List<Object> get props => [];
}
