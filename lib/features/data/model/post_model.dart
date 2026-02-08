import '../../domain/entities/post_entity.dart';

/// Data model for Post from JSONPlaceholder API
class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.userId,
    required super.title,
    required super.body,
  });

  /// Factory to create PostModel from JSON
  factory PostModel.fromJson(Map<String, dynamic> json) {
    final String body = json['body'] as String;

    return PostModel(
      id: json['id'] as int,
      userId: json['userId'] as int,
      title: json['title'] as String,
      body: body.trim(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'body': body,
    };
  }
}
