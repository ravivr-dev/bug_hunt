import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/posts_remote_datasource.dart';

/// Implementation of PostRepository
class PostRepositoryImpl implements PostRepository {
  final PostsRemoteDataSource remoteDataSource;

  PostRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<PostEntity>> getPosts({required int page, required int limit}) async {
    return remoteDataSource.getPosts(page: page, limit: limit);
  }

  @override
  Future<PostEntity> getPostById(int id) async {
    return remoteDataSource.getPostById(id);
  }
}
