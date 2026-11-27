import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'classes_logic.dart';
import 'load_status.dart';

class StreamState {
  const StreamState({this.status = LoadStatus.loading, this.posts = const [], this.error, this.notice});

  final LoadStatus status;

  /// Pinned first, then newest first.
  final List<Post> posts;
  final String? error;
  final String? notice;

  StreamState copyWith({LoadStatus? status, List<Post>? posts, String? error, String? notice, bool clearNotice = false}) => StreamState(
    status: status ?? this.status,
    posts: posts ?? this.posts,
    error: (status ?? this.status) == LoadStatus.error ? (error ?? this.error) : null,
    notice: clearNotice ? null : (notice ?? this.notice),
  );
}

/// One class's stream: posts, pins and comments. Deletes wait out the Undo window.
class StreamCubit extends Cubit<StreamState> {
  StreamCubit({required this.classId, TarkloApi? api, Duration undoWindow = const Duration(seconds: 6)})
    : _api = api ?? TarkloApi.instance,
      _undo = UndoQueue(window: undoWindow),
      super(const StreamState());

  final int classId;
  final TarkloApi _api;
  final UndoQueue _undo;
  final Map<int, (Post, int)> _removedPosts = {};
  final Map<int, (int postId, Comment, int)> _removedComments = {};

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading, clearNotice: true));
    try {
      final posts = await _api.classes.listPosts(classId);
      if (!isClosed) emit(state.copyWith(status: LoadStatus.loaded, posts: sortPosts(posts)));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.error, error: "Couldn't load the stream. Check your connection and try again."));
    }
  }

  /// Returns the new post, or throws [ApiException] for the composer to show.
  Future<Post> createPost({String? title, required String body, String? attachmentName, bool pinned = false}) async {
    final post = await _api.classes.createPost(classId, title: _blankToNull(title), body: body.trim(), attachmentName: _blankToNull(attachmentName), pinned: pinned ? true : null);
    if (!isClosed) emit(state.copyWith(posts: sortPosts([post, ...state.posts]), clearNotice: true));
    return post;
  }

  Future<void> togglePin(int postId) async {
    final before = _find(postId);
    if (before == null) return;
    _put(before.copyWith(pinned: !before.pinned));
    try {
      final saved = await _api.classes.updatePost(postId, pinned: !before.pinned);
      _put(saved.copyWith(comments: _find(postId)?.comments ?? saved.comments));
    } catch (_) {
      if (isClosed) return;
      _put(before);
      emit(state.copyWith(notice: before.pinned ? "Couldn't unpin the post. Check your connection and try again." : "Couldn't pin the post. Check your connection and try again."));
    }
  }

  void deletePost(int postId) {
    final index = state.posts.indexWhere((p) => p.id == postId);
    if (index < 0) return;
    _removedPosts[postId] = (state.posts[index], index);
    emit(state.copyWith(posts: [...state.posts]..removeAt(index), clearNotice: true));
    _undo.schedule('post:$postId', () async {
      try {
        await _api.classes.deletePost(postId);
        _removedPosts.remove(postId);
      } catch (_) {
        _restorePost(postId, notice: "Couldn't delete the post. Check your connection and try again.");
      }
    });
  }

  void undoDeletePost(int postId) {
    if (_undo.cancel('post:$postId')) _restorePost(postId);
  }

  /// Returns null when it went through, else the message to show under the reply box.
  Future<String?> addComment(int postId, String body) async {
    final text = body.trim();
    if (text.isEmpty) return null;
    try {
      final comment = await _api.classes.addComment(postId, text);
      final post = _find(postId);
      if (post != null) _put(post.copyWith(comments: [...post.comments, comment]));
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (_) {
      return "Couldn't send the comment. Try again.";
    }
  }

  void deleteComment(int postId, int commentId) {
    final post = _find(postId);
    if (post == null) return;
    final index = post.comments.indexWhere((c) => c.id == commentId);
    if (index < 0) return;
    _removedComments[commentId] = (postId, post.comments[index], index);
    _put(post.copyWith(comments: [...post.comments]..removeAt(index)));
    _undo.schedule('comment:$commentId', () async {
      try {
        await _api.classes.deleteComment(commentId);
        _removedComments.remove(commentId);
      } catch (_) {
        _restoreComment(commentId, notice: "Couldn't delete the comment. Check your connection and try again.");
      }
    });
  }

  void undoDeleteComment(int commentId) {
    if (_undo.cancel('comment:$commentId')) _restoreComment(commentId);
  }

  void dismissNotice() => emit(state.copyWith(clearNotice: true));

  @override
  Future<void> close() {
    _undo.flush();
    return super.close();
  }

  Post? _find(int postId) {
    for (final p in state.posts) {
      if (p.id == postId) return p;
    }
    return null;
  }

  void _put(Post post) {
    if (isClosed) return;
    emit(state.copyWith(posts: sortPosts([for (final p in state.posts) p.id == post.id ? post : p])));
  }

  void _restorePost(int postId, {String? notice}) {
    final removed = _removedPosts.remove(postId);
    if (removed == null || isClosed) return;
    final list = [...state.posts]..insert(removed.$2.clamp(0, state.posts.length), removed.$1);
    emit(state.copyWith(posts: sortPosts(list), notice: notice));
  }

  void _restoreComment(int commentId, {String? notice}) {
    final removed = _removedComments.remove(commentId);
    if (removed == null || isClosed) return;
    final (postId, comment, index) = removed;
    final post = _find(postId);
    if (post == null) return;
    _put(post.copyWith(comments: [...post.comments]..insert(index.clamp(0, post.comments.length), comment)));
    if (notice != null) emit(state.copyWith(notice: notice));
  }

  static String? _blankToNull(String? v) => v == null || v.trim().isEmpty ? null : v.trim();
}
