/// Use case for toggling favorite status of a post
class ToggleFavoriteUseCase {
  final FavoritesRepository repository;

  ToggleFavoriteUseCase(this.repository);

  Future<bool> call(int postId) {
    return repository.toggleFavorite(postId);
  }
}

/// Abstract repository interface for favorites operations
abstract class FavoritesRepository {
  /// Toggle favorite status of a post
  /// Returns true if the post is now favorited, false otherwise
  Future<bool> toggleFavorite(int postId);

  /// Check if a post is favorited
  Future<bool> isFavorite(int postId);

  /// Get all favorited post IDs
  Future<Set<int>> getFavorites();
}
