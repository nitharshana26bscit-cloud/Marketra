import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/traffic_rules_data.dart';
import '../domain/traffic_rule_guide.dart';

/// Dedicated Traffic Rules & Road Safety section with basic Indian road
/// safety information and official government source links.
class TrafficRulesScreen extends StatelessWidget {
  const TrafficRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Traffic Rules & Road Safety')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kTrafficRulesGuides.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Card(
              color: const Color(0xFFB45309).withValues(alpha: 0.08),
              child: ListTile(
                leading: const Icon(
                  Icons.traffic_rounded,
                  color: Color(0xFFB45309),
                ),
                title: const Text(
                  'Highway Helpline: 1033 • Emergency: 112',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  'Basic Indian road safety rules & official transport portals.',
                  style: theme.textTheme.bodySmall,
                ),
                trailing: IconButton(
                  tooltip: 'Copy 1033',
                  icon: const Icon(Icons.copy_rounded),
                  onPressed: () {
                    Clipboard.setData(const ClipboardData(text: '1033'));
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Copied 1033 to clipboard'),
                        ),
                      );
                  },
                ),
              ),
            );
          }

          final guide = kTrafficRulesGuides[index - 1];
          return _TrafficRuleCard(guide: guide);
        },
      ),
    );
  }
}

class _TrafficRuleCard extends StatelessWidget {
  const _TrafficRuleCard({required this.guide});

  final TrafficRuleGuide guide;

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
            const SizedBox(height: 4),
            Text(
              guide.lawRef,
              style: theme.textTheme.labelMedium?.copyWith(
                color: const Color(0xFFB45309),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              guide.summary,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 10),
            ...guide.safetyPoints.map(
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
              children: guide.officialSources.map((source) {
                return ActionChip(
                  avatar: Icon(
                    Icons.link_rounded,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  label: Text(source.label),
                  tooltip: 'Copy ${source.url}',
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: source.url));
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        SnackBar(
                          content: Text('Copied official link: ${source.url}'),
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
