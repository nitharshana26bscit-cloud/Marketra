import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../features/rights/domain/basic_right.dart';

/// Interactive chip for an [OfficialSource] that copies its URL on tap
/// and lets the user bookmark/unbookmark the reference.
class OfficialSourceChip extends StatelessWidget {
  const OfficialSourceChip({
    super.key,
    required this.source,
  });

  final OfficialSource source;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final isSaved = appState.isReferenceSaved(source.url);

    return InputChip(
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
      deleteIcon: Icon(
        isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
        size: 18,
        color: isSaved ? theme.colorScheme.primary : Colors.grey.shade600,
      ),
      deleteButtonTooltipMessage:
          isSaved ? 'Remove reference bookmark' : 'Bookmark reference',
      onDeleted: () {
        appState.toggleSavedReference(source);
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                isSaved
                    ? 'Removed reference bookmark'
                    : 'Bookmarked ${source.label}',
              ),
            ),
          );
      },
    );
  }
}
