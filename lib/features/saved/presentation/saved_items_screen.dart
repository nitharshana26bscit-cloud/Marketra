import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/l10n/tamil_content.dart';
import '../../../core/state/app_state.dart';

/// Displays bookmarked legal topics, legal tips, and official references
/// so users can easily revisit them.
class SavedItemsScreen extends StatelessWidget {
  const SavedItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final s = AppStrings.of(context);
    final savedTopics = appState.savedTopics;
    final savedTips = appState.savedTips;
    final savedReferences = appState.savedReferences;
    final totalCount = appState.savedCount;

    if (totalCount == 0) {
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
                s.noSavedItemsYet,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Tap the bookmark icon on any legal topic, tip, or official '
                'reference to save it here.',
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
          '${s.savedItems} ($totalCount)',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Revisit your bookmarked legal topics, tips, and official references.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
        if (savedTopics.isNotEmpty) ...[
          const SizedBox(height: 18),
          _SectionTitle(
            title: '${s.legalTopics} (${savedTopics.length})',
            icon: Icons.menu_book_rounded,
          ),
          const SizedBox(height: 8),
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
                    TamilContent.topicTitle(topic, s.isTamil),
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
        if (savedTips.isNotEmpty) ...[
          const SizedBox(height: 18),
          _SectionTitle(
            title: '${s.legalTips} (${savedTips.length})',
            icon: Icons.lightbulb_outline_rounded,
          ),
          const SizedBox(height: 8),
          ...savedTips.map(
            (tip) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  title: Text(
                    TamilContent.tipTitle(tip.id, tip.title, s.isTamil),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('${tip.category} • ${tip.tip}'),
                  ),
                  trailing: IconButton(
                    tooltip: 'Remove tip bookmark',
                    icon: Icon(
                      Icons.bookmark_remove_rounded,
                      color: theme.colorScheme.primary,
                    ),
                    onPressed: () => appState.toggleSavedTip(tip.id),
                  ),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.legalTips),
                ),
              ),
            ),
          ),
        ],
        if (savedReferences.isNotEmpty) ...[
          const SizedBox(height: 18),
          _SectionTitle(
            title: 'Official References (${savedReferences.length})',
            icon: Icons.link_rounded,
          ),
          const SizedBox(height: 8),
          ...savedReferences.map(
            (ref) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  title: Text(
                    ref.label,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(ref.url),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Copy ${ref.url}',
                        icon: const Icon(Icons.copy_rounded, size: 20),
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
                      ),
                      IconButton(
                        tooltip: 'Remove reference bookmark',
                        icon: Icon(
                          Icons.bookmark_remove_rounded,
                          color: theme.colorScheme.primary,
                        ),
                        onPressed: () => appState.toggleSavedReference(ref),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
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
