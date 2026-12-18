import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/icon_catalog.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../accounts/presentation/balance_adjustment_sheet.dart';
import '../../debts/presentation/debt_entry_sheet.dart';
import '../../debts/presentation/debts_providers.dart';
import '../../settings/presentation/settings_providers.dart';
import '../../transactions/domain/transaction_models.dart';
import '../../transactions/presentation/transaction_form_sheet.dart';
import '../../transactions/presentation/transactions_providers.dart';
import '../domain/daily_overview_models.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  HomePeriodMode _mode = HomePeriodMode.week;
  DateTime _anchorLocal = DateTime.now();

  void _shiftPeriod(int delta) {
    setState(() {
      switch (_mode) {
        case HomePeriodMode.day:
          _anchorLocal = DateTime(
            _anchorLocal.year,
            _anchorLocal.month,
            _anchorLocal.day + delta,
          );
        case HomePeriodMode.week:
          _anchorLocal = DateTime(
            _anchorLocal.year,
            _anchorLocal.month,
            _anchorLocal.day + (delta * 7),
          );
        case HomePeriodMode.month:
          _anchorLocal = DateTime(
            _anchorLocal.year,
            _anchorLocal.month + delta,
            1,
          );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final accountsAsync = ref.watch(accountsWithBalancesProvider);
    final txAsync = ref.watch(allTransactionsProvider);
    final debtsAsync = ref.watch(allDebtEntriesProvider);
    final locale = ref.watch(numberFormatLocaleProvider);
    final datePattern = ref.watch(dateFormatPatternProvider);
    final weekStart = ref.watch(weekStartDayProvider);
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    final (startLocal, endExclusiveLocal) = switch (_mode) {
      HomePeriodMode.day => (
          DateTime(_anchorLocal.year, _anchorLocal.month, _anchorLocal.day),
          DateTime(_anchorLocal.year, _anchorLocal.month, _anchorLocal.day + 1),
        ),
      HomePeriodMode.week => AppDateUtils.weekRangeLocal(
          _anchorLocal,
          weekStartDay: weekStart,
        ),
      HomePeriodMode.month =>
        AppDateUtils.monthRangeLocal(_anchorLocal.year, _anchorLocal.month),
    };

    final periodLabel = switch (_mode) {
      HomePeriodMode.day => DateFormat('EEE, $datePattern').format(startLocal),
      HomePeriodMode.week =>
        '${DateFormat('dd MMM').format(startLocal)} – ${DateFormat('dd MMM').format(endExclusiveLocal.subtract(const Duration(days: 1)))}',
      HomePeriodMode.month => DateFormat('MMMM yyyy').format(startLocal),
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Accounts',
            onPressed: () => context.push('/accounts'),
            icon: const Icon(Icons.account_balance_wallet_outlined),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'home_fab',
        onPressed: () => showTransactionFormSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Quick Add'),
      ),
      body: accountsAsync.when(
        loading: () => const AsyncLoadingView(),
        error: (e, _) => AsyncErrorView(error: e),
        data: (accounts) {
          final totalBalance =
              accounts.fold<int>(0, (s, a) => s + a.balancePaisa);
          final allTxs = txAsync.valueOrNull ?? const [];
          final allDebts = debtsAsync.valueOrNull ?? const [];

          final dailySummaries = DailyOverviewBuilder.build(
            accounts: accounts,
            allTransactions: allTxs,
            allDebts: allDebts,
            startLocal: startLocal,
            endExclusiveLocal: endExclusiveLocal,
          );

          final periodIncome =
              dailySummaries.fold<int>(0, (s, d) => s + d.incomePaisa);
          final periodExpense =
              dailySummaries.fold<int>(0, (s, d) => s + d.expensePaisa);
          final periodNet = periodIncome - periodExpense;

          return GestureDetector(
            onHorizontalDragEnd: (details) {
              final v = details.primaryVelocity ?? 0;
              if (v > 250) {
                _shiftPeriod(-1);
              } else if (v < -250) {
                _shiftPeriod(1);
              }
            },
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              children: [
                // Total Balance Hero Card (M3 tonal blue with subtle violet depth)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.primaryContainer,
                        Color.lerp(
                          theme.colorScheme.primaryContainer,
                          theme.colorScheme.tertiaryContainer,
                          0.55,
                        )!,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: theme.colorScheme.tertiary.withValues(alpha: 0.22),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Balance',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer
                              .withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        MoneyFormatter.format(
                          totalBalance,
                          numberLocale: locale,
                        ),
                        style: theme.textTheme.headlineLarge?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _HeroPill(
                            label: 'Income',
                            value: MoneyFormatter.format(
                              periodIncome,
                              numberLocale: locale,
                            ),
                            icon: Icons.arrow_downward_rounded,
                            color: theme.colorScheme.onPrimaryContainer,
                            accentColor: semantic.income,
                          ),
                          const SizedBox(width: 20),
                          _HeroPill(
                            label: 'Expense',
                            value: MoneyFormatter.format(
                              periodExpense,
                              numberLocale: locale,
                            ),
                            icon: Icons.arrow_upward_rounded,
                            color: theme.colorScheme.onPrimaryContainer,
                            accentColor: semantic.expense,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Account balance cards (Cash, bKash, Bank, + custom)
                SizedBox(
                  height: 98,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: accounts.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final item = accounts[index];
                      final accent = AppTheme.adaptiveAccent(
                        Color(item.account.colorHex),
                        theme.brightness,
                      );
                      return SizedBox(
                        width: 148,
                        child: Card(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () =>
                                showBalanceAdjustmentSheet(context, item),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        IconCatalog.fromKey(item.account.icon),
                                        size: 18,
                                        color: accent,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          item.account.name,
                                          style: theme.textTheme.labelLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    MoneyFormatter.format(
                                      item.balancePaisa,
                                      numberLocale: locale,
                                    ),
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // Day / Week / Month switcher
                SegmentedButton<HomePeriodMode>(
                  segments: const [
                    ButtonSegment(value: HomePeriodMode.day, label: Text('Day')),
                    ButtonSegment(
                      value: HomePeriodMode.week,
                      label: Text('Week'),
                    ),
                    ButtonSegment(
                      value: HomePeriodMode.month,
                      label: Text('Month'),
                    ),
                  ],
                  selected: {_mode},
                  onSelectionChanged: (s) => setState(() => _mode = s.first),
                ),

                const SizedBox(height: 10),

                // Period navigation bar (also swipeable)
                Row(
                  children: [
                    IconButton(
                      onPressed: () => _shiftPeriod(-1),
                      icon: const Icon(Icons.chevron_left_rounded),
                    ),
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => setState(() => _anchorLocal = DateTime.now()),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            children: [
                              Text(
                                periodLabel,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Net: ${MoneyFormatter.format(periodNet, numberLocale: locale, showSign: true)}',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: periodNet >= 0
                                      ? semantic.income
                                      : semantic.expense,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => _shiftPeriod(1),
                      icon: const Icon(Icons.chevron_right_rounded),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Daily overview cards
                for (final day in dailySummaries)
                  if (_mode == HomePeriodMode.day || day.hasActivity)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _DailyOverviewCard(
                        summary: day,
                        locale: locale,
                        datePattern: datePattern,
                        initiallyExpanded: _mode == HomePeriodMode.day,
                      ),
                    ),

                if (dailySummaries.every((d) => !d.hasActivity))
                  EmptyStateWidget(
                    icon: Icons.today_rounded,
                    title: 'No activity in this period',
                    subtitle:
                        'Swipe left/right to browse dates or tap Quick Add.',
                    actionLabel: 'Add Transaction',
                    onAction: () => showTransactionFormSheet(context),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.accentColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: accentColor),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: color.withValues(alpha: 0.78),
              ),
            ),
            Text(
              value,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DailyOverviewCard extends StatelessWidget {
  const _DailyOverviewCard({
    required this.summary,
    required this.locale,
    required this.datePattern,
    required this.initiallyExpanded,
  });

  final DailyOverviewSummary summary;
  final String locale;
  final String datePattern;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = context.semanticColors;
    final net = summary.netChangePaisa;
    final netColor = net >= 0 ? semantic.income : semantic.expense;

    return Card(
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        shape: const Border(),
        collapsedShape: const Border(),
        title: Row(
          children: [
            Expanded(
              child: Text(
                DateFormat('EEE, $datePattern').format(summary.localDay),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              MoneyFormatter.format(net, numberLocale: locale, showSign: true),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: netColor,
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              Text(
                'In ${MoneyFormatter.format(summary.incomePaisa, numberLocale: locale)}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: semantic.income,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Out ${MoneyFormatter.format(summary.expensePaisa, numberLocale: locale)}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: semantic.expense,
                ),
              ),
              const Spacer(),
              Text(
                'Close: ${MoneyFormatter.format(summary.closingBalancePaisa, numberLocale: locale)}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        children: [
          if (summary.accountDeltas.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Per-Account Net Change',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final d in summary.accountDeltas)
                        Chip(
                          visualDensity: VisualDensity.compact,
                          avatar: CircleAvatar(
                            radius: 6,
                            backgroundColor: AppTheme.adaptiveAccent(
                              Color(d.colorHex),
                              theme.brightness,
                            ),
                          ),
                          label: Text(
                            '${d.accountName}: ${MoneyFormatter.format(d.netDeltaPaisa, numberLocale: locale, showSign: true)}',
                            style: theme.textTheme.labelSmall,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          if (summary.transactions.isNotEmpty ||
              summary.debtEntries.isNotEmpty) ...[
            const Divider(height: 1),
            for (final entry in mergeAndFilterLedgerEntries(
              transactions: summary.transactions,
              debtEntries: summary.debtEntries,
            ))
              switch (entry) {
                TransactionLedgerEntry(detail: final tx) => ListTile(
                    dense: true,
                    onTap: () => showTransactionFormSheet(context, existing: tx),
                    title: Text(
                      tx.transaction.type == AppConstants.txTransfer
                          ? '${tx.account.name} → ${tx.toAccount?.name ?? ''}'
                          : (tx.category?.name ?? 'Transaction'),
                    ),
                    subtitle: () {
                      final parts = <String>[
                        if (tx.transaction.type == AppConstants.txTransfer &&
                            tx.transaction.feePaisa > 0)
                          'Charge: ${MoneyFormatter.format(tx.transaction.feePaisa, numberLocale: locale)}',
                        if (tx.transaction.description.isNotEmpty)
                          tx.transaction.description,
                      ];
                      if (parts.isEmpty) return null;
                      return Text(
                        parts.join(' • '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      );
                    }(),
                    trailing: Text(
                      MoneyFormatter.format(
                        tx.transaction.type == AppConstants.txIncome
                            ? tx.transaction.amountPaisa
                            : (tx.transaction.type == AppConstants.txTransfer
                                ? tx.transaction.amountPaisa
                                : -tx.transaction.amountPaisa),
                        numberLocale: locale,
                        showSign: tx.transaction.type != AppConstants.txTransfer,
                      ),
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: tx.transaction.type == AppConstants.txIncome
                            ? semantic.income
                            : (tx.transaction.type == AppConstants.txTransfer
                                ? semantic.transfer
                                : semantic.expense),
                      ),
                    ),
                  ),
                DebtLedgerEntry(detail: final debt) => ListTile(
                    dense: true,
                    onTap: () => showDebtEntrySheet(context, existing: debt),
                    title: Text(debt.displayTitle),
                    subtitle: Text(
                      debt.entry.note != null && debt.entry.note!.isNotEmpty
                          ? '${debt.account.name} • ${debt.entry.note}'
                          : debt.account.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Text(
                      MoneyFormatter.format(
                        debt.signedAmountPaisa,
                        numberLocale: locale,
                        showSign: true,
                      ),
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: debt.isInflow
                            ? semantic.income
                            : semantic.expense,
                      ),
                    ),
                  ),
              },
          ],
        ],
      ),
    );
  }
}
