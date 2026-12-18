import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/icon_catalog.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../categories/presentation/categories_providers.dart';
import '../../debts/domain/debt_models.dart';
import '../../debts/presentation/debt_entry_sheet.dart';
import '../../debts/presentation/debts_providers.dart';
import '../../settings/presentation/settings_providers.dart';
import '../domain/transaction_models.dart';
import 'transaction_form_sheet.dart';
import 'transactions_providers.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(transactionFilterProvider);
    final ledgerAsync = ref.watch(filteredLedgerEntriesProvider);
    final accounts = ref.watch(accountsWithBalancesProvider).valueOrNull ?? [];
    final categories = ref.watch(allCategoriesProvider).valueOrNull ?? [];
    final locale = ref.watch(numberFormatLocaleProvider);
    final datePattern = ref.watch(dateFormatPatternProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        actions: [
          if (filter.hasActiveFilters)
            TextButton(
              onPressed: () {
                _searchCtrl.clear();
                ref.read(transactionFilterProvider.notifier).state =
                    const TransactionFilter();
              },
              child: const Text('Clear'),
            ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'tx_fab',
        onPressed: () => showTransactionFormSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add'),
      ),
      body: Column(
        children: [
          // Material 3 SearchBar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SearchBar(
              controller: _searchCtrl,
              hintText: 'Search description, category, location...',
              leading: const Icon(Icons.search_rounded),
              trailing: [
                if (filter.searchQuery.isNotEmpty)
                  IconButton(
                    tooltip: 'Clear search',
                    onPressed: () {
                      _searchCtrl.clear();
                      ref.read(transactionFilterProvider.notifier).state =
                          filter.copyWith(searchQuery: '');
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
              ],
              onChanged: (v) {
                ref.read(transactionFilterProvider.notifier).state =
                    filter.copyWith(searchQuery: v);
              },
            ),
          ),

          // Filter chips row
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                // Type filter
                FilterChip(
                  selected: filter.type == AppConstants.txExpense,
                  label: const Text('Expense'),
                  onSelected: (s) {
                    ref.read(transactionFilterProvider.notifier).state =
                        filter.copyWith(
                      type: () => s ? AppConstants.txExpense : null,
                    );
                  },
                ),
                const SizedBox(width: 6),
                FilterChip(
                  selected: filter.type == AppConstants.txIncome,
                  label: const Text('Income'),
                  onSelected: (s) {
                    ref.read(transactionFilterProvider.notifier).state =
                        filter.copyWith(
                      type: () => s ? AppConstants.txIncome : null,
                    );
                  },
                ),
                const SizedBox(width: 6),
                FilterChip(
                  selected: filter.type == AppConstants.txTransfer,
                  label: const Text('Transfer'),
                  onSelected: (s) {
                    ref.read(transactionFilterProvider.notifier).state =
                        filter.copyWith(
                      type: () => s ? AppConstants.txTransfer : null,
                    );
                  },
                ),
                const SizedBox(width: 6),
                FilterChip(
                  selected: filter.type == AppConstants.txDebt,
                  label: const Text('Debt'),
                  onSelected: (s) {
                    ref.read(transactionFilterProvider.notifier).state =
                        filter.copyWith(
                      type: () => s ? AppConstants.txDebt : null,
                    );
                  },
                ),
                const SizedBox(width: 8),
                // Account dropdown chip
                PopupMenuButton<String?>(
                  onSelected: (accId) {
                    ref.read(transactionFilterProvider.notifier).state =
                        filter.copyWith(accountId: () => accId);
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: null, child: Text('All Accounts')),
                    for (final a in accounts)
                      PopupMenuItem(
                        value: a.account.id,
                        child: Text(a.account.name),
                      ),
                  ],
                  child: Chip(
                    avatar: const Icon(Icons.account_balance_wallet_outlined,
                        size: 16),
                    label: Text(
                      filter.accountId == null
                          ? 'Account'
                          : accounts
                                  .where((a) => a.account.id == filter.accountId)
                                  .map((a) => a.account.name)
                                  .firstOrNull ??
                              'Account',
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                // Category dropdown chip
                PopupMenuButton<String?>(
                  onSelected: (catId) {
                    ref.read(transactionFilterProvider.notifier).state =
                        filter.copyWith(categoryId: () => catId);
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: null,
                      child: Text('All Categories'),
                    ),
                    for (final c in categories)
                      PopupMenuItem(value: c.id, child: Text(c.name)),
                  ],
                  child: Chip(
                    avatar: const Icon(Icons.category_outlined, size: 16),
                    label: Text(
                      filter.categoryId == null
                          ? 'Category'
                          : categories
                                  .where((c) => c.id == filter.categoryId)
                                  .map((c) => c.name)
                                  .firstOrNull ??
                              'Category',
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),
          Expanded(
            child: ledgerAsync.when(
              loading: () => const AsyncLoadingView(),
              error: (e, _) => AsyncErrorView(error: e),
              data: (items) {
                if (items.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.receipt_long_outlined,
                    title: filter.hasActiveFilters
                        ? 'No matching transactions'
                        : 'No transactions yet',
                    subtitle: filter.hasActiveFilters
                        ? 'Try clearing or adjusting your filters.'
                        : 'Tap + Add to record your first expense, income, or transfer.',
                    actionLabel:
                        filter.hasActiveFilters ? 'Clear Filters' : 'Add Now',
                    onAction: () {
                      if (filter.hasActiveFilters) {
                        _searchCtrl.clear();
                        ref.read(transactionFilterProvider.notifier).state =
                            const TransactionFilter();
                      } else {
                        showTransactionFormSheet(context);
                      }
                    },
                  );
                }

                // Group by local calendar day
                final grouped = <DateTime, List<LedgerEntry>>{};
                for (final item in items) {
                  final day = AppDateUtils.toLocalDay(item.dateTimeUtc);
                  grouped.putIfAbsent(day, () => []).add(item);
                }
                final days = grouped.keys.toList()
                  ..sort((a, b) => b.compareTo(a));

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                  itemCount: days.length,
                  itemBuilder: (context, dayIndex) {
                    final day = days[dayIndex];
                    final dayItems = grouped[day]!;
                    var dayIncome = 0;
                    var dayExpense = 0;
                    for (final item in dayItems) {
                      if (item is TransactionLedgerEntry) {
                        final tx = item.detail.transaction;
                        if (tx.type == AppConstants.txIncome) {
                          dayIncome += tx.amountPaisa;
                        } else if (tx.type == AppConstants.txExpense) {
                          dayExpense += tx.amountPaisa;
                        }
                      }
                    }
                    final dayNet = dayIncome - dayExpense;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              Text(
                                _dayHeader(day, datePattern),
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const Spacer(),
                              Text(
                                MoneyFormatter.format(
                                  dayNet,
                                  numberLocale: locale,
                                  showSign: true,
                                ),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: dayNet >= 0
                                          ? context.semanticColors.income
                                          : context.semanticColors.expense,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Card(
                          child: Column(
                            children: [
                              for (var i = 0; i < dayItems.length; i++) ...[
                                switch (dayItems[i]) {
                                  TransactionLedgerEntry(detail: final txDetail) =>
                                    _TransactionTile(
                                      detail: txDetail,
                                      locale: locale,
                                      onTap: () => showTransactionFormSheet(
                                        context,
                                        existing: txDetail,
                                      ),
                                      onDelete: () async {
                                        final ok =
                                            await showConfirmDeleteDialog(
                                          context,
                                          title: 'Delete transaction?',
                                          message:
                                              'Account balances will update automatically.',
                                        );
                                        if (!ok || !context.mounted) return;
                                        final repo = ref.read(
                                            transactionRepositoryProvider);
                                        final id = txDetail.transaction.id;
                                        await repo.softDeleteTransaction(id);
                                        if (!context.mounted) return;
                                        showUndoSnackBar(
                                          context,
                                          message: 'Transaction deleted',
                                          onUndo: () =>
                                              repo.restoreTransaction(id),
                                        );
                                      },
                                    ),
                                  DebtLedgerEntry(detail: final debtDetail) =>
                                    _DebtTransactionTile(
                                      detail: debtDetail,
                                      locale: locale,
                                      onTap: () => showDebtEntrySheet(
                                        context,
                                        existing: debtDetail,
                                      ),
                                      onDelete: () async {
                                        final ok =
                                            await showConfirmDeleteDialog(
                                          context,
                                          title: 'Delete debt entry?',
                                          message:
                                              'Account balance and person net balance will update automatically.',
                                        );
                                        if (!ok || !context.mounted) return;
                                        final repo =
                                            ref.read(debtRepositoryProvider);
                                        final id = debtDetail.entry.id;
                                        await repo.softDeleteDebtEntry(id);
                                        if (!context.mounted) return;
                                        showUndoSnackBar(
                                          context,
                                          message: 'Debt entry deleted',
                                          onUndo: () =>
                                              repo.restoreDebtEntry(id),
                                        );
                                      },
                                    ),
                                },
                                if (i < dayItems.length - 1)
                                  const Divider(height: 1, indent: 68),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _dayHeader(DateTime day, String pattern) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (day == today) return 'Today • ${DateFormat(pattern).format(day)}';
    if (day == DateTime(today.year, today.month, today.day - 1)) {
      return 'Yesterday • ${DateFormat(pattern).format(day)}';
    }
    return DateFormat('EEE, $pattern').format(day);
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({
    required this.detail,
    required this.locale,
    required this.onTap,
    required this.onDelete,
  });

  final TransactionDetail detail;
  final String locale;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = context.semanticColors;
    final tx = detail.transaction;
    final isTransfer = tx.type == AppConstants.txTransfer;
    final isIncome = tx.type == AppConstants.txIncome;

    final color = isTransfer
        ? semantic.transfer
        : (isIncome ? semantic.income : semantic.expense);
    final badgeAccent = isTransfer
        ? semantic.transfer
        : AppTheme.adaptiveAccent(
            Color(detail.category?.colorHex ?? color.toARGB32()),
            theme.brightness,
          );

    final title = isTransfer
        ? '${detail.account.name} → ${detail.toAccount?.name ?? ''}'
        : (detail.category?.name ??
            (tx.isAdjustment ? 'Balance Adjustment' : 'Transaction'));

    final subtitleParts = <String>[];
    if (!isTransfer) subtitleParts.add(detail.account.name);
    if (isTransfer && tx.feePaisa > 0) {
      subtitleParts.add(
        'Charge: ${MoneyFormatter.format(tx.feePaisa, numberLocale: locale)}',
      );
    }
    if (detail.fromLocation != null && detail.toLocation != null) {
      subtitleParts.add(
        '${detail.fromLocation!.name} → ${detail.toLocation!.name}',
      );
    }
    if (detail.transportMethod != null) {
      subtitleParts.add(detail.transportMethod!.name);
    }
    if (tx.description.isNotEmpty) {
      subtitleParts.add(tx.description);
    }

    final amountStr = MoneyFormatter.format(
      isIncome ? tx.amountPaisa : (isTransfer ? tx.amountPaisa : -tx.amountPaisa),
      numberLocale: locale,
      showSign: !isTransfer,
    );

    return ListTile(
      onTap: onTap,
      onLongPress: onDelete,
      leading: CircleAvatar(
        backgroundColor: badgeAccent.withValues(alpha: 0.16),
        child: Icon(
          isTransfer
              ? Icons.swap_horiz_rounded
              : IconCatalog.fromKey(detail.category?.icon ?? 'category'),
          color: badgeAccent,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        subtitleParts.join(' • '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            amountStr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 15,
            ),
          ),
          Text(
            DateFormat('h:mm a').format(tx.dateTimeUtc.toLocal()),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _DebtTransactionTile extends StatelessWidget {
  const _DebtTransactionTile({
    required this.detail,
    required this.locale,
    required this.onTap,
    required this.onDelete,
  });

  final DebtEntryDetail detail;
  final String locale;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final color = detail.isInflow ? semantic.income : semantic.expense;
    final entry = detail.entry;

    final subtitleParts = <String>[
      detail.account.name,
      'Debt',
      if (entry.note != null && entry.note!.isNotEmpty) entry.note!,
    ];

    final amountStr = MoneyFormatter.format(
      detail.signedAmountPaisa,
      numberLocale: locale,
      showSign: true,
    );

    return ListTile(
      onTap: onTap,
      onLongPress: onDelete,
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.16),
        child: Icon(
          Icons.people_outline_rounded,
          color: color,
          size: 20,
        ),
      ),
      title: Text(
        detail.displayTitle,
        style: const TextStyle(fontWeight: FontWeight.w600),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        subtitleParts.join(' • '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            amountStr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 15,
            ),
          ),
          Text(
            DateFormat('h:mm a').format(entry.dateTimeUtc.toLocal()),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}
