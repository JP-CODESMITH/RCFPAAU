/// A single hymn record from the RCCG Hymn & Solfa dataset
/// (com.rccghymnandsolfa.song), which stores hymns in a bundled SQLite DB.
class Hymn {
  final int num;
  final String title;
  final String? author;
  final String? category;
  final String? bibleRef;
  final String? meter;
  final String? tune;
  final String? musicSheet;
  final String? history;
  final List<Verse> verses;
  final String? chorus;
  final String? chorusQualifier;

  const Hymn({
    required this.num,
    required this.title,
    this.author,
    this.category,
    this.bibleRef,
    this.meter,
    this.tune,
    this.musicSheet,
    this.history,
    required this.verses,
    this.chorus,
    this.chorusQualifier,
  });

  factory Hymn.fromJson(Map<String, dynamic> j) {
    final verses = <Verse>[];
    if (j['verses'] is List) {
      for (final v in j['verses'] as List) {
        if (v is Map<String, dynamic>) {
          verses.add(Verse.fromJson(v));
        }
      }
    }
    final chorus = (j['chorus'] as String?)?.trim();
    return Hymn(
      num: (j['num'] as int?) ?? 0,
      title: (j['title'] as String?) ?? '',      author: _nz(j['author']),
      category: _nz(j['category']),
      bibleRef: _nz(j['bibleRef']),
      meter: _nz(j['meter']),
      tune: _nz(j['tune']),
      musicSheet: _nz(j['musicSheet']),
      history: _nz(j['history']),
      verses: verses,
      chorus: chorus == null || chorus.isEmpty ? null : chorus,
      chorusQualifier: _nz(j['chorusQualifier']),
    );
  }

  static String? _nz(dynamic v) {
    if (v == null) return null;
    final s = v.toString().trim();
    return s.isEmpty ? null : s;
  }

  /// First line of the first verse, used as a fallback subtitle.
  String get firstLine =>
      verses.isNotEmpty && verses.first.lines.isNotEmpty
          ? verses.first.lines.first
          : '';

  /// Meter and author, e.g. "L.M.  ·  Charles Wesley".
  String get subtitle {
    final parts = <String>[
      if (meter != null && meter!.isNotEmpty) meter!,
      if (author != null && author!.isNotEmpty) author!,
    ];
    return parts.join('  ·  ');
  }
}

/// A verse of a hymn; [qualifier] marks special verses (e.g. "solo", "ff").
class Verse {
  final String? qualifier;
  final List<String> lines;

  const Verse({this.qualifier, required this.lines});

  factory Verse.fromJson(Map<String, dynamic> j) {
    final q = (j['qualifier'] as String?)?.trim();
    final lines = <String>[];
    if (j['lines'] is List) {
      for (final l in j['lines'] as List) {
        final s = l.toString().trim();
        if (s.isNotEmpty) lines.add(s);
      }
    }
    return Verse(
      qualifier: q == null || q.isEmpty ? null : q,
      lines: lines,
    );
  }
}