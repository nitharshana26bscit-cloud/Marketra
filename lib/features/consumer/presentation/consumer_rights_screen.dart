import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../data/consumer_rights_data.dart';
import '../domain/consumer_guide.dart';

/// Dedicated Consumer Rights section covering customer protection, refunds,
/// returns, and complaints with official Indian references.
class ConsumerRightsScreen extends StatelessWidget {
  const ConsumerRightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Consumer Rights')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kConsumerGuides.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              children: [
                Card(
                  color: theme.colorScheme.primary.withValues(alpha: 0.08),
                  child: ListTile(
                    leading: Icon(
                      Icons.support_agent_rounded,
                      color: theme.colorScheme.primary,
                    ),
                    title: const Text(
                      'National Consumer Helpline: 1915',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Simple guidance on protection, refunds, returns & complaints.',
                    ),
                    trailing: IconButton(
                      tooltip: 'Copy 1915',
                      icon: const Icon(Icons.copy_rounded),
                      onPressed: () {
                        Clipboard.setData(const ClipboardData(text: '1915'));
                        ScaffoldMessenger.of(context)
                          ..clearSnackBars()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text('Copied 1915 to clipboard'),
                            ),
                          );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.fact_check_rounded,
                      color: theme.colorScheme.secondary,
                    ),
                    title: const Text(
                      'Step-by-Step: File a Consumer Complaint',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Official portals, commission slabs & when steps vary',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.consumerComplaintGuide,
                    ),
                  ),
                ),
              ],
            );
          }

          final guide = kConsumerGuides[index - 1];
          return _ConsumerGuideCard(guide: guide);
        },
      ),
    );
  }
}

class _ConsumerGuideCard extends StatelessWidget {
  const _ConsumerGuideCard({required this.guide});

  final ConsumerGuide guide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              guide.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              guide.summary,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 10),
            ...guide.keyPoints.map(
              (point) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '•  ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: Text(
                        point,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade800,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: guide.officialReferences.map((ref) {
                return ActionChip(
                  avatar: Icon(
                    Icons.link_rounded,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  label: Text(ref.label),
                  tooltip: 'Copy ${ref.url}',
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: ref.url));
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        SnackBar(
                          content: Text('Copied official link: ${ref.url}'),
                        ),
                      );
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
