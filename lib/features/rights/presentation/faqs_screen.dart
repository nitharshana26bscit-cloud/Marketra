import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/faqs_data.dart';
import '../domain/faq_item.dart';

/// Frequently Asked Questions section with topic category filters, concise
/// answers, and copyable links to relevant official Indian references.
class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen> {
  String _selectedCategory = 'All';

  List<String> get _categories {
    final unique = kLegalFaqs.map((f) => f.category).toSet().toList();
    return ['All', ...unique];
  }

  List<FaqItem> get _filteredFaqs {
    if (_selectedCategory == 'All') return kLegalFaqs;
    return kLegalFaqs
        .where((faq) => faq.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final faqs = _filteredFaqs;

    return Scaffold(
      appBar: AppBar(title: const Text('Frequently Asked Questions')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Filter by topic category for quick answers and official links.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((category) {
                final selected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    onSelected: (_) {
                      setState(() => _selectedCategory = category);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          ...faqs.map(
            (faq) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  title: Text(
                    faq.question,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      faq.category,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            faq.answer,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ActionChip(
                            avatar: Icon(
                              Icons.link_rounded,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                            label: Text(faq.reference.label),
                            tooltip: 'Copy ${faq.reference.url}',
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
      ),
    );
  }
}
