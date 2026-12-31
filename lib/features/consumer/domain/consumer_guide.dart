import '../../rights/domain/basic_right.dart';

/// Simple-language consumer rights guide with official Indian references.
class ConsumerGuide {
  const ConsumerGuide({
    required this.id,
    required this.title,
    required this.summary,
    required this.keyPoints,
    required this.officialReferences,
  });

  final String id;
  final String title;
  final String summary;
  final List<String> keyPoints;
  final List<OfficialSource> officialReferences;
}
