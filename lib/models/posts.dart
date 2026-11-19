class Posts {
  String id;
  String title;
  String body;
  List<String> attachments;
  String userId;
  List<String> commentIds;

  Posts({
    required this.id,
    required this.title,
    required this.body,
    required this.attachments,
    required this.userId,
    required this.commentIds,
  });
}
