import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/children_rights_data.dart';
import '../domain/child_right_guide.dart';

/// Dedicated Children's Rights section with basic legal awareness information
/// and official Indian government source links.
class ChildrenRightsScreen extends StatelessWidget {
  const ChildrenRightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Children's Rights")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kChildrenRightsGuides.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Card(
              color: const Color(0xFF0369A1).withValues(alpha: 0.08),
              child: ListTile(
                leading: const Icon(
                  Icons.child_care_rounded,
                  color: Color(0xFF0369A1),
                ),
                title: const Text(
                  'Childline India: 1098 (24×7)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  'Free emergency helpline & official Indian portals for children.',
                  style: theme.textTheme.bodySmall,
                ),
                trailing: IconButton(
                  tooltip: 'Copy 1098',
                  icon: const Icon(Icons.copy_rounded),
                  onPressed: () {
                    Clipboard.setData(const ClipboardData(text: '1098'));
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Copied 1098 to clipboard'),
                        ),
                      );
                  },
                ),
              ),
            );
          }

          final guide = kChildrenRightsGuides[index - 1];
          return _ChildRightCard(guide: guide);
        },
      ),
    );
  }
}

class _ChildRightCard extends StatelessWidget {
  const _ChildRightCard({required this.guide});

  final ChildRightGuide guide;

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
                color: const Color(0xFF0369A1),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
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
