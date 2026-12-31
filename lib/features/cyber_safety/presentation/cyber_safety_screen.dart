import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../shared/widgets/official_source_chip.dart';
import '../data/cyber_safety_data.dart';
import '../domain/cyber_safety_guide.dart';

/// Dedicated Cyber Safety section with practical online safety tips
/// and general cybercrime awareness in India.
class CyberSafetyScreen extends StatelessWidget {
  const CyberSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.of(context).cyberSafety)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kCyberSafetyGuides.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Card(
              color: const Color(0xFF6D28D9).withValues(alpha: 0.08),
              child: ListTile(
                leading: const Icon(
                  Icons.security_rounded,
                  color: Color(0xFF6D28D9),
                ),
                title: const Text(
                  'Cyber Crime Helpline: 1930 (24×7)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  'Practical online safety tips & cybercrime reporting.',
                  style: theme.textTheme.bodySmall,
                ),
                trailing: IconButton(
                  tooltip: 'Copy 1930',
                  icon: const Icon(Icons.copy_rounded),
                  onPressed: () {
                    Clipboard.setData(const ClipboardData(text: '1930'));
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Copied 1930 to clipboard'),
                        ),
                      );
                  },
                ),
              ),
            );
          }

          final guide = kCyberSafetyGuides[index - 1];
          return _CyberSafetyCard(guide: guide);
        },
      ),
    );
  }
}

class _CyberSafetyCard extends StatelessWidget {
  const _CyberSafetyCard({required this.guide});

  final CyberSafetyGuide guide;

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
                color: const Color(0xFF6D28D9),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              guide.summary,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 10),
            ...guide.safetyTips.map(
              (tip) => Padding(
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
                        tip,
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
              children: guide.officialSources
                  .map((source) => OfficialSourceChip(source: source))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
