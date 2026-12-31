import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/state/app_state.dart';
import '../domain/dispute_record.dart';

/// Tracks marketplace and consumer disputes logged by the user.
class DisputesScreen extends StatelessWidget {
  const DisputesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final s = AppStrings.of(context);
    final disputes = appState.disputes;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.marketplaceDisputes,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    s.isTamil
                        ? '1915 நுகர்வோர் உதவி அல்லது E-Daakhil-க்கு பதிவுகளை வைத்திருங்கள்.'
                        : 'Keep records for 1915 Consumer Helpline or E-Daakhil.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.icon(
              onPressed: () => _showAddDisputeSheet(context),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: Text(s.add),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (disputes.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.receipt_long_rounded,
                    size: 44,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'No dispute records yet. Tap Add to log a consumer or marketplace issue.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          )
        else
          ...disputes.map(
            (record) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _DisputeCard(
                record: record,
                onCycleStatus: () => appState.cycleDisputeStatus(record.id),
                onDelete: () => appState.removeDispute(record.id),
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _showAddDisputeSheet(BuildContext context) async {
    final titleController = TextEditingController();
    final platformController = TextEditingController();
    final amountController = TextEditingController();
    final notesController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'New Dispute Record',
                    style: Theme.of(sheetContext).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Issue Title',
                      hintText: 'e.g. Defective Appliance Refund',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: platformController,
                    decoration: const InputDecoration(
                      labelText: 'Seller / Platform',
                      hintText: 'e.g. E-Commerce Seller',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Disputed Amount (INR)',
                      hintText: 'e.g. 1999',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: notesController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Notes / Reference ID',
                      hintText: 'Order ID, complaint date, etc.',
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;
                        final amount =
                            int.tryParse(amountController.text.trim()) ?? 0;
                        AppStateScope.of(context).addDispute(
                          title: titleController.text.trim(),
                          platform: platformController.text.trim(),
                          amountInr: amount,
                          notes: notesController.text.trim().isEmpty
                              ? 'Logged for consumer follow-up.'
                              : notesController.text.trim(),
                        );
                        Navigator.pop(sheetContext);
                      },
                      child: const Text('Save Record'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DisputeCard extends StatelessWidget {
  const _DisputeCard({
    required this.record,
    required this.onCycleStatus,
    required this.onDelete,
  });

  final DisputeRecord record;
  final VoidCallback onCycleStatus;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    record.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                InkWell(
                  onTap: onCycleStatus,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: record.status.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      record.status.label,
                      style: TextStyle(
                        color: record.status.color,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${record.platform} • ₹${record.amountInr} • ${record.dateLabel}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(record.notes, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: onCycleStatus,
                  child: Text(AppStrings.of(context).updateStatus),
                ),
                IconButton(
                  tooltip: 'Delete record',
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.grey.shade600,
                    size: 20,
                  ),
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
