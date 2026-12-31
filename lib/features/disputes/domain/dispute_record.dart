import 'package:material_ui/material_ui.dart';

/// Current resolution status of a marketplace dispute record.
enum DisputeStatus {
  open('Open', Color(0xFFB45309)),
  escalated('Escalated', Color(0xFF991B1B)),
  resolved('Resolved', Color(0xFF047857));

  const DisputeStatus(this.label, this.color);

  final String label;
  final Color color;
}

/// Represents a user's logged marketplace or consumer dispute in India.
class DisputeRecord {
  const DisputeRecord({
    required this.id,
    required this.title,
    required this.platform,
    required this.amountInr,
    required this.dateLabel,
    required this.status,
    required this.notes,
  });

  final String id;
  final String title;
  final String platform;
  final int amountInr;
  final String dateLabel;
  final DisputeStatus status;
  final String notes;

  DisputeRecord copyWith({
    DisputeStatus? status,
  }) {
    return DisputeRecord(
      id: id,
      title: title,
      platform: platform,
      amountInr: amountInr,
      dateLabel: dateLabel,
      status: status ?? this.status,
      notes: notes,
    );
  }
}
