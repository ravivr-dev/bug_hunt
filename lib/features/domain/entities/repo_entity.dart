import 'package:equatable/equatable.dart';

/// Repository entity representing a GitHub repository
class RepoEntity extends Equatable {
  final int id;
  final String name;
  final String fullName;
  final String? description;
  final int stargazersCount;
  final String? language;
  final String htmlUrl;
  final String? avatarUrl;

  const RepoEntity({
    required this.id,
    required this.name,
    required this.fullName,
    this.description,
    required this.stargazersCount,
    this.language,
    required this.htmlUrl,
    this.avatarUrl,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        fullName,
        description,
        stargazersCount,
        language,
        htmlUrl,
        avatarUrl,
      ];
}
