import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/state/app_state.dart';
import '../../disputes/domain/dispute_record.dart';
import '../data/faqs_data.dart';
import '../data/legal_topics_data.dart';
import '../domain/faq_item.dart';
import '../domain/legal_topic.dart';

/// Unified search screen across Indian legal topics, FAQs, and user
/// marketplace dispute records, with grouped results and a clear empty state.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  static const List<String> _suggestedQueries = [
    'FIR',
    'RTI',
    'Refund',
    'UPI',
    'Consumer',
    'Good Samaritan',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _controller.clear();
    setState(() => _query = '');
  }

  List<LegalTopic> _filterTopics(String trimmed) {
    final all = kLegalCategories.expand((c) => c.topics).toList();
    if (trimmed.isEmpty) return all;

    return all
        .where(
          (topic) =>
              topic.title.toLowerCase().contains(trimmed) ||
              topic.statuteRef.toLowerCase().contains(trimmed) ||
              topic.jurisdiction.toLowerCase().contains(trimmed) ||
              topic.summary.toLowerCase().contains(trimmed),
        )
        .toList();
  }

  List<FaqItem> _filterFaqs(String trimmed) {
    if (trimmed.isEmpty) return kLegalFaqs;

    return kLegalFaqs
        .where(
          (faq) =>
              faq.question.toLowerCase().contains(trimmed) ||
              faq.answer.toLowerCase().contains(trimmed) ||
              faq.category.toLowerCase().contains(trimmed),
        )
        .toList();
  }

  List<DisputeRecord> _filterDisputes(
    List<DisputeRecord> disputes,
    String trimmed,
  ) {
    if (trimmed.isEmpty) return disputes;

    return disputes
        .where(
          (record) =>
              record.title.toLowerCase().contains(trimmed) ||
              record.platform.toLowerCase().contains(trimmed) ||
              record.notes.toLowerCase().contains(trimmed) ||
              record.status.label.toLowerCase().contains(trimmed),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final trimmed = _query.trim().toLowerCase();

    final topicResults = _filterTopics(trimmed);
    final faqResults = _filterFaqs(trimmed);
    final disputeResults = _filterDisputes(appState.disputes, trimmed);

    final totalCount =
        topicResults.length + faqResults.length + disputeResults.length;

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.of(context).search)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search legal topics, FAQs, or dispute records...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: _clearSearch,
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: _suggestedQueries.map((chip) {
              return ActionChip(
                label: Text(chip),
                onPressed: () {
                  _controller.text = chip;
                  setState(() => _query = chip);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          if (totalCount == 0)
            _EmptySearchState(
              query: _query.trim(),
              onClear: _clearSearch,
            )
          else ...[
            Text(
              trimmed.isEmpty
                  ? 'Browse All ($totalCount)'
                  : 'Search Results ($totalCount)',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            if (topicResults.isNotEmpty) ...[
              const SizedBox(height: 14),
              _SectionHeader(
                title: 'Legal Topics (${topicResults.length})',
                icon: Icons.menu_book_rounded,
              ),
              const SizedBox(height: 8),
              ...topicResults.map(
                (topic) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      title: Text(
                        topic.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(topic.statuteRef),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.topicDetail,
                          arguments: topic,
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
            if (faqResults.isNotEmpty) ...[
              const SizedBox(height: 14),
              _SectionHeader(
                title: 'FAQs (${faqResults.length})',
                icon: Icons.help_outline_rounded,
              ),
              const SizedBox(height: 8),
              ...faqResults.map(
                (faq) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      title: Text(
                        faq.question,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      subtitle: Text(
                        faq.category,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                faq.answer,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ActionChip(
                                avatar: Icon(
                                  Icons.link_rounded,
                                  size: 16,
                                  color: theme.colorScheme.primary,
                                ),
                                label: Text(faq.reference.label),
                                onPressed: () {
                                  Clipboard.setData(
                                    ClipboardData(text: faq.reference.url),
                                  );
                                  ScaffoldMessenger.of(context)
                                    ..clearSnackBars()
                                    ..showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Copied official link: ${faq.reference.url}',
                                        ),
                                      ),
                                    );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            if (disputeResults.isNotEmpty) ...[
              const SizedBox(height: 14),
              _SectionHeader(
                title: 'Dispute Records (${disputeResults.length})',
                icon: Icons.receipt_long_rounded,
              ),
              const SizedBox(height: 8),
              ...disputeResults.map(
                (record) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      title: Text(
                        record.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        '${record.platform} • ₹${record.amountInr} • ${record.notes}',
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: record.status.color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          record.status.label,
                          style: TextStyle(
                            color: record.status.color,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}

class _EmptySearchState extends StatelessWidget {
  const _EmptySearchState({
    required this.query,
    required this.onClear,
  });

  final String query;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 48,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            Text(
              'No results found for "$query"',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'No legal topics, FAQs, or dispute records matched your search. '
              'Try another keyword like FIR, RTI, Refund, or UPI.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Clear Search'),
            ),
          ],
        ),
      ),
    );
  }
}
