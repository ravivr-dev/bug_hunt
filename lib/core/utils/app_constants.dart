/// Application-wide constants
class AppConstants {
  AppConstants._();

  // API Base URLs
  static const String jsonPlaceholderBaseUrl = 'https://jsonplaceholder.typicode.com';
  static const String githubApiBaseUrl = 'https://api.github.com';

  // API Endpoints
  static const String postsEndpoint = '/posts';
  static const String searchReposEndpoint = '/search/repositories';

  // Pagination
  static const int postsPageSize = 10;
  static const int reposPageSize = 10;

  // Timeouts
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds

  // Cache Keys
  static const String favoritesKey = 'favorites';
  static const String cachedPostsKey = 'cached_posts';

  // Debounce Duration
  static const int searchDebounceMs = 500;
}
