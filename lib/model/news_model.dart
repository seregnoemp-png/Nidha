// news_model.dart

class NewsModel {
  final int id;
  final String title;
  final String content;
  final String author;
  final DateTime publishedAt;

  const NewsModel({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.publishedAt,
  });

  // JSON → Object (for API response)
  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id:          json['id']          as int,
      title:       json['title']       as String,
      content:     json['content']     as String,
      author:      json['author']      as String,
      publishedAt: DateTime.parse(json['publishedAt'] as String),
    );
  }

  // Object → JSON (for sending to API)
  Map<String, dynamic> toJson() {
    return {
      'id':          id,
      'title':       title,
      'content':     content,
      'author':      author,
      'publishedAt': publishedAt.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'NewsModel(id: $id, title: $title, author: $author, publishedAt: $publishedAt)';
  }
}