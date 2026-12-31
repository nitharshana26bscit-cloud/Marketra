import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/state/app_state.dart';

/// Displays legal guides bookmarked by the user for quick offline reference.
class SavedItemsScreen extends StatelessWidget {
  const SavedItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final savedTopics = appState.savedTopics;

    if (savedTopics.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.bookmark_border_rounded,
                size: 56,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 12),
              Text(
                'No Saved Items Yet',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Tap the bookmark icon on any legal guide to save it here.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Saved Items (${savedTopics.length})',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Your bookmarked legal rights and action guides.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 14),
        ...savedTopics.map(
          (topic) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                title: Text(
                  topic.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(topic.statuteRef),
                ),
                trailing: IconButton(
                  tooltip: 'Remove from saved',
                  icon: Icon(
                    Icons.bookmark_remove_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  onPressed: () => appState.toggleSavedTopic(topic.id),
                ),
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
    );
  }
}
