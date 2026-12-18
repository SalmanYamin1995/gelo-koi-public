import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../accounts/domain/account_models.dart';
import '../../settings/presentation/settings_providers.dart';
import 'debt_entry_sheet.dart';
import 'debts_providers.dart';

class PersonDetailScreen extends ConsumerWidget {
  const PersonDetailScreen({super.key, required this.personId});

  final String personId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashAsync = ref.watch(debtDashboardProvider);
    final entriesAsync = ref.watch(personDebtEntriesProvider(personId));
    final locale = ref.watch(numberFormatLocaleProvider);
    final datePattern = ref.watch(dateFormatPatternProvider);
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    final personSummary = dashAsync.valueOrNull?.people
        .where((p) => p.person.id == personId)
        .firstOrNull;
    final person = personSummary?.person;

    return Scaffold(
      appBar: AppBar(
        title: Text(person?.name ?? 'Person Ledger'),
        actions: [
          if (person != null)
            PopupMenuButton<String>(
              onSelected: (action) async {
                final repo = ref.read(debtRepositoryProvider);
                if (action == 'edit') {
                  await _showEditPersonDialog(context, ref, person.id,
                      person.name, person.phone, person.note);
                } else if (action == 'delete') {
                  final ok = await showConfirmDeleteDialog(
                    context,
                    title: 'Delete ${person.name}?',
                    message:
                        'If this person has debt or subscription records, they will be archived safely.',
                  );
                  if (!ok || !context.mounted) return;
                  final res = await repo.safeDeletePerson(person.id);
                  if (!context.mounted) return;
                  Navigator.of(context).pop();
                  showUndoSnackBar(
                    context,
                    message: res == SafeDeleteResult.archived
                        ? '${person.name} archived'
                        : '${person.name} deleted',
                    onUndo: () => repo.restorePerson(person.id),
                  );
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit Person')),
                PopupMenuItem(value: 'delete', child: Text('Delete / Archive')),
              ],
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            showDebtEntrySheet(context, preselectedPersonId: personId),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Entry'),
      ),
      body: entriesAsync.when(
        loading: () => const AsyncLoadingView(),
        error: (e, _) => AsyncErrorView(error: e),
        data: (entries) {
          final net = personSummary?.netOwedToMePaisa ?? 0;
          final netLabel = net > 0
              ? '${person?.name ?? 'They'} owe you ${MoneyFormatter.format(net, numberLocale: locale)}'
              : (net < 0
                  ? 'You owe ${person?.name ?? 'them'} ${MoneyFormatter.format(-net, numberLocale: locale)}'
                  : 'All settled');

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Net Position',
                        style: theme.textTheme.labelMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        netLabel,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: net > 0
                              ? semantic.income
                              : (net < 0
                                  ? semantic.expense
                                  : theme.colorScheme.onSurface),
                        ),
                      ),
                      if (person?.phone != null || person?.note != null) ...[
                        const SizedBox(height: 8),
                        if (person?.phone != null) Text('Phone: ${person!.phone}'),
                        if (person?.note != null) Text(person!.note!),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (entries.isEmpty)
                EmptyStateWidget(
                  icon: Icons.receipt_long_outlined,
                  title: 'No entries yet',
                  actionLabel: 'Add Entry',
                  onAction: () => showDebtEntrySheet(
                    context,
                    preselectedPersonId: personId,
                  ),
                )
              else
                for (final item in entries) ...[
                  Card(
                    child: ListTile(
                      onTap: () => showDebtEntrySheet(context, existing: item),
                      title: Text(
                        _entryTitle(item.entry.type),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        '${item.entry.affectsBalance ? item.account.name : 'History only'} • ${DateFormat(datePattern).format(item.entry.dateTimeUtc.toLocal())}${item.entry.note != null ? ' • ${item.entry.note}' : ''}',
                      ),
                      trailing: Text(
                        MoneyFormatter.format(
                          item.entry.amountPaisa,
                          numberLocale: locale,
                        ),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: (item.entry.type == AppConstants.debtCollected ||
                                  item.entry.type == AppConstants.debtBorrowed)
                              ? semantic.income
                              : semantic.expense,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
            ],
          );
        },
      ),
    );
  }

  String _entryTitle(String type) {
    switch (type) {
      case AppConstants.debtLent:
        return 'Lent (Money out)';
      case AppConstants.debtCollected:
        return 'Collected (Money in)';
      case AppConstants.debtBorrowed:
        return 'Borrowed (Money in)';
      case AppConstants.debtRepaid:
        return 'Repaid (Money out)';
      default:
        return type;
    }
  }

  Future<void> _showEditPersonDialog(
    BuildContext context,
    WidgetRef ref,
    String id,
    String name,
    String? phone,
    String? note,
  ) async {
    final nameCtrl = TextEditingController(text: name);
    final phoneCtrl = TextEditingController(text: phone ?? '');
    final noteCtrl = TextEditingController(text: note ?? '');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Person'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              decoration: const InputDecoration(labelText: 'Phone'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(labelText: 'Note'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              await ref.read(debtRepositoryProvider).updatePerson(
                    id: id,
                    name: nameCtrl.text,
                    phone: phoneCtrl.text,
                    note: noteCtrl.text,
                  );
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
