import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/post_detail_cubit.dart';
import '../cubit/post_detail_state.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';

/// Post detail page with favorite toggle
class PostDetailPage extends StatefulWidget {
  final int postId;

  const PostDetailPage({super.key, required this.postId});

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  bool _showFavoriteAnimation = false;

  @override
  void initState() {
    super.initState();
    _simulateAsyncOperation();
  }

  void _simulateAsyncOperation() {
    Timer(const Duration(seconds: 2), () {
      setState(() {
        _showFavoriteAnimation = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
        title: Text('Post #${widget.postId}'),
        actions: [
          BlocBuilder<PostDetailCubit, PostDetailState>(
            builder: (context, state) {
              if (state is PostDetailLoaded) {
                return IconButton(
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      state.isFavorite ? Icons.favorite : Icons.favorite_border,
                      key: ValueKey(state.isFavorite),
                      color: state.isFavorite ? Colors.red : null,
                    ),
                  ),
                  onPressed: () {
                    context.read<PostDetailCubit>().toggleFavorite();
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<PostDetailCubit, PostDetailState>(
        builder: (context, state) {
          if (state is PostDetailLoading) {
            return const LoadingWidget(message: 'Loading post details...');
          }

          if (state is PostDetailError) {
            return ErrorDisplayWidget(
              message: state.message,
              onRetry: () =>
                  context.read<PostDetailCubit>().loadPost(widget.postId),
            );
          }

          if (state is PostDetailLoaded) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_showFavoriteAnimation)
                    Container(
                      padding: const EdgeInsets.all(8),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.amber),
                          SizedBox(width: 8),
                          Text('Tap the heart to save this post!'),
                        ],
                      ),
                    ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor:
                                    Theme.of(context).colorScheme.primaryContainer,
                                child: Text(
                                  '${state.post.userId}',
                                  style: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimaryContainer,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'User ${state.post.userId}',
                                      style: Theme.of(context).textTheme.labelLarge,
                                    ),
                                    Text(
                                      'Post ID: ${state.post.id}',
                                      style: Theme.of(context).textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                              ),
                              if (state.isFavorite)
                                const Chip(
                                  label: Text('Favorited'),
                                  avatar:
                                      Icon(Icons.favorite, size: 16, color: Colors.red),
                                ),
                            ],
                          ),
                          const Divider(height: 32),
                          Text(
                            state.post.title,
                            style:
                                Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.post.body,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
