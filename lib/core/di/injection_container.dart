import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/dio_client.dart';
import '../../features/data/datasources/favorites_local_datasource.dart';
import '../../features/data/datasources/posts_remote_datasource.dart';
import '../../features/data/datasources/repo_remote_datasource.dart';
import '../../features/data/repositories/favorites_repository_impl.dart';
import '../../features/data/repositories/post_repository_impl.dart';
import '../../features/data/repositories/repo_repository_impl.dart';
import '../../features/domain/repositories/post_repository.dart';
import '../../features/domain/repositories/repo_repository.dart';
import '../../features/domain/usecases/get_favorites_usecase.dart';
import '../../features/domain/usecases/get_post_detail_usecase.dart';
import '../../features/domain/usecases/get_posts_usecase.dart';
import '../../features/domain/usecases/search_repos_usecase.dart';
import '../../features/domain/usecases/toggle_favorite_usecase.dart';
import '../../features/presentation/cubit/favorites_cubit.dart';
import '../../features/presentation/cubit/post_detail_cubit.dart';
import '../../features/presentation/cubit/posts_cubit.dart';
import '../../features/presentation/cubit/repo_search_cubit.dart';

final GetIt sl = GetIt.instance;

/// Initialize all dependencies
Future<void> init() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  //! Core
  sl.registerLazySingleton(() => DioClient());
  sl.registerLazySingleton(() => JsonPlaceholderClient(sl()));
  sl.registerLazySingleton(() => GitHubClient(sl()));

  //! Data sources
  sl.registerLazySingleton<PostsRemoteDataSource>(
    () => PostsRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<RepoRemoteDataSource>(
    () => RepoRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<FavoritesLocalDataSource>(
    () => FavoritesLocalDataSourceImpl(sl()),
  );

  //! Repositories
  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<RepoRepository>(
    () => RepoRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(sl()),
  );

  //! Use cases
  sl.registerLazySingleton(() => GetPostsUseCase(sl()));
  sl.registerLazySingleton(() => GetPostDetailUseCase(sl()));
  sl.registerLazySingleton(() => SearchReposUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => GetFavoritesUseCase(sl()));

  //! Cubits - registered as factory to create new instances
  sl.registerFactory(() => PostsCubit(sl()));
  sl.registerFactory(() => RepoSearchCubit(sl()));
  sl.registerFactory(() => PostDetailCubit(
    getPostDetailUseCase: sl(),
    toggleFavoriteUseCase: sl(),
    getFavoritesUseCase: sl(),
  ));
  sl.registerFactory(() => FavoritesCubit(
    getFavoritesUseCase: sl(),
    toggleFavoriteUseCase: sl(),
  ));
}
