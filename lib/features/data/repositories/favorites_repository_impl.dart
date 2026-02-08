import '../../domain/usecases/toggle_favorite_usecase.dart';
import '../datasources/favorites_local_datasource.dart';

/// Implementation of FavoritesRepository
class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepositoryImpl(this.localDataSource);

  @override
  Future<bool> toggleFavorite(int postId) async {
    return localDataSource.toggleFavorite(postId);
  }

  @override
  Future<bool> isFavorite(int postId) async {
    return localDataSource.isFavorite(postId);
  }

  @override
  Future<Set<int>> getFavorites() async {
    return localDataSource.getFavorites();
  }
}
