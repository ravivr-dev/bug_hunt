import 'package:dio/dio.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/utils/app_constants.dart';
import '../model/repo_model.dart';

/// Remote data source for GitHub repository search API
abstract class RepoRemoteDataSource {
  /// Search repositories with pagination
  Future<List<RepoModel>> searchRepos({
    required String query,
    required int page,
    required int perPage,
  });
}

class RepoRemoteDataSourceImpl implements RepoRemoteDataSource {
  final GitHubClient client;

  RepoRemoteDataSourceImpl(this.client);

  @override
  Future<List<RepoModel>> searchRepos({
    required String query,
    required int page,
    required int perPage,
  }) async {
    try {
      final response = await client.dio.get(
        AppConstants.searchReposEndpoint,
        queryParameters: {
          'q': query,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data as Map<String, dynamic>;
        final List<dynamic> items = data['items'] as List<dynamic>? ?? [];
        
        return items
            .map((json) => RepoModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }

      throw ServerException(
        message: 'Failed to search repositories',
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
