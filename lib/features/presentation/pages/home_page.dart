import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../cubit/posts_cubit.dart';
import '../cubit/repo_search_cubit.dart';
import 'posts_page.dart';
import 'repo_search_page.dart';

/// Home page with tabs for Posts and Repo Search
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late PostsCubit _postsCubit;
  late RepoSearchCubit _repoSearchCubit;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _postsCubit = GetIt.I<PostsCubit>()..loadPosts();
    _repoSearchCubit = GetIt.I<RepoSearchCubit>();
    
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabController.index == 0) {
      _postsCubit.loadPosts();
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bug Hunt'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.article), text: 'Posts'),
            Tab(icon: Icon(Icons.search), text: 'Repo Search'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          BlocProvider.value(
            value: _postsCubit,
            child: const PostsPage(),
          ),
          BlocProvider.value(
            value: _repoSearchCubit,
            child: const RepoSearchPage(),
          ),
        ],
      ),
    );
  }
}
