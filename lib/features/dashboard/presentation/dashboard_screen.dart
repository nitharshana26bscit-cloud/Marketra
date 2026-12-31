import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/state/app_state.dart';
import '../../../shared/widgets/category_card.dart';
import '../../disputes/domain/dispute_record.dart';
import '../../rights/data/basic_rights_data.dart';
import '../../rights/data/legal_topics_data.dart';
import '../../rights/presentation/basic_rights_screen.dart';

/// Main dashboard displaying quick navigation, a live summary of the user's
/// marketplace dispute records, and all Indian legal awareness categories.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onNavigateTab,
  });

  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _SearchEntryBar(
          onTap: () => Navigator.pushNamed(context, AppRoutes.search),
        ),
        const SizedBox(height: 18),
        _DisputesSummaryCard(
          disputes: appState.disputes,
          onViewAll: () => onNavigateTab(3),
        ),
        const SizedBox(height: 18),
        Text(
          'Quick Navigation',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.45,
          children: [
            _QuickNavCard(
              title: 'Legal Topics',
              subtitle: '${kLegalCategories.length} categories',
              icon: Icons.menu_book_rounded,
              color: const Color(0xFF1E40AF),
              onTap: () => onNavigateTab(1),
            ),
            _QuickNavCard(
              title: 'Search',
              subtitle: 'Find laws & rights',
              icon: Icons.search_rounded,
              color: const Color(0xFF6D28D9),
              onTap: () => Navigator.pushNamed(context, AppRoutes.search),
            ),
            _QuickNavCard(
              title: 'Saved Items',
              subtitle: '${appState.savedCount} bookmarked',
              icon: Icons.bookmark_rounded,
              color: const Color(0xFFB45309),
              onTap: () => onNavigateTab(2),
            ),
            _QuickNavCard(
              title: 'Dispute Records',
              subtitle: '${appState.disputeCount} logged',
              icon: Icons.receipt_long_rounded,
              color: const Color(0xFF047857),
              onTap: () => onNavigateTab(3),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _HelplineBanner(
          onTap: () => Navigator.pushNamed(context, AppRoutes.helplines),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Basic Rights',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.basicRights),
              child: const Text('See all'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...kBasicRights.take(2).map(
              (right) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: BasicRightCard(right: right),
              ),
            ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF047857).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.shopping_bag_rounded,
                color: Color(0xFF047857),
              ),
            ),
            title: const Text(
              'Consumer Rights',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Customer protection, refunds, returns & complaints',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.pushNamed(context, AppRoutes.consumerRights),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFBE185D).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.shield_rounded,
                color: Color(0xFFBE185D),
              ),
            ),
            title: const Text(
              "Women's Rights",
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Domestic safety, POSH Act, arrest safeguards & official links',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.pushNamed(context, AppRoutes.womenRights),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF0369A1).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.child_care_rounded,
                color: Color(0xFF0369A1),
              ),
            ),
            title: const Text(
              "Children's Rights",
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'RTE education, child labour, POCSO & official links',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.pushNamed(context, AppRoutes.childrenRights),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF6D28D9).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.security_rounded,
                color: Color(0xFF6D28D9),
              ),
            ),
            title: const Text(
              'Cyber Safety',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Online safety tips, UPI scams & 1930 cybercrime reporting',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.pushNamed(context, AppRoutes.cyberSafety),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFB45309).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.traffic_rounded,
                color: Color(0xFFB45309),
              ),
            ),
            title: const Text(
              'Traffic Rules & Road Safety',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Helmets, seatbelts, e-Challan & Good Samaritan law',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.pushNamed(context, AppRoutes.trafficRules),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF0F766E).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.lightbulb_outline_rounded,
                color: Color(0xFF0F766E),
              ),
            ),
            title: const Text(
              'Legal Tips',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Short everyday awareness tips & supporting official links',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.pushNamed(context, AppRoutes.legalTips),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF1E40AF).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.fact_check_outlined,
                color: Color(0xFF1E40AF),
              ),
            ),
            title: const Text(
              'Complaint Guidance',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Simple 5-step guide for preparing & submitting a complaint',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () =>
                Navigator.pushNamed(context, AppRoutes.complaintGuidance),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF4338CA).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.help_outline_rounded,
                color: Color(0xFF4338CA),
              ),
            ),
            title: const Text(
              'FAQs',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Quick answers by topic category & official references',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.pushNamed(context, AppRoutes.faqs),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Legal Awareness Categories',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            TextButton(
              onPressed: () => onNavigateTab(1),
              child: const Text('Browse all'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: kLegalCategories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.08,
          ),
          itemBuilder: (context, index) {
            final category = kLegalCategories[index];
            return CategoryCard(
              category: category,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.topicList,
                  arguments: category,
                );
              },
            );
          },
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber.shade200),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline_rounded,
                color: Colors.amber.shade900,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  AppConstants.legalDisclaimer,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.amber.shade900,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DisputesSummaryCard extends StatelessWidget {
  const _DisputesSummaryCard({
    required this.disputes,
    required this.onViewAll,
  });

  final List<DisputeRecord> disputes;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final openCount =
        disputes.where((d) => d.status == DisputeStatus.open).length;
    final escalatedCount =
        disputes.where((d) => d.status == DisputeStatus.escalated).length;
    final resolvedCount =
        disputes.where((d) => d.status == DisputeStatus.resolved).length;
    final totalAmount = disputes.fold<int>(0, (sum, d) => sum + d.amountInr);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Marketplace Disputes Summary',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: onViewAll,
                  child: const Text('Manage'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _StatusMetric(
                  label: 'Open',
                  count: openCount,
                  color: DisputeStatus.open.color,
                ),
                const SizedBox(width: 8),
                _StatusMetric(
                  label: 'Escalated',
                  count: escalatedCount,
                  color: DisputeStatus.escalated.color,
                ),
                const SizedBox(width: 8),
                _StatusMetric(
                  label: 'Resolved',
                  count: resolvedCount,
                  color: DisputeStatus.resolved.color,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Total Logged: ${disputes.length} • Disputed Value: ₹$totalAmount',
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (disputes.isNotEmpty) ...[
              const Divider(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Latest: ${disputes.first.title}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: disputes.first.status.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      disputes.first.status.label,
                      style: TextStyle(
                        color: disputes.first.status.color,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusMetric extends StatelessWidget {
  const _StatusMetric({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchEntryBar extends StatelessWidget {
  const _SearchEntryBar({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(Icons.search_rounded, color: Colors.grey.shade600),
            const SizedBox(width: 10),
            Text(
              'Search rights, BNSS, RTI, cyber fraud...',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickNavCard extends StatelessWidget {
  const _QuickNavCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: color, size: 20),
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HelplineBanner extends StatelessWidget {
  const _HelplineBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: colorScheme.primary,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.phone_in_talk_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'India Legal Aid & Helplines',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      '112 Emergency • 1930 Cyber • 15100 NALSA',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white70,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
