import 'toggle_favorite_usecase.dart';

/// Use case for getting all favorited post IDs
class GetFavoritesUseCase {
  final FavoritesRepository repository;

  GetFavoritesUseCase(this.repository);

  Future<Set<int>> call() {
    return repository.getFavorites();
  }
}
