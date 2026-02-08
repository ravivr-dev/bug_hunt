import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/app_constants.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import '../../domain/entities/post_entity.dart';
import 'posts_state.dart';

/// Cubit for managing posts list state
class PostsCubit extends Cubit<PostsState> {
  final GetPostsUseCase getPostsUseCase;

  static PostsState? _cachedState;
  
  bool _isLoading = false;

  PostsCubit(this.getPostsUseCase) : super(_cachedState ?? PostsInitial());

  Future<void> loadPosts({bool refresh = false}) async {
    if (_isLoading && !refresh) return;
    _isLoading = true;

    final currentState = state;

    if (refresh) {
      emit(const PostsLoading());
    } else if (currentState is PostsInitial) {
      emit(const PostsLoading());
    } else if (currentState is PostsLoaded) {
      if (currentState.hasReachedMax) {
        _isLoading = false;
        return;
      }
      emit(PostsLoading(currentPosts: currentState.posts, isLoadingMore: true));
    }

    try {
      final page = refresh ? 1 : _getCurrentPage();
      final posts = await getPostsUseCase(
        page: page,
        limit: AppConstants.postsPageSize,
      );

      final currentPosts = refresh ? <dynamic>[] : _getCurrentPosts();
      final allPosts = [...currentPosts, ...posts];

      final newState = PostsLoaded(
        posts: allPosts.cast(),
        hasReachedMax: posts.length < AppConstants.postsPageSize,
        currentPage: page,
      );

      _cachedState = newState;

      emit(newState);
    } catch (e) {
      emit(
        PostsError(message: e.toString(), previousPosts: _getCurrentPosts()),
      );
    } finally {
      _isLoading = false;
    }
  }

  void loadMorePosts() {
    final currentState = state;
    if (currentState is PostsLoaded &&
        !currentState.hasReachedMax &&
        !_isLoading) {
      loadPosts();
    }
  }

  Future<void> refreshPosts() async {
    await loadPosts(refresh: true);
  }

  List<PostEntity> _getCurrentPosts() {
    final currentState = state;
    if (currentState is PostsLoaded) {
      return currentState.posts;
    } else if (currentState is PostsLoading) {
      return currentState.currentPosts;
    } else if (currentState is PostsError) {
      return currentState.previousPosts;
    }
    return [];
  }

  int _getCurrentPage() {
    final currentState = state;
    if (currentState is PostsLoaded) {
      return currentState.currentPage + 1;
    }
    return 1;
  }
}
