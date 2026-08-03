/// A single hymn record, mirroring the data model used by the original
/// RCFPAAU (React Native) app: number, title, author, meter, tune, category,
/// scripture reference and the verses / chorus.
class Hymn {
  final int num;
  final String title;
  final String? author;
  final String? meter;
  final String? tune;
  final String? category;
  final String? scripture;
  final List<Stanza> stanzas;

  const Hymn({
    required this.num,
    required this.title,
    this.author,
    this.meter,
    this.tune,
    this.category,
    this.scripture,
    required this.stanzas,
  });

  /// First line of the first stanza, used as a fallback subtitle.
  String get firstLine =>
      stanzas.isNotEmpty ? (stanzas.first.lines.isNotEmpty ? stanzas.first.lines.first : '') : '';

  String get subtitle {
    final parts = <String>[
      if (meter != null && meter!.isNotEmpty) meter!,
      if (author != null && author!.isNotEmpty) author!,
    ];
    return parts.join('  ·  ');
  }
}

/// A stanza of a hymn; [isChorus] marks the repeating chorus.
class Stanza {
  final List<String> lines;
  final bool isChorus;

  const Stanza(this.lines, {this.isChorus = false});
}