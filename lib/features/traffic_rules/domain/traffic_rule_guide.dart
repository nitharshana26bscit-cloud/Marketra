import '../../rights/domain/basic_right.dart';

/// Basic Indian traffic rules and road safety guide with official sources.
class TrafficRuleGuide {
  const TrafficRuleGuide({
    required this.id,
    required this.title,
    required this.lawRef,
    required this.summary,
    required this.safetyPoints,
    required this.officialSources,
  });

  final String id;
  final String title;
  final String lawRef;
  final String summary;
  final List<String> safetyPoints;
  final List<OfficialSource> officialSources;
}
