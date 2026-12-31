import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/tamil_content.dart';
import '../../../core/state/app_state.dart';
import '../domain/legal_topic.dart';

/// Displays all legal awareness guides within a selected [LegalCategory].
class TopicListScreen extends StatelessWidget {
  const TopicListScreen({super.key, required this.category});

  final LegalCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isTamil = AppStateScope.of(context).isTamil;

    return Scaffold(
      appBar: AppBar(title: Text(TamilContent.categoryTitle(category, isTamil))),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: category.topics.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                TamilContent.categorySubtitle(category, isTamil),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }

          final topic = category.topics[index - 1];
          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              title: Text(
                TamilContent.topicTitle(topic, isTamil),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      topic.statuteRef,
                      style: TextStyle(color: category.accentColor),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Jurisdiction: ${topic.jurisdiction}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.topicDetail,
                  arguments: topic,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
