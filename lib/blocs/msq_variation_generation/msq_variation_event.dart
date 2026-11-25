part of 'msq_variation_bloc.dart';

@immutable
sealed class MSQVariationEvent extends Equatable {
  const MSQVariationEvent();

  @override
  List<Object> get props => [];
}

class GenerateMSQVariations extends MSQVariationEvent {
  final MSQ msq;
  final VariationSpec spec;

  const GenerateMSQVariations(this.msq, {this.spec = const VariationSpec()});

  @override
  List<Object> get props => [msq, spec];
}

class MSQVariationReset extends MSQVariationEvent {
  const MSQVariationReset();

  @override
  List<Object> get props => [];
}