import 'package:flutter/material.dart';

import '../data/hymns_data.dart';
import 'hymn_detail_screen.dart';

/// Browse the hymn book by category.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cats = HymnLibrary.categories;
    final selected = _selected;

    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: selected == null
          ? ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cats.length,
              itemBuilder: (context, i) {
                final c = cats[i];
                final count = HymnLibrary.byCategory(c).length;
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Icon(
                        Icons.auto_stories,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    title: Text(c),
                    subtitle: Text('$count hymn${count == 1 ? '' : 's'}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => setState(() => _selected = c),
                  ),
                );
              },
            )
          : _CategoryView(
              category: selected,
              onBack: () => setState(() => _selected = null),
            ),
    );
  }
}

class _CategoryView extends StatelessWidget {
  final String category;
  final VoidCallback onBack;

  const _CategoryView({required this.category, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hymns = HymnLibrary.byCategory(category);
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: hymns.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, i) {
        final h = hymns[i];
        return ListTile(
          leading: CircleAvatar(
            radius: 16,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Text(
              '${h.num}',
              style: theme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          title: Text(h.title),
          subtitle: Text(
            h.meter ?? h.firstLine,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => HymnDetailScreen(hymn: h)),
          ),
        );
      },
    );
  }
}