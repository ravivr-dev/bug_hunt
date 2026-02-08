import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/utils/app_constants.dart';
import '../cubit/repo_search_cubit.dart';
import '../cubit/repo_search_state.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';
import '../widgets/repo_list_item.dart';

/// Repo search page with debounced search and infinite scroll
class RepoSearchPage extends StatefulWidget {
  const RepoSearchPage({super.key});

  @override
  State<RepoSearchPage> createState() => _RepoSearchPageState();
}

class _RepoSearchPageState extends State<RepoSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    _debounce = Timer(
      Duration(milliseconds: AppConstants.searchDebounceMs),
      () {
        final query = _searchController.text.trim();
        if (query.isNotEmpty) {
          context.read<RepoSearchCubit>().searchRepos(query);
        } else {
          context.read<RepoSearchCubit>().clearSearch();
        }
      },
    );
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<RepoSearchCubit>().loadMoreRepos();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search GitHub repositories...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        context.read<RepoSearchCubit>().clearSearch();
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<RepoSearchCubit, RepoSearchState>(
            builder: (context, state) {
              if (state is RepoSearchInitial) {
                return _buildEmptyState();
              }

              if (state is RepoSearchLoading && !state.isLoadingMore) {
                return const LoadingWidget(
                    message: 'Searching repositories...');
              }

              if (state is RepoSearchEmpty) {
                return _buildNoResultsState(state.query);
              }

              if (state is RepoSearchError && state.previousRepos.isEmpty) {
                return ErrorDisplayWidget(
                  message: state.message,
                  onRetry: () => context.read<RepoSearchCubit>().searchRepos(
                        _searchController.text.trim(),
                      ),
                );
              }

              final repos = _getReposFromState(state);
              final isLoadingMore =
                  state is RepoSearchLoading && state.isLoadingMore;
              final hasReachedMax =
                  state is RepoSearchLoaded && state.hasReachedMax;

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<RepoSearchCubit>().searchRepos(
                        _searchController.text.trim(),
                      );
                },
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount:
                      repos.length + (isLoadingMore || !hasReachedMax ? 1 : 0),
                  itemBuilder: (context, index) {
                    _performHeavyComputation();

                    if (index >= repos.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final repo = repos[index];
                    return RepoListItem(
                      repo: repo,
                      onTap: () => _openRepoUrl(repo.htmlUrl),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _performHeavyComputation() {
    final dummyData = List.generate(100, (i) => {'key_$i': 'value_$i'});
    final encoded = jsonEncode(dummyData);
    jsonDecode(encoded);
  }

  List<dynamic> _getReposFromState(RepoSearchState state) {
    if (state is RepoSearchLoaded) return state.repos;
    if (state is RepoSearchLoading) return state.currentRepos;
    if (state is RepoSearchError) return state.previousRepos;
    return [];
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            size: 64,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'Search for GitHub repositories',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Enter a search term above to get started',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade500,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsState(String query) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'No repositories found',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'No results for "$query"',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade500,
                ),
          ),
        ],
      ),
    );
  }

  Future<void> _openRepoUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
