import '../entities/repo_entity.dart';

/// Abstract repository interface for GitHub repository operations
abstract class RepoRepository {
  /// Search repositories by query with pagination
  /// [query] - search query string
  /// [page] - page number (1-indexed)
  /// [perPage] - number of results per page
  Future<List<RepoEntity>> searchRepos({
    required String query,
    required int page,
    required int perPage,
  });
}
