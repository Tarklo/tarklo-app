import '../../models/posts.dart';

class PostsDto {
  PostsDto._();

  static Posts fromJson(Map<String, dynamic> json) {
    return Posts(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      attachments: List<String>.from(json['attachments'] ?? []),
      userId: json['userId'],
      commentIds: List<String>.from(json['commentIds'] ?? []),
    );
  }

  static Map<String, dynamic> toJson(Posts post) {
    return {
      'id': post.id,
      'title': post.title,
      'body': post.body,
      'attachments': post.attachments,
      'userId': post.userId,
      'commentIds': post.commentIds,
    };
  }
}
