import 'package:material_ui/material_ui.dart';

/// A high-level legal awareness category in India.
class LegalCategory {
  const LegalCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.topics,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final List<LegalTopic> topics;
}

/// An individual legal awareness guide under a [LegalCategory].
class LegalTopic {
  const LegalTopic({
    required this.id,
    required this.title,
    required this.statuteRef,
    required this.summary,
    required this.keyRights,
    required this.actionSteps,
    this.helplineNumber,
  });

  final String id;
  final String title;
  final String statuteRef;
  final String summary;
  final List<String> keyRights;
  final List<String> actionSteps;
  final String? helplineNumber;
}
