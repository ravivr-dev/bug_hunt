import '../../domain/entities/repo_entity.dart';

/// Data model for GitHub Repository from GitHub Search API
class RepoModel extends RepoEntity {
  const RepoModel({
    required super.id,
    required super.name,
    required super.fullName,
    super.description,
    required super.stargazersCount,
    super.language,
    required super.htmlUrl,
    super.avatarUrl,
  });

  /// Factory to create RepoModel from JSON
  factory RepoModel.fromJson(Map<String, dynamic> json) {
    final owner = json['owner'] as Map<String, dynamic>?;
    
    return RepoModel(
      id: json['id'] as int,
      name: json['name'] as String,
      fullName: json['full_name'] as String,
      description: json['description'] as String?,
      stargazersCount: json['stargazers_count'] as int? ?? 0,
      language: json['language'] as String?,
      htmlUrl: json['html_url'] as String,
      avatarUrl: owner?['avatar_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'full_name': fullName,
      'description': description,
      'stargazers_count': stargazersCount,
      'language': language,
      'html_url': htmlUrl,
      'owner': {
        'avatar_url': avatarUrl,
      },
    };
  }
}
