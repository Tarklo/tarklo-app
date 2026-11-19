import '../../models/comments.dart';

class CommentDto {
  CommentDto._();

  static Comments fromJson(Map<String, dynamic> json) {
    return Comments(
      id: json['id'],
      commentBody: json['commentBody'],
    );
  }

  static Map<String, dynamic> toJson(Comments comment) {
    return {
      'id': comment.id,
      'commentBody': comment.commentBody,
    };
  }
}
