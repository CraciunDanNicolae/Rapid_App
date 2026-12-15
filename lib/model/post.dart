import 'package:fc_rapid/model/Answer.dart';

// ignore_for_file: constant_identifier_names
enum PostCategories {
    TICKETS,
    STAFF_AND_PLAYERS,
    GAMES,
}

class Post {
  final int id;
  final String imageURL;
  final String posterName;
  final int posterId;
  final String question;
  final List<Answer> answers;
  final DateTime postDate;
  final PostCategories category;

  Post({
    required this.id,
    required this.category,
    required this.imageURL,
    required this.answers,
    required this.postDate,
    required this.posterId,
    required this.posterName,
    required this.question,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      imageURL: json['imageURL'] ?? '',
      posterName: json['posterName'],
      posterId: json['posterId'],
      question: json['question'],
      answers: (json['answers'] as List<dynamic>? ?? [])
          .map((a) => Answer.fromJson(a))
          .toList(),
      postDate: DateTime.parse(json['postDate']),
      category: PostCategories.values.firstWhere(
        (e) => e.name == json['category'],
      ),
    );
  }
}
