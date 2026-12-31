import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/app_strings.dart';
import '../data/complaint_guidance_data.dart';
import '../domain/complaint_step.dart';

/// Dedicated Complaint Guidance section with easy-to-follow steps for
/// preparing and submitting a complaint in India.
class ComplaintGuidanceScreen extends StatelessWidget {
  const ComplaintGuidanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.of(context).complaintGuidance)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kComplaintSteps.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Follow these 5 simple steps to prepare and submit a clear complaint.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  color: theme.colorScheme.primary.withValues(alpha: 0.08),
                  child: ListTile(
                    leading: Icon(
                      Icons.shopping_bag_rounded,
                      color: theme.colorScheme.primary,
                    ),
                    title: const Text(
                      'India Consumer Complaint Guide',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Official 1915 / E-Daakhil steps & when processes vary',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.consumerComplaintGuide,
                    ),
                  ),
                ),
              ],
            );
          }

          final step = kComplaintSteps[index - 1];
          return _ComplaintStepCard(step: step);
        },
      ),
    );
  }
}

class _ComplaintStepCard extends StatelessWidget {
  const _ComplaintStepCard({required this.step});

  final ComplaintStep step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final source = step.officialSource;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: theme.colorScheme.primary,
                  child: Text(
                    '${step.stepNumber}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    step.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              step.summary,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 10),
            ...step.checklist.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item,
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
            if (source != null) ...[
              const SizedBox(height: 10),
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
