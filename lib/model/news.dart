class News {
  final String title;
  final String content;
  final String time;
  final String imageURL;
  final String link;
  News({
    required this.content,
    required this.imageURL,
    required this.link,
    required this.time,
    required this.title,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      content: json["content"],
      imageURL: json["imageURL"],
      link: json["link"],
      time: json["date"],
      title: json["title"],
    );
  }
}
