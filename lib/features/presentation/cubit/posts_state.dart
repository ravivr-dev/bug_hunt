import 'package:equatable/equatable.dart';
import '../../domain/entities/post_entity.dart';

/// Base state for Posts
abstract class PostsState extends Equatable {
  const PostsState();
  
  @override
  List<Object?> get props => [];
}

/// Initial state before any data is loaded
class PostsInitial extends PostsState {}

/// Loading state while fetching posts
class PostsLoading extends PostsState {
  final List<PostEntity> currentPosts;
  final bool isLoadingMore;

  const PostsLoading({
    this.currentPosts = const [],
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [currentPosts, isLoadingMore];
}

/// Loaded state with posts data
class PostsLoaded extends PostsState {
  final List<PostEntity> posts;
  final bool hasReachedMax;
  final int currentPage;

  const PostsLoaded({
    required this.posts,
    this.hasReachedMax = false,
    this.currentPage = 1,
  });

  PostsLoaded copyWith({
    List<PostEntity>? posts,
    bool? hasReachedMax,
    int? currentPage,
  }) {
    return PostsLoaded(
      posts: posts ?? this.posts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object?> get props => [posts, hasReachedMax, currentPage];
}

/// Error state when fetching fails
class PostsError extends PostsState {
  final String message;
  final List<PostEntity> previousPosts;

  const PostsError({
    required this.message,
    this.previousPosts = const [],
  });

  @override
  List<Object?> get props => [message, previousPosts];
}
