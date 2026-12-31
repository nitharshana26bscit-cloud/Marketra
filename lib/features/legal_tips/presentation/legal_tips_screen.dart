import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/l10n/tamil_content.dart';
import '../../../core/state/app_state.dart';
import '../../../shared/widgets/official_source_chip.dart';
import '../data/legal_tips_data.dart';
import '../domain/legal_tip.dart';

/// Dedicated Legal Tips section with short everyday awareness tips,
/// bookmark toggles, and links to supporting official Indian information.
class LegalTipsScreen extends StatelessWidget {
  const LegalTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(s.everydayLegalTips)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kLegalTips.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Text(
              'Practical everyday habits to protect your rights in India.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            );
          }

          final tip = kLegalTips[index - 1];
          return _LegalTipCard(tip: tip);
        },
      ),
    );
  }
}

class _LegalTipCard extends StatelessWidget {
  const _LegalTipCard({required this.tip});

  final LegalTip tip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final isSaved = appState.isTipSaved(tip.id);
    final source = tip.officialSource;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    tip.category,
                    style: TextStyle(
                      color: theme.colorScheme.secondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: isSaved ? 'Remove tip bookmark' : 'Bookmark tip',
                  icon: Icon(
                    isSaved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isSaved
                        ? theme.colorScheme.primary
                        : Colors.grey.shade600,
                  ),
                  onPressed: () {
                    appState.toggleSavedTip(tip.id);
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            isSaved
                                ? 'Removed tip from Bookmarks'
                                : 'Bookmarked tip',
                          ),
                        ),
                      );
                  },
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              TamilContent.tipTitle(tip.id, tip.title, appState.isTamil),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              tip.tip,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            if (source != null) ...[
              const SizedBox(height: 12),
              OfficialSourceChip(source: source),
            ],
          ],
        ),
      ),
    );
  }
}
