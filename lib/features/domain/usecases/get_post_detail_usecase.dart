import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

/// Use case for fetching a single post by ID
class GetPostDetailUseCase {
  final PostRepository repository;

  GetPostDetailUseCase(this.repository);

  Future<PostEntity> call(int id) {
    return repository.getPostById(id);
  }
}
