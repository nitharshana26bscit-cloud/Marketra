import 'basic_right.dart';

/// Frequently asked legal awareness question with a concise answer,
/// topic category, and relevant official reference link.
class FaqItem {
  const FaqItem({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
    required this.reference,
  });

  final String id;
  final String category;
  final String question;
  final String answer;
  final OfficialSource reference;
}
