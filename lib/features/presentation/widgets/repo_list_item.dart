import 'package:flutter/material.dart';
import '../../domain/entities/repo_entity.dart';

/// List item widget for displaying a GitHub repository
class RepoListItem extends StatelessWidget {
  final RepoEntity repo;
  final VoidCallback? onTap;

  const RepoListItem({
    super.key,
    required this.repo,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundImage: repo.avatarUrl != null 
              ? NetworkImage(repo.avatarUrl!) 
              : null,
          child: repo.avatarUrl == null 
              ? const Icon(Icons.code) 
              : null,
        ),
        title: Text(
          repo.fullName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (repo.description != null && repo.description!.isNotEmpty)
              Text(
                repo.description!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text('${repo.stargazersCount}'),
                if (repo.language != null) ...[
                  const SizedBox(width: 16),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: _getLanguageColor(repo.language!),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(repo.language!),
                ],
              ],
            ),
          ],
        ),
        isThreeLine: true,
      ),
    );
  }

  Color _getLanguageColor(String language) {
    final colors = {
      'Dart': Colors.blue,
      'JavaScript': Colors.yellow.shade700,
      'TypeScript': Colors.blue.shade800,
      'Python': Colors.blue.shade600,
      'Java': Colors.orange,
      'Kotlin': Colors.purple,
      'Swift': Colors.orange.shade800,
      'Go': Colors.cyan,
      'Rust': Colors.brown,
      'C++': Colors.pink,
      'C#': Colors.green,
      'Ruby': Colors.red,
      'PHP': Colors.indigo,
    };
    return colors[language] ?? Colors.grey;
  }
}
