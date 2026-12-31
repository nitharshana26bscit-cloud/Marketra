/// An official Indian government or statutory portal reference.
class OfficialSource {
  const OfficialSource({
    required this.label,
    required this.url,
  });

  final String label;
  final String url;
}

/// A short, plain-language citizen right with official Indian sources.
class BasicRight {
  const BasicRight({
    required this.id,
    required this.title,
    required this.lawRef,
    required this.explanation,
    required this.sources,
  });

  final String id;
  final String title;
  final String lawRef;
  final String explanation;
  final List<OfficialSource> sources;
}
