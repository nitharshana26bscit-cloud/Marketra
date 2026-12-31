import '../../rights/domain/basic_right.dart';

/// A short everyday legal awareness tip with an optional official source link.
class LegalTip {
  const LegalTip({
    required this.id,
    required this.category,
    required this.title,
    required this.tip,
    this.officialSource,
  });

  final String id;
  final String category;
  final String title;
  final String tip;
  final OfficialSource? officialSource;
}
