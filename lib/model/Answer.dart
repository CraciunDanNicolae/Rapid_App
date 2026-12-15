class Answer {
  final int id;
  final String imageURL;
  final String content;
  final String userName;
  final int userId;
  final int postId;
  final DateTime createdAt;

  Answer({
    required this.id,
    required this.imageURL,
    required this.content,
    required this.userName,
    required this.userId,
    required this.postId,
    required this.createdAt,
  });

  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      id: json['id'],
      imageURL: json['imageURL'] ?? '',
      content: json['content'],
      userName: json['userName'],
      userId: json['userId'] ?? 0,
      postId: json['postId'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
