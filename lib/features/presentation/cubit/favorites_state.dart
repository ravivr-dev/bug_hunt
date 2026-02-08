import 'package:equatable/equatable.dart';

/// Base state for Favorites
abstract class FavoritesState extends Equatable {
  const FavoritesState();
  
  @override
  List<Object?> get props => [];
}

/// Initial state
class FavoritesInitial extends FavoritesState {}

/// Loaded state
class FavoritesLoaded extends FavoritesState {
  final Set<int> favoriteIds;

  const FavoritesLoaded(this.favoriteIds);

  @override
  List<Object?> get props => [favoriteIds];
}

/// Error state
class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError(this.message);

  @override
  List<Object?> get props => [message];
}
