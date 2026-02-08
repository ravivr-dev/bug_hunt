import '../../domain/entities/repo_entity.dart';
import '../../domain/repositories/repo_repository.dart';
import '../datasources/repo_remote_datasource.dart';

/// Implementation of RepoRepository
class RepoRepositoryImpl implements RepoRepository {
  final RepoRemoteDataSource remoteDataSource;

  RepoRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<RepoEntity>> searchRepos({
    required String query,
    required int page,
    required int perPage,
  }) async {
    return remoteDataSource.searchRepos(
      query: query,
      page: page,
      perPage: perPage,
    );
  }
}
