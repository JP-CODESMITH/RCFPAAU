import 'package:flutter/material.dart';

import '../data/hymns_data.dart';
import '../models/hymn.dart';
import 'hymn_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  List<Hymn> get _results => HymnLibrary.search(_query);

  void _open(int index) {
    final list = _results;
    final hymn = list[index];
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HymnDetailScreen(
          hymn: hymn,
          onPrevious: index > 0 ? () => _jump(list, index - 1) : null,
          onNext: index < list.length - 1 ? () => _jump(list, index + 1) : null,
        ),
      ),
    );
  }

  void _jump(List<Hymn> list, int index) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => HymnDetailScreen(
          hymn: list[index],
          onPrevious: index > 0 ? () => _jump(list, index - 1) : null,
          onNext: index < list.length - 1 ? () => _jump(list, index + 1) : null,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: const Text('RCFPAAU')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: TextField(
              controller: _search,
              onChanged: (v) => setState(() => _query = v),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Search hymns by number or title',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _search.clear();
                          setState(() => _query = '');
                        },
                      ),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          if (_query.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${results.length} result${results.length == 1 ? '' : 's'}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Text(
                      _query.isEmpty ? 'No hymns yet' : 'No hymns found',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, i) {
                      final h = results[i];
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
                        subtitle: h.firstLine.isNotEmpty
                            ? Text(
                                h.firstLine,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                              )
                            : null,
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _open(i),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
