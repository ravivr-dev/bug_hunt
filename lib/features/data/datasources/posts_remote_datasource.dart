import 'package:dio/dio.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/utils/app_constants.dart';
import '../model/post_model.dart';

/// Remote data source for JSONPlaceholder posts API
abstract class PostsRemoteDataSource {
  /// Get paginated list of posts
  Future<List<PostModel>> getPosts({required int page, required int limit});

  /// Get a single post by ID
  Future<PostModel> getPostById(int id);
}

class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  final JsonPlaceholderClient client;
  
  List<PostModel>? _cachedPosts;
  DateTime? _cacheTime;

  PostsRemoteDataSourceImpl(this.client);

  @override
  Future<List<PostModel>> getPosts({required int page, required int limit}) async {
    try {
      if (_cachedPosts != null && _cacheTime != null) {
        final cacheAge = DateTime.now().difference(_cacheTime!);
        if (cacheAge.inMinutes < 5 && page == 1) {
          return _cachedPosts!;
        }
      }
      
      final start = (page - 1) * limit;

      final response = await client.dio.get(
        AppConstants.postsEndpoint,
        queryParameters: {
          '_start': start,
          '_limit': limit,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        final posts = data
            .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
            .toList();
        
        if (page == 1) {
          _cachedPosts = posts;
          _cacheTime = DateTime.now();
        }
        
        return posts;
      }

      throw ServerException(
        message: 'Failed to fetch posts',
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<PostModel> getPostById(int id) async {
    try {
      final response =
          await client.dio.get('${AppConstants.postsEndpoint}/$id');

      if (response.statusCode == 200) {
        return PostModel.fromJson(response.data as Map<String, dynamic>);
      }

      throw ServerException(
        message: 'Failed to fetch post',
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
  
  void clearCache() {
    _cachedPosts = null;
    _cacheTime = null;
  }
}
