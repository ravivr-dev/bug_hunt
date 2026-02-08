import '../entities/post_entity.dart';

/// Abstract repository interface for post operations
abstract class PostRepository {
  /// Get paginated list of posts
  /// [page] - page number (1-indexed)
  /// [limit] - number of posts per page
  Future<List<PostEntity>> getPosts({required int page, required int limit});

  /// Get a single post by ID
  Future<PostEntity> getPostById(int id);
}
