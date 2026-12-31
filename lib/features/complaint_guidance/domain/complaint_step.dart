import '../../rights/domain/basic_right.dart';

/// A clear, numbered step for preparing and submitting a complaint in India.
class ComplaintStep {
  const ComplaintStep({
    required this.stepNumber,
    required this.title,
    required this.summary,
    required this.checklist,
    this.officialSource,
  });

  final int stepNumber;
  final String title;
  final String summary;
  final List<String> checklist;
  final OfficialSource? officialSource;
}
