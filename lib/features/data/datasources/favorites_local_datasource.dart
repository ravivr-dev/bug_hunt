import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/error/exceptions.dart';

/// Local data source for managing favorites using SharedPreferences
abstract class FavoritesLocalDataSource {
  /// Toggle favorite status of a post
  Future<bool> toggleFavorite(int postId);

  /// Check if a post is favorited
  Future<bool> isFavorite(int postId);

  /// Get all favorited post IDs
  Future<Set<int>> getFavorites();
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  final SharedPreferences sharedPreferences;

  static const String _favoritesPrefix = 'favorite_';

  FavoritesLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<bool> toggleFavorite(int postId) async {
    try {
      final favorites = await getFavorites();

      final key = '$_favoritesPrefix${favorites.length}';

      if (favorites.contains(postId)) {
        favorites.remove(postId);
        await sharedPreferences.remove('$_favoritesPrefix$postId');
        await _saveFavorites(favorites);
        return false;
      } else {
        favorites.add(postId);
        await _saveFavorites(favorites);
        await sharedPreferences.setBool(key, true);
        return true;
      }
    } catch (e) {
      throw CacheException(message: 'Failed to toggle favorite: $e');
    }
  }

  @override
  Future<bool> isFavorite(int postId) async {
    try {
      final favorites = await getFavorites();
      return favorites.contains(postId);
    } catch (e) {
      throw CacheException(message: 'Failed to check favorite: $e');
    }
  }

  @override
  Future<Set<int>> getFavorites() async {
    try {
      final favoritesJson = sharedPreferences.getStringList('favorites_list');
      if (favoritesJson == null) {
        return <int>{};
      }
      return favoritesJson.map((e) => int.parse(e)).toSet();
    } catch (e) {
      throw CacheException(message: 'Failed to get favorites: $e');
    }
  }

  Future<void> _saveFavorites(Set<int> favorites) async {
    final favoritesList = favorites.map((e) => e.toString()).toList();
    await sharedPreferences.setStringList('favorites_list', favoritesList);
  }
}
