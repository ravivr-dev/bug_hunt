import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

/// Use case for fetching paginated posts
class GetPostsUseCase {
  final PostRepository repository;

  GetPostsUseCase(this.repository);

  Future<List<PostEntity>> call({required int page, required int limit}) {
    return repository.getPosts(page: page, limit: limit);
  }
}
