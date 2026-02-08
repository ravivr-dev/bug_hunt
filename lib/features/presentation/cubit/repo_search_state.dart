import 'package:equatable/equatable.dart';
import '../../domain/entities/repo_entity.dart';

/// Base state for Repo Search
abstract class RepoSearchState extends Equatable {
  const RepoSearchState();
  
  @override
  List<Object?> get props => [];
}

/// Initial state
class RepoSearchInitial extends RepoSearchState {}

/// Loading state
class RepoSearchLoading extends RepoSearchState {
  final List<RepoEntity> currentRepos;
  final String query;
  final bool isLoadingMore;

  const RepoSearchLoading({
    this.currentRepos = const [],
    this.query = '',
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [currentRepos, query, isLoadingMore];
}

/// Loaded state
class RepoSearchLoaded extends RepoSearchState {
  final List<RepoEntity> repos;
  final String query;
  final int currentPage;
  final bool hasReachedMax;

  const RepoSearchLoaded({
    required this.repos,
    required this.query,
    this.currentPage = 1,
    this.hasReachedMax = false,
  });

  RepoSearchLoaded copyWith({
    List<RepoEntity>? repos,
    String? query,
    int? currentPage,
    bool? hasReachedMax,
  }) {
    return RepoSearchLoaded(
      repos: repos ?? this.repos,
      query: query ?? this.query,
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [repos, query, currentPage, hasReachedMax];
}

/// Empty state (no results)
class RepoSearchEmpty extends RepoSearchState {
  final String query;

  const RepoSearchEmpty(this.query);

  @override
  List<Object?> get props => [query];
}

/// Error state
class RepoSearchError extends RepoSearchState {
  final String message;
  final String query;
  final List<RepoEntity> previousRepos;

  const RepoSearchError({
    required this.message,
    this.query = '',
    this.previousRepos = const [],
  });

  @override
  List<Object?> get props => [message, query, previousRepos];
}
