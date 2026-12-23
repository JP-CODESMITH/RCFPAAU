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
  static List<Hymn> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return all;
    final numQuery = int.tryParse(q);
    return all.where((h) {
      if (numQuery != null && h.num == numQuery) return true;
      if (h.title.toLowerCase().contains(q)) return true;
      if ((h.author ?? '').toLowerCase().contains(q)) return true;
      if ((h.tune ?? '').toLowerCase().contains(q)) return true;
      for (final v in h.verses) {
        for (final l in v.lines) {
          if (l.toLowerCase().contains(q)) return true;
        }
      }
      if ((h.chorus ?? '').toLowerCase().contains(q)) return true;
      return false;
    }).toList();
  }
}
