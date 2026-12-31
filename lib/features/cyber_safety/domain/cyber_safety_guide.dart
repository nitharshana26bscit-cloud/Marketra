import '../../rights/domain/basic_right.dart';

/// Practical online safety and cybercrime awareness guide for India.
class CyberSafetyGuide {
  const CyberSafetyGuide({
    required this.id,
    required this.title,
    required this.lawRef,
    required this.summary,
    required this.safetyTips,
    required this.officialSources,
  });

  final String id;
  final String title;
  final String lawRef;
  final String summary;
  final List<String> safetyTips;
  final List<OfficialSource> officialSources;
}
