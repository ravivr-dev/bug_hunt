import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_post_detail_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import 'post_detail_state.dart';

/// Cubit for managing post detail state
class PostDetailCubit extends Cubit<PostDetailState> {
  final GetPostDetailUseCase getPostDetailUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;
  final GetFavoritesUseCase getFavoritesUseCase;

  PostDetailCubit({
    required this.getPostDetailUseCase,
    required this.toggleFavoriteUseCase,
    required this.getFavoritesUseCase,
  }) : super(PostDetailInitial());

  Future<void> loadPost(int postId) async {
    emit(PostDetailLoading());

    try {
      final post = await getPostDetailUseCase(postId);
      final favorites = await getFavoritesUseCase();
      final isFavorite = favorites.contains(postId);

      emit(PostDetailLoaded(
        post: post,
        isFavorite: isFavorite,
      ));
    } catch (e) {
      emit(PostDetailError(e.toString()));
    }
  }

  Future<void> toggleFavorite() async {
    final currentState = state;
    if (currentState is! PostDetailLoaded) return;

    try {
      final isFavorite = await toggleFavoriteUseCase(currentState.post.id);
      emit(currentState.copyWith(isFavorite: isFavorite));
    } catch (e) {
      // Silently fail for favorite toggle errors
    }
  }
}
