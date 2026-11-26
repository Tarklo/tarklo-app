import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../api/api.dart';

/// What the Today page shows: loading, an error with a message, or the day.
sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => const [];
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class HomeLoaded extends HomeState {
  const HomeLoaded(this.today, {this.nextUpHidden = false});

  final HomeToday today;

  /// "Later" on the Next-up block hides it for this visit.
  final bool nextUpHidden;

  /// A teacher with no classes yet sees one block inviting them to create one.
  bool get isNewTeacher => today.counts.classes == 0;

  HomeLoaded copyWith({bool? nextUpHidden}) => HomeLoaded(today, nextUpHidden: nextUpHidden ?? this.nextUpHidden);

  @override
  List<Object?> get props => [today, nextUpHidden];
}

/// Loads the teacher's Today summary. The page creates a fresh cubit each time it opens,
/// so coming back to Today always shows the latest numbers.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit({TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const HomeLoading());

  final TarkloApi _api;

  static const loadFailedMessage = "Couldn't load your day. Check your connection and try again.";

  Future<void> load() async {
    if (state is! HomeLoaded) emit(const HomeLoading());
    try {
      final today = await _api.reports.homeToday();
      if (isClosed) return;
      final hidden = switch (state) {
        HomeLoaded(:final nextUpHidden) => nextUpHidden,
        _ => false,
      };
      emit(HomeLoaded(today, nextUpHidden: hidden));
    } on ApiException catch (e) {
      if (isClosed) return;
      // Offline and server faults read the same to a teacher; a 4xx carries the server's own words.
      final code = e.statusCode;
      emit(HomeError(code == null || code >= 500 ? loadFailedMessage : e.message));
    } catch (_) {
      if (isClosed) return;
      emit(const HomeError(loadFailedMessage));
    }
  }

  void hideNextUp() => _setHidden(true);

  void showNextUp() => _setHidden(false);

  void _setHidden(bool hidden) {
    final s = state;
    if (s is HomeLoaded) emit(s.copyWith(nextUpHidden: hidden));
  }
}
