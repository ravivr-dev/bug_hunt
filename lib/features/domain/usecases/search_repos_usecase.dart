import '../entities/repo_entity.dart';
import '../repositories/repo_repository.dart';

/// Use case for searching GitHub repositories
class SearchReposUseCase {
  final RepoRepository repository;

  SearchReposUseCase(this.repository);

  Future<List<RepoEntity>> call({
    required String query,
    required int page,
    required int perPage,
  }) {
    return repository.searchRepos(
      query: query,
      page: page,
      perPage: perPage,
    );
  }
}
