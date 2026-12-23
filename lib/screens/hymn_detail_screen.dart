import 'package:flutter/material.dart';

import '../models/hymn.dart';

class HymnDetailScreen extends StatelessWidget {
  final Hymn hymn;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;

  const HymnDetailScreen({
    super.key,
    required this.hymn,
    this.onNext,
    this.onPrevious,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Hymn ${hymn.num}'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            tooltip: 'Favourite',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Saved "${hymn.title}" to favourites')),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          Text(
            hymn.title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          if (hymn.subtitle.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              hymn.subtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          if (hymn.bibleRef != null) ...[
            const SizedBox(height: 8),
            Text(
              hymn.bibleRef!,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          const Divider(height: 36),
          for (final (i, verse) in hymn.verses.indexed) ...[
            _StanzaBlock(number: i + 1, verse: verse),
            const SizedBox(height: 18),
          ],
          if (hymn.chorus != null) ...[
            _ChorusBlock(text: hymn.chorus!, qualifier: hymn.chorusQualifier),
            const SizedBox(height: 18),
          ],
          if (hymn.history != null) ...[
            const Divider(height: 12),
            const SizedBox(height: 6),
            Text(
              'About this hymn',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              hymn.history!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (hymn.tune != null) ...[
            _InfoChip(icon: Icons.music_note, label: 'Tune: ${hymn.tune!}'),
          ],
          if (hymn.author != null) ...[
            const SizedBox(height: 8),
            _InfoChip(
              icon: Icons.person_outline,
              label: 'Author: ${hymn.author!}',
            ),
          ],
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (onPrevious != null)
                OutlinedButton.icon(
                  onPressed: onPrevious,
                  icon: const Icon(Icons.chevron_left),
                  label: const Text('Previous'),
                )
              else
                const SizedBox(width: 120),
              if (onNext != null)
                OutlinedButton.icon(
                  onPressed: onNext,
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.chevron_right),
                  label: const Text('Next'),
                )
              else
                const SizedBox(width: 120),
            ],
          ),
        ],
      ),
    );
  }
}

class _StanzaBlock extends StatelessWidget {
  final int number;
  final Verse verse;
  const _StanzaBlock({required this.number, required this.verse});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            verse.qualifier != null && verse.qualifier!.isNotEmpty
                ? '$number. (${verse.qualifier})'
                : '$number.',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          for (final line in verse.lines)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 1.5),
              child: Text(
                line,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
              ),
            ),
        ],
      ),
    );
  }
}

class _ChorusBlock extends StatelessWidget {
  final String text;
  final String? qualifier;
  const _ChorusBlock({required this.text, this.qualifier});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lines = text.split('\n');
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            qualifier != null && qualifier!.isNotEmpty
                ? 'Chorus ($qualifier)'
                : 'Chorus',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 1.5),
              child: Text(
                line,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
              ),
            ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ),
      ],
    );
  }
}
