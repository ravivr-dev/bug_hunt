import 'package:equatable/equatable.dart';
import '../../domain/entities/post_entity.dart';

/// Base state for Post Detail
abstract class PostDetailState extends Equatable {
  const PostDetailState();
  
  @override
  List<Object?> get props => [];
}

/// Initial state
class PostDetailInitial extends PostDetailState {}

/// Loading state
class PostDetailLoading extends PostDetailState {}

/// Loaded state
class PostDetailLoaded extends PostDetailState {
  final PostEntity post;
  final bool isFavorite;

  const PostDetailLoaded({
    required this.post,
    this.isFavorite = false,
  });

  PostDetailLoaded copyWith({
    PostEntity? post,
    bool? isFavorite,
  }) {
    return PostDetailLoaded(
      post: post ?? this.post,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [post, isFavorite];
}

/// Error state
class PostDetailError extends PostDetailState {
  final String message;

  const PostDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
