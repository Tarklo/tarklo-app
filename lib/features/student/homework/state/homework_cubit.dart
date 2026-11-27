import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../api/api.dart';
import 'homework_logic.dart';

enum HomeworkLoad { loading, error, loaded }

/// The student's homework across classes, plus the details opened so far.
class HomeworkState extends Equatable {
  const HomeworkState({
    this.load = HomeworkLoad.loading,
    this.error = '',
    this.items = const [],
    this.classes = const [],
    this.details = const {},
    this.detailFailed = const {},
    this.askedForTime = const {},
  });

  final HomeworkLoad load;
  final String error;
  final List<StudentAssignment> items;
  final List<HomeworkClass> classes;

  /// Loaded details by assignment id (instructions, Pilo hints, questions).
  final Map<int, StudentAssignmentDetail> details;
  final Set<int> detailFailed;

  /// Missed work the student asked more time for during this visit.
  final Set<int> askedForTime;

  HomeworkState copyWith({
    HomeworkLoad? load,
    String? error,
    List<StudentAssignment>? items,
    List<HomeworkClass>? classes,
    Map<int, StudentAssignmentDetail>? details,
    Set<int>? detailFailed,
    Set<int>? askedForTime,
  }) => HomeworkState(
    load: load ?? this.load,
    error: error ?? this.error,
    items: items ?? this.items,
    classes: classes ?? this.classes,
    details: details ?? this.details,
    detailFailed: detailFailed ?? this.detailFailed,
    askedForTime: askedForTime ?? this.askedForTime,
  );

  @override
  List<Object?> get props => [load, error, items, classes, details, detailFailed, askedForTime];
}

/// Loads `/me/assignments` and the student's classes; opens details on demand; sends "Ask for more
/// time" as an extension doubt to the class teachers.
class HomeworkCubit extends Cubit<HomeworkState> {
  HomeworkCubit({TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const HomeworkState());

  final TarkloApi _api;
  final Set<int> _detailInFlight = {};

  static const loadFailedMessage = "Couldn't load your homework. Check your connection and try again.";
  static const askFailedMessage = "Couldn't send your message. Check your connection and try again.";

  Future<void> load() async {
    if (state.load != HomeworkLoad.loaded) emit(state.copyWith(load: HomeworkLoad.loading));
    final classesFuture = _api.classes.listClasses().then<List<ClassSummary>?>((c) => c, onError: (Object _) => null);
    final List<StudentAssignment> items;
    try {
      items = await _api.assignments.myAssignments();
    } on ApiException catch (e) {
      await classesFuture;
      if (isClosed) return;
      final code = e.statusCode;
      emit(state.copyWith(load: HomeworkLoad.error, error: code == null || code >= 500 ? loadFailedMessage : e.message));
      return;
    } catch (_) {
      await classesFuture;
      if (isClosed) return;
      emit(state.copyWith(load: HomeworkLoad.error, error: loadFailedMessage));
      return;
    }
    // Without the class list the filter is built from the homework itself.
    final classes = await classesFuture ?? const <ClassSummary>[];
    if (isClosed) return;
    emit(state.copyWith(load: HomeworkLoad.loaded, error: '', items: items, classes: filterClasses(classes, items), details: const {}, detailFailed: const {}));
  }

  /// Fetches [assignmentId]'s detail once; a failure is remembered so the panel can say so.
  Future<void> loadDetail(int assignmentId) async {
    if (state.details.containsKey(assignmentId) || _detailInFlight.contains(assignmentId)) return;
    _detailInFlight.add(assignmentId);
    if (state.detailFailed.contains(assignmentId)) emit(state.copyWith(detailFailed: {...state.detailFailed}..remove(assignmentId)));
    try {
      final detail = await _api.assignments.myAssignment(assignmentId);
      if (isClosed) return;
      emit(state.copyWith(details: {...state.details, assignmentId: detail}));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(detailFailed: {...state.detailFailed, assignmentId}));
    } finally {
      _detailInFlight.remove(assignmentId);
    }
  }

  /// Sends a short message asking for more time on missed work. Returns null when sent, else what went wrong.
  Future<String?> askForMoreTime(StudentAssignment item, String message) async {
    final text = message.trim();
    if (text.isEmpty) return 'Write a short message first.';
    try {
      await _api.doubts.createDoubt(NewDoubtInput(classId: item.classId, text: text, kind: DoubtKind.extension, assignmentId: item.id));
    } on ApiException catch (e) {
      final code = e.statusCode;
      return code == null || code >= 500 ? askFailedMessage : e.message;
    } catch (_) {
      return askFailedMessage;
    }
    if (!isClosed) emit(state.copyWith(askedForTime: {...state.askedForTime, item.id}));
    return null;
  }
}
