import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/posts_cubit.dart';
import '../cubit/posts_state.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';
import '../widgets/post_list_item.dart';

/// Posts list page with pagination and pull-to-refresh
class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom && !_isLoadingMore) {
      setState(() {
        _isLoadingMore = true;
      });
      context.read<PostsCubit>().loadMorePosts();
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
    return BlocConsumer<PostsCubit, PostsState>(
      listener: (context, state) {
        if (state is PostsLoaded) {
          setState(() {
            _isLoadingMore = false;
          });
        }
      },
      builder: (context, state) {
        if (state is PostsInitial ||
            (state is PostsLoading && !state.isLoadingMore)) {
          return const LoadingWidget(message: 'Loading posts...');
        }

        if (state is PostsError && state.previousPosts.isEmpty) {
          return ErrorDisplayWidget(
            message: state.message,
            onRetry: () => context.read<PostsCubit>().refreshPosts(),
          );
        }

        final posts = _getPostsFromState(state);
        final hasReachedMax = state is PostsLoaded && state.hasReachedMax;

        return RefreshIndicator(
          onRefresh: () => context.read<PostsCubit>().refreshPosts(),
          child: ListView.builder(
            controller: _scrollController,
            itemCount: posts.length + (_isLoadingMore && !hasReachedMax ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= posts.length) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final post = posts[index];
              return PostListItem(
                post: post,
                onTap: () => context.go('/post/${post.id}'),
              );
            },
          ),
        );
      },
    );
  }

  List<dynamic> _getPostsFromState(PostsState state) {
    if (state is PostsLoaded) return state.posts;
    if (state is PostsLoading) return state.currentPosts;
    if (state is PostsError) return state.previousPosts;
    return [];
  }
}
