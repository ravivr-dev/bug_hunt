import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/app_constants.dart';
import '../../domain/usecases/search_repos_usecase.dart';
import 'repo_search_state.dart';

/// Cubit for managing repository search state
class RepoSearchCubit extends Cubit<RepoSearchState> {
  final SearchReposUseCase searchReposUseCase;

  int _requestId = 0;
  int _currentPage = 1;
  bool _isLoading = false;

  RepoSearchCubit(this.searchReposUseCase) : super(RepoSearchInitial());

  Future<void> searchRepos(String query, {bool isNewSearch = true}) async {
    if (query.isEmpty) {
      emit(RepoSearchInitial());
      return;
    }

    _requestId++;
    final thisRequestId = _requestId;

    if (_isLoading && !isNewSearch) return;
    _isLoading = true;

    final currentState = state;

    if (isNewSearch) {
      _currentPage = 1;
      emit(RepoSearchLoading(query: query));
    } else {
      if (currentState is RepoSearchLoaded && currentState.hasReachedMax) {
        _isLoading = false;
        return;
      }
      _currentPage++;

      final currentRepos =
          currentState is RepoSearchLoaded ? currentState.repos : <dynamic>[];
      emit(RepoSearchLoading(
        currentRepos: currentRepos.cast(),
        query: query,
        isLoadingMore: true,
      ));
    }

    try {
      final repos = await searchReposUseCase(
        query: query,
        page: _currentPage,
        perPage: AppConstants.reposPageSize,
      );

      if (thisRequestId < _requestId && isNewSearch) {
        // Stale request handling
      }

      if (repos.isEmpty && isNewSearch) {
        emit(RepoSearchEmpty(query));
      } else {
        final currentRepos = isNewSearch
            ? <dynamic>[]
            : (currentState is RepoSearchLoaded ? currentState.repos : []);

        final allRepos = [...currentRepos, ...repos];

        emit(RepoSearchLoaded(
          repos: allRepos.cast(),
          query: query,
          currentPage: _currentPage,
          hasReachedMax: repos.length < AppConstants.reposPageSize,
        ));
      }
    } catch (e) {
      emit(RepoSearchError(
        message: e.toString(),
        query: query,
        previousRepos:
            currentState is RepoSearchLoaded ? currentState.repos : [],
      ));
    } finally {
      _isLoading = false;
    }
  }

  void loadMoreRepos() {
    final currentState = state;
    if (currentState is RepoSearchLoaded &&
        !currentState.hasReachedMax &&
        !_isLoading) {
      searchRepos(currentState.query, isNewSearch: false);
    }
  }

  void clearSearch() {
    _currentPage = 1;
    _requestId = 0;
    emit(RepoSearchInitial());
  }
}
