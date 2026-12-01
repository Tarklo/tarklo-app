import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'load_status.dart';

class MarksState {
  const MarksState({this.status = LoadStatus.loading, this.grid = const MarksGrid(), this.percent = true, this.error});

  final LoadStatus status;
  final MarksGrid grid;

  /// Percent or raw marks.
  final bool percent;
  final String? error;

  MarksState copyWith({LoadStatus? status, MarksGrid? grid, bool? percent, String? error}) => MarksState(
    status: status ?? this.status,
    grid: grid ?? this.grid,
    percent: percent ?? this.percent,
    error: (status ?? this.status) == LoadStatus.error ? (error ?? this.error) : null,
  );
}

/// One class's marks grid.
class MarksCubit extends Cubit<MarksState> {
  MarksCubit({required this.classId, TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const MarksState());

  final int classId;
  final TarkloApi _api;

  Future<void> load({bool silent = false}) async {
    if (!silent) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final grid = await _api.classes.marksGrid(classId);
      if (!isClosed) emit(state.copyWith(status: LoadStatus.loaded, grid: grid));
    } catch (_) {
      if (isClosed || silent) return;
      emit(state.copyWith(status: LoadStatus.error, error: t.classes.errors.loadMarks));
    }
  }

  void showPercent(bool percent) => emit(state.copyWith(percent: percent));
}
