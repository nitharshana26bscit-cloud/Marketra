import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../data/legal_topics_data.dart';
import '../domain/legal_topic.dart';

/// Dedicated search screen across all Indian legal awareness guides.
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
    'Consumer',
    'UPI',
    'Arrest',
    'POSH',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<LegalTopic> get _results {
    final trimmed = _query.trim().toLowerCase();
    final all = kLegalCategories.expand((c) => c.topics).toList();
    if (trimmed.isEmpty) return all;

    return all
        .where(
          (topic) =>
              topic.title.toLowerCase().contains(trimmed) ||
              topic.statuteRef.toLowerCase().contains(trimmed) ||
              topic.summary.toLowerCase().contains(trimmed),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = _results;

    return Scaffold(
      appBar: AppBar(title: const Text('Search Legal Guides')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search rights, BNSS, RTI, cyber fraud...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _controller.clear();
                        setState(() => _query = '');
                      },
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
          Text(
            _query.trim().isEmpty
                ? 'All Legal Guides (${results.length})'
                : 'Search Results (${results.length})',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          if (results.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'No matching legal guides found for "$_query".',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            )
          else
            ...results.map(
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
      ),
    );
  }
}
