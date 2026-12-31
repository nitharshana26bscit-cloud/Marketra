import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/legal_tips_data.dart';
import '../domain/legal_tip.dart';

/// Dedicated Legal Tips section with short everyday awareness tips and
/// links to supporting official Indian information where available.
class LegalTipsScreen extends StatelessWidget {
  const LegalTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Everyday Legal Tips')),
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
    final source = tip.officialSource;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
            const SizedBox(height: 10),
            Text(
              tip.title,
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
              ActionChip(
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
              ),
            ],
          ],
        ),
      ),
    );
  }
}
