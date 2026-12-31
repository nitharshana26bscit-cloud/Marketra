import '../../rights/domain/basic_right.dart';

/// Basic legal awareness guide for women's rights in India with official sources.
class WomenRightGuide {
  const WomenRightGuide({
    required this.id,
    required this.title,
    required this.lawRef,
    required this.summary,
    required this.keyPoints,
    required this.officialSources,
  });

  final String id;
  final String title;
  final String lawRef;
  final String summary;
  final List<String> keyPoints;
  final List<OfficialSource> officialSources;
}
