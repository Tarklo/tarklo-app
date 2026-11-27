import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'classes_logic.dart';
import 'student_classes_cubit.dart' show LoadStatus;

/// One tab's data: not asked for yet (null status), loading, loaded or failed.
class Section<T> {
  const Section({this.status, this.data, this.error});

  final LoadStatus? status;
  final T? data;
  final String? error;

  bool get idle => status == null;
}

class ClassDetailState {
  const ClassDetailState({this.posts = const Section(), this.materials = const Section(), this.people = const Section(), this.commentErrors = const {}});

  final Section<List<Post>> posts;
  final Section<List<ClassMaterial>> materials;
  final Section<ClassPeople> people;

  /// Post id → why the student's comment didn't go through.
  final Map<int, String> commentErrors;

  ClassDetailState copyWith({Section<List<Post>>? posts, Section<List<ClassMaterial>>? materials, Section<ClassPeople>? people, Map<int, String>? commentErrors}) =>
      ClassDetailState(posts: posts ?? this.posts, materials: materials ?? this.materials, people: people ?? this.people, commentErrors: commentErrors ?? this.commentErrors);
}

/// The chosen class's stream, materials and people, each loaded when its tab first opens.
class ClassDetailCubit extends Cubit<ClassDetailState> {
  ClassDetailCubit({required this.classId, TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const ClassDetailState());

  final int classId;
  final TarkloApi _api;
  int _tempId = -1;

  /// Loads what [tab] needs unless it's already there. Classwork comes from the page.
  Future<void> ensure(StudentClassTab tab) async {
    switch (tab) {
      case StudentClassTab.stream:
        if (state.posts.idle) await loadPosts();
      case StudentClassTab.materials:
        if (state.materials.idle) await loadMaterials();
      case StudentClassTab.people:
        if (state.people.idle) await loadPeople();
      case StudentClassTab.classwork:
        break;
    }
  }

  Future<void> loadPosts() async {
    emit(state.copyWith(posts: const Section(status: LoadStatus.loading)));
    try {
      final posts = await _api.classes.listPosts(classId);
      if (isClosed) return;
      emit(
        state.copyWith(
          posts: Section(status: LoadStatus.loaded, data: pinnedFirst(posts)),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          posts: const Section(status: LoadStatus.error, error: "Couldn't load the class stream. Check your connection and try again."),
        ),
      );
    }
  }

  Future<void> loadMaterials() async {
    emit(state.copyWith(materials: const Section(status: LoadStatus.loading)));
    try {
      final list = await _api.classes.listMaterials(classId);
      if (isClosed) return;
      emit(
        state.copyWith(
          materials: Section(status: LoadStatus.loaded, data: list),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          materials: const Section(status: LoadStatus.error, error: "Couldn't load the materials. Check your connection and try again."),
        ),
      );
    }
  }

  Future<void> loadPeople() async {
    emit(state.copyWith(people: const Section(status: LoadStatus.loading)));
    try {
      final people = await _api.classes.people(classId);
      if (isClosed) return;
      emit(
        state.copyWith(
          people: Section(status: LoadStatus.loaded, data: people),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          people: const Section(status: LoadStatus.error, error: "Couldn't load who's in this class. Check your connection and try again."),
        ),
      );
    }
  }

  /// The material a post's attachment points to, loading Materials first if needed.
  Future<ClassMaterial?> materialFor(String attachmentName) async {
    if (state.materials.status != LoadStatus.loaded) await loadMaterials();
    return materialNamed(state.materials.data ?? const [], attachmentName);
  }

  /// Adds the comment at once; takes it back and says why if the server refuses.
  Future<bool> addComment(int postId, String body, {UserRef? me}) async {
    final text = body.trim();
    if (text.isEmpty) return false;
    final temp = Comment(
      id: _tempId--,
      author: me ?? const UserRef(id: '', name: 'You', initials: 'Y'),
      body: text,
      createdAt: DateTime.now(),
    );
    _editPost(postId, (p) => p.copyWith(comments: [...p.comments, temp]));
    emit(state.copyWith(commentErrors: {...state.commentErrors}..remove(postId)));
    try {
      final saved = await _api.classes.addComment(postId, text);
      if (!isClosed) _editPost(postId, (p) => p.copyWith(comments: [for (final c in p.comments) c.id == temp.id ? saved : c]));
      return true;
    } catch (_) {
      if (isClosed) return false;
      _editPost(postId, (p) => p.copyWith(comments: p.comments.where((c) => c.id != temp.id).toList()));
      emit(state.copyWith(commentErrors: {...state.commentErrors, postId: "Couldn't post your comment. Check your connection and try again."}));
      return false;
    }
  }

  void clearCommentError(int postId) {
    if (!state.commentErrors.containsKey(postId)) return;
    emit(state.copyWith(commentErrors: {...state.commentErrors}..remove(postId)));
  }

  void _editPost(int postId, Post Function(Post) edit) {
    final posts = state.posts.data;
    if (posts == null) return;
    emit(
      state.copyWith(
        posts: Section(status: state.posts.status, data: [for (final p in posts) p.id == postId ? edit(p) : p]),
      ),
    );
  }
}
