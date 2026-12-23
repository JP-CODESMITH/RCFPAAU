import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/hymn.dart';

/// Contains the hymn library, loaded from the bundled RCCG Hymn & Solfa
/// dataset (`assets/data/hymns.json`).
class HymnLibrary {
  HymnLibrary._();

  static final List<Hymn> all = <Hymn>[];

  /// Loads the bundled hymn dataset. Called once before the app runs.
  static Future<void> load() async {
    if (all.isNotEmpty) return;
    final raw = await rootBundle.loadString('assets/data/hymns.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final list = json['hymns'] as List;
    all
      ..clear()
      ..addAll(list.map((h) => Hymn.fromJson(h as Map<String, dynamic>)));
  }

  static List<Hymn> byCategory(String category) =>
      all.where((h) => h.category == category).toList();

  static Hymn? byNumber(int num) {
    for (final h in all) {
      if (h.num == num) return h;
    }
    return null;
  }

  static List<String> get categories {
    final set = <String>{};
    for (final h in all) {
      if (h.category != null && h.category!.isNotEmpty) set.add(h.category!);
    }
    return set.toList()..sort();
  }

  /// Search by number, title, author, tune or lyrics.
  ///
  /// Results are ranked: an exact hymn-number match comes first, then title
  /// matches, then matches in author, tune or lyrics.
  static List<Hymn> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return all;
    final numQuery = int.tryParse(q);
    final exactNumber = <Hymn>[];
    final titleMatches = <Hymn>[];
    final otherMatches = <Hymn>[];
    for (final h in all) {
      if (numQuery != null && h.num == numQuery) {
        exactNumber.add(h);
      } else if (h.title.toLowerCase().contains(q)) {
        titleMatches.add(h);
      } else if ((h.author ?? '').toLowerCase().contains(q) ||
          (h.tune ?? '').toLowerCase().contains(q) ||
          (h.chorus ?? '').toLowerCase().contains(q) ||
          h.verses.any(
            (v) => v.lines.any((l) => l.toLowerCase().contains(q)),
          )) {
        otherMatches.add(h);
      }
    }
    return [...exactNumber, ...titleMatches, ...otherMatches];
  }
}
