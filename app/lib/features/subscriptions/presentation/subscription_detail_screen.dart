import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/icon_catalog.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/amount_text_field.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../settings/presentation/settings_providers.dart';
import '../data/subscription_repository.dart';
import '../domain/subscription_calculator.dart';
import '../domain/subscription_models.dart';
import 'subscription_form_screen.dart';
import 'subscriptions_providers.dart';

class SubscriptionDetailScreen extends ConsumerWidget {
  const SubscriptionDetailScreen({super.key, required this.subscriptionId});

  final String subscriptionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashAsync = ref.watch(subscriptionDashboardProvider);
    final locale = ref.watch(numberFormatLocaleProvider);
    final datePattern = ref.watch(dateFormatPatternProvider);
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    return dashAsync.when(
      loading: () => const Scaffold(body: AsyncLoadingView()),
      error: (e, _) => Scaffold(body: AsyncErrorView(error: e)),
      data: (dash) {
        final summary = dash.subscriptions
            .where((s) => s.subscription.id == subscriptionId)
            .firstOrNull;
        if (summary == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Subscription')),
            body: const EmptyStateWidget(
              icon: Icons.subscriptions_outlined,
              title: 'Subscription not found',
            ),
          );
        }

        final sub = summary.subscription;
        return Scaffold(
          appBar: AppBar(
            title: Text(sub.name),
            actions: [
              IconButton(
                tooltip: 'Change Price',
                onPressed: () => _showPriceChangeDialog(context, ref, summary),
                icon: const Icon(Icons.price_change_outlined),
              ),
              IconButton(
                tooltip: 'Edit',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => SubscriptionFormScreen(existing: summary),
                    ),
                  );
                },
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: 'Delete',
                onPressed: () async {
                  final ok = await showConfirmDeleteDialog(
                    context,
                    title: 'Delete ${sub.name}?',
                    message:
                        'Soft-deletes this subscription. Linked past transactions remain intact.',
                  );
                  if (!ok || !context.mounted) return;
                  final repo = ref.read(subscriptionRepositoryProvider);
                  await repo.softDeleteSubscription(sub.id);
                  if (!context.mounted) return;
                  Navigator.of(context).pop();
                  showUndoSnackBar(
                    context,
                    message: '${sub.name} deleted',
                    onUndo: () => repo.restoreSubscription(sub.id),
                  );
                },
                icon: const Icon(Icons.delete_outline_rounded),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppTheme.adaptiveAccent(
                          Color(sub.colorHex),
                          theme.brightness,
                        ).withValues(alpha: 0.16),
                        child: Icon(
                          IconCatalog.fromKey(sub.icon),
                          color: AppTheme.adaptiveAccent(
                            Color(sub.colorHex),
                            theme.brightness,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${MoneyFormatter.format(sub.totalAmountPaisa, numberLocale: locale)} / month',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              summary.isOwnedByMe &&
                                      summary.myMonthlyNetCostPaisa < 0
                                  ? 'Net profit: +${MoneyFormatter.format(-summary.myMonthlyNetCostPaisa, numberLocale: locale)} • Day ${sub.billingDay} • ${sub.status.toUpperCase()}'
                                  : 'My share: ${MoneyFormatter.format(summary.myMonthlySharePaisa, numberLocale: locale)} • Day ${sub.billingDay} • ${sub.status.toUpperCase()}',
                              style: theme.textTheme.bodySmall,
                            ),
                            if (summary.isOwnedByMe &&
                                summary.monthlySurplusPaisa > 0)
                              Text(
                                'Members total: ${MoneyFormatter.format(summary.totalMembersSharePaisa, numberLocale: locale)} • Extra: +${MoneyFormatter.format(summary.monthlySurplusPaisa, numberLocale: locale)}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: semantic.income,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            Text(
                              summary.isOwnedByMe
                                  ? 'Owner: Me'
                                  : 'Owner: ${summary.ownerPerson?.name ?? 'Other'}',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Billing Cycles',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              for (final cycleDetail in summary.cycles) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                DateFormat('MMMM yyyy').format(
                                  DateTime(
                                    cycleDetail.cycle.cycleYear,
                                    cycleDetail.cycle.cycleMonth,
                                  ),
                                ),
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            if (cycleDetail.isOverdue)
                              Chip(
                                visualDensity: VisualDensity.compact,
                                side: BorderSide.none,
                                backgroundColor:
                                    theme.colorScheme.errorContainer,
                                label: Text(
                                  'Overdue',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onErrorContainer,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        Text(
                          'Due: ${DateFormat(datePattern).format(cycleDetail.cycle.dueDateUtc.toLocal())} • Total: ${MoneyFormatter.format(cycleDetail.cycle.totalAmountPaisa, numberLocale: locale)}${summary.isOwnedByMe && cycleDetail.surplusPaisa > 0 ? ' • Extra: +${MoneyFormatter.format(cycleDetail.surplusPaisa, numberLocale: locale)}' : ''}',
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        if (summary.isOwnedByMe)
                          CheckboxListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            value: cycleDetail.cycle.providerPaid,
                            title: const Text('Paid provider (full amount)'),
                            subtitle: cycleDetail.cycle.providerPaidAtUtc != null
                                ? Text(
                                    'Paid ${DateFormat(datePattern).format(cycleDetail.cycle.providerPaidAtUtc!.toLocal())}',
                                  )
                                : null,
                            onChanged: (val) async {
                              if (val == null) return;
                              if (val) {
                                final accId = await _pickAccount(
                                  context,
                                  ref,
                                  sub.defaultAccountId,
                                  title: 'Pay provider from account',
                                );
                                if (accId == null) return;
                                await ref
                                    .read(subscriptionRepositoryProvider)
                                    .setProviderPaid(
                                      cycleId: cycleDetail.cycle.id,
                                      paid: true,
                                      accountId: accId == '_none' ? null : accId,
                                      createTransaction: accId != '_none',
                                    );
                              } else {
                                await ref
                                    .read(subscriptionRepositoryProvider)
                                    .setProviderPaid(
                                      cycleId: cycleDetail.cycle.id,
                                      paid: false,
                                    );
                              }
                            },
                          ),
                        const Divider(height: 12),
                        for (final cm in cycleDetail.members)
                          CheckboxListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            value: cm.cycleMember.isPaid,
                            title: Text(cm.displayName),
                            subtitle: Text(
                              '${MoneyFormatter.format(cm.cycleMember.sharePaisa, numberLocale: locale)}${cm.cycleMember.paidAtUtc != null ? ' • Paid ${DateFormat(datePattern).format(cm.cycleMember.paidAtUtc!.toLocal())}' : ''}',
                            ),
                            onChanged: (val) async {
                              if (val == null) return;
                              if (val) {
                                final needsAccount =
                                    (cm.cycleMember.isMe && !summary.isOwnedByMe) ||
                                        (!cm.cycleMember.isMe &&
                                            summary.isOwnedByMe);
                                String? accId;
                                if (needsAccount) {
                                  accId = await _pickAccount(
                                    context,
                                    ref,
                                    sub.defaultAccountId,
                                    title: cm.cycleMember.isMe
                                        ? 'Record my share expense from'
                                        : 'Record reimbursement into',
                                  );
                                  if (accId == null) return;
                                }
                                await ref
                                    .read(subscriptionRepositoryProvider)
                                    .setCycleMemberPaid(
                                      cycleMemberId: cm.cycleMember.id,
                                      paid: true,
                                      accountId:
                                          (accId == null || accId == '_none')
                                              ? null
                                              : accId,
                                      createTransaction:
                                          accId != null && accId != '_none',
                                    );
                              } else {
                                await ref
                                    .read(subscriptionRepositoryProvider)
                                    .setCycleMemberPaid(
                                      cycleMemberId: cm.cycleMember.id,
                                      paid: false,
                                    );
                              }
                            },
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              if (summary.priceHistory.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Price History',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Card(
                  child: Column(
                    children: [
                      for (final h in summary.priceHistory)
                        ListTile(
                          dense: true,
                          title: Text(
                            MoneyFormatter.format(
                              h.amountPaisa,
                              numberLocale: locale,
                            ),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            'Effective ${DateFormat('MMM yyyy').format(DateTime(h.effectiveYear, h.effectiveMonth))}${h.note != null ? ' • ${h.note}' : ''}',
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<String?> _pickAccount(
    BuildContext context,
    WidgetRef ref,
    String? defaultAccountId, {
    required String title,
  }) async {
    final accounts = ref.read(accountsWithBalancesProvider).valueOrNull ?? [];
    return showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(title),
        children: [
          for (final a in accounts)
            SimpleDialogOption(
              onPressed: () => Navigator.of(ctx).pop(a.account.id),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(IconCatalog.fromKey(a.account.icon), size: 20),
                    const SizedBox(width: 10),
                    Text(a.account.name),
                  ],
                ),
              ),
            ),
          const Divider(),
          SimpleDialogOption(
            onPressed: () => Navigator.of(ctx).pop('_none'),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: Text('Mark paid without creating transaction'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPriceChangeDialog(
    BuildContext context,
    WidgetRef ref,
    SubscriptionSummary summary,
  ) async {
    final priceCtrl = TextEditingController(
      text: MoneyFormatter.toInputString(summary.subscription.totalAmountPaisa),
    );
    final noteCtrl = TextEditingController();
    final now = DateTime.now();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Update Monthly Price'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Applies to future billing cycles only. Past cycles remain unchanged.',
            ),
            const SizedBox(height: 12),
            AmountTextField(
              controller: priceCtrl,
              label: 'New monthly price',
            ),
            const SizedBox(height: 10),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(labelText: 'Note (optional)'),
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
              final newTotal = MoneyFormatter.parseToPaisa(priceCtrl.text);
              if (newTotal == null || newTotal <= 0) return;
              final oldShares =
                  summary.members.map((m) => m.member.sharePaisa).toList();
              final scaled = SubscriptionCalculator.scaleSharesForNewPrice(
                oldShares: oldShares,
                oldTotalPaisa: summary.subscription.totalAmountPaisa,
                newTotalPaisa: newTotal,
              );
              final updatedMembers = [
                for (var i = 0; i < summary.members.length; i++)
                  MemberInput(
                    isMe: summary.members[i].member.isMe,
                    personId: summary.members[i].member.personId,
                    sharePaisa: scaled[i],
                    splitMode: summary.members[i].member.splitMode,
                  ),
              ];
              final nextMonth = DateTime(now.year, now.month + 1, 1);
              await ref
                  .read(subscriptionRepositoryProvider)
                  .recordPriceChange(
                    subscriptionId: summary.subscription.id,
                    newTotalAmountPaisa: newTotal,
                    effectiveYear: nextMonth.year,
                    effectiveMonth: nextMonth.month,
                    updatedMembers: updatedMembers,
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
