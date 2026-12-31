import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/basic_rights_data.dart';
import '../domain/basic_right.dart';

/// Displays short, plain-language basic rights in India with official
/// government source links.
class BasicRightsScreen extends StatelessWidget {
  const BasicRightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Basic Rights in India')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kBasicRights.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Text(
              'Short, plain-language explanations backed by official Indian portals.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            );
          }

          final right = kBasicRights[index - 1];
          return BasicRightCard(right: right);
        },
      ),
    );
  }
}

/// Reusable card displaying a [BasicRight] and its official Indian source links.
class BasicRightCard extends StatelessWidget {
  const BasicRightCard({
    super.key,
    required this.right,
  });

  final BasicRight right;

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
              right.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              right.lawRef,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              right.explanation,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: right.sources.map((source) {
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
