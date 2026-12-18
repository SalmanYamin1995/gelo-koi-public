import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/icon_catalog.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../categories/presentation/categories_providers.dart';
import '../../settings/presentation/settings_providers.dart';
import '../domain/analysis_calculator.dart';
import 'analysis_providers.dart';

class AnalysisScreen extends ConsumerWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(analysisFilterProvider);
    final reportAsync = ref.watch(analysisReportProvider);
    final accounts = ref.watch(accountsWithBalancesProvider).valueOrNull ?? [];
    final categories = ref.watch(allCategoriesProvider).valueOrNull ?? [];
    final locale = ref.watch(numberFormatLocaleProvider);
    final datePattern = ref.watch(dateFormatPatternProvider);
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analysis'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          // Date range presets
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final preset in AnalysisDatePreset.values) ...[
                  ChoiceChip(
                    selected: filter.preset == preset,
                    label: Text(_presetLabel(preset)),
                    onSelected: (_) async {
                      if (preset == AnalysisDatePreset.custom) {
                        final picked = await showDateRangePicker(
                          context: context,
                          firstDate: DateTime(2015),
                          lastDate: DateTime(2100),
                        );
                        if (picked == null) return;
                        ref.read(analysisFilterProvider.notifier).state =
                            filter.copyWith(
                          preset: AnalysisDatePreset.custom,
                          customStartLocal: () => picked.start,
                          customEndInclusiveLocal: () => picked.end,
                        );
                      } else {
                        ref.read(analysisFilterProvider.notifier).state =
                            filter.copyWith(preset: preset);
                      }
                    },
                  ),
                  const SizedBox(width: 6),
                ],
              ],
            ),
          ),

          // Optional Account / Category / Type filters
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                PopupMenuButton<String?>(
                  onSelected: (v) => ref
                      .read(analysisFilterProvider.notifier)
                      .state = filter.copyWith(accountId: () => v),
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: null, child: Text('All Accounts')),
                    for (final a in accounts)
                      PopupMenuItem(
                        value: a.account.id,
                        child: Text(a.account.name),
                      ),
                  ],
                  child: Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(
                      filter.accountId == null
                          ? 'Account: All'
                          : accounts
                                  .where((a) => a.account.id == filter.accountId)
                                  .map((a) => a.account.name)
                                  .firstOrNull ??
                              'Account',
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                PopupMenuButton<String?>(
                  onSelected: (v) => ref
                      .read(analysisFilterProvider.notifier)
                      .state = filter.copyWith(categoryId: () => v),
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: null,
                      child: Text('All Categories'),
                    ),
                    for (final c in categories)
                      PopupMenuItem(value: c.id, child: Text(c.name)),
                  ],
                  child: Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(
                      filter.categoryId == null
                          ? 'Category: All'
                          : categories
                                  .where((c) => c.id == filter.categoryId)
                                  .map((c) => c.name)
                                  .firstOrNull ??
                              'Category',
                    ),
                  ),
                ),
                if (filter.accountId != null ||
                    filter.categoryId != null ||
                    filter.type != null) ...[
                  const SizedBox(width: 6),
                  ActionChip(
                    visualDensity: VisualDensity.compact,
                    label: const Text('Reset filters'),
                    onPressed: () {
                      ref.read(analysisFilterProvider.notifier).state =
                          filter.copyWith(
                        accountId: () => null,
                        categoryId: () => null,
                        type: () => null,
                      );
                    },
                  ),
                ],
              ],
            ),
          ),

          Expanded(
            child: reportAsync.when(
              loading: () => const AsyncLoadingView(),
              error: (e, _) => AsyncErrorView(error: e),
              data: (report) {
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  children: [
                    // Summary KPIs
                    Row(
                      children: [
                        Expanded(
                          child: _KpiCard(
                            label: 'Income',
                            value: MoneyFormatter.format(
                              report.totalIncomePaisa,
                              numberLocale: locale,
                            ),
                            color: semantic.income,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _KpiCard(
                            label: 'Expense',
                            value: MoneyFormatter.format(
                              report.totalExpensePaisa,
                              numberLocale: locale,
                            ),
                            color: semantic.expense,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _KpiCard(
                            label: 'Net',
                            value: MoneyFormatter.format(
                              report.netPaisa,
                              numberLocale: locale,
                              showSign: true,
                            ),
                            color: report.netPaisa >= 0
                                ? semantic.income
                                : semantic.expense,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _KpiCard(
                            label: 'Savings Rate',
                            value: report.savingsRateBasisPoints == null
                                ? '-'
                                : '${(report.savingsRateBasisPoints! / 100.0).toStringAsFixed(1)}%',
                            color: theme.colorScheme.tertiary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _KpiCard(
                            label: 'Avg Daily Spend',
                            value: MoneyFormatter.format(
                              report.averageDailySpendPaisa,
                              numberLocale: locale,
                            ),
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _KpiCard(
                            label: 'Biggest Day',
                            value: report.biggestSpendingDay == null
                                ? '-'
                                : '${MoneyFormatter.format(report.biggestSpendingDay!.$2, numberLocale: locale, compact: true)} (${DateFormat('dd MMM').format(report.biggestSpendingDay!.$1)})',
                            color: semantic.warning,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Expense by Category Donut + Ranked List
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Expense by Category',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (report.expenseByCategory.isEmpty)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: Center(
                                  child: Text('No expenses in this period'),
                                ),
                              )
                            else ...[
                              SizedBox(
                                height: 190,
                                child: PieChart(
                                  PieChartData(
                                    centerSpaceRadius: 46,
                                    sectionsSpace: 2,
                                    pieTouchData: PieTouchData(
                                      touchCallback: (event, resp) {
                                        if (event is FlTapUpEvent &&
                                            resp?.touchedSection != null) {
                                          final idx = resp!.touchedSection!
                                              .touchedSectionIndex;
                                          if (idx >= 0 &&
                                              idx <
                                                  report.expenseByCategory
                                                      .length) {
                                            final cat =
                                                report.expenseByCategory[idx];
                                            drillIntoTransactions(
                                              ref,
                                              startLocal: report.startLocal,
                                              endExclusiveLocal:
                                                  report.endExclusiveLocal,
                                              categoryId: cat.categoryId,
                                              type: AppConstants.txExpense,
                                            );
                                            context.go('/transactions');
                                          }
                                        }
                                      },
                                    ),
                                    sections: [
                                      for (final c in report.expenseByCategory)
                                        PieChartSectionData(
                                          value: c.amountPaisa.toDouble(),
                                          color: Color(c.colorHex),
                                          radius: 44,
                                          title: c.percent >= 7
                                              ? '${c.percent.toStringAsFixed(0)}%'
                                              : '',
                                          titleStyle: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              for (final c in report.expenseByCategory)
                                ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  onTap: () {
                                    drillIntoTransactions(
                                      ref,
                                      startLocal: report.startLocal,
                                      endExclusiveLocal:
                                          report.endExclusiveLocal,
                                      categoryId: c.categoryId,
                                      type: AppConstants.txExpense,
                                    );
                                    context.go('/transactions');
                                  },
                                  leading: CircleAvatar(
                                    radius: 16,
                                    backgroundColor: AppTheme.adaptiveAccent(
                                      Color(c.colorHex),
                                      theme.brightness,
                                    ).withValues(alpha: 0.16),
                                    child: Icon(
                                      IconCatalog.fromKey(c.icon),
                                      size: 16,
                                      color: AppTheme.adaptiveAccent(
                                        Color(c.colorHex),
                                        theme.brightness,
                                      ),
                                    ),
                                  ),
                                  title: Text(c.name),
                                  subtitle: Text(
                                    '${c.percent.toStringAsFixed(1)}% • ${c.transactionCount} tx',
                                  ),
                                  trailing: Text(
                                    MoneyFormatter.format(
                                      c.amountPaisa,
                                      numberLocale: locale,
                                    ),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Trend Over Time Bar Chart
                    if (report.trendBuckets.isNotEmpty)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Income vs Expense Trend',
                                      style:
                                          theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  _ChartLegendDot(
                                    color: semantic.income,
                                    label: 'In',
                                  ),
                                  const SizedBox(width: 10),
                                  _ChartLegendDot(
                                    color: semantic.expense,
                                    label: 'Out',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                height: 190,
                                child: BarChart(
                                  BarChartData(
                                    gridData: const FlGridData(show: false),
                                    borderData: FlBorderData(show: false),
                                    titlesData: FlTitlesData(
                                      topTitles: const AxisTitles(),
                                      rightTitles: const AxisTitles(),
                                      leftTitles: const AxisTitles(),
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          getTitlesWidget: (val, _) {
                                            final i = val.toInt();
                                            if (i < 0 ||
                                                i >=
                                                    report
                                                        .trendBuckets.length) {
                                              return const SizedBox.shrink();
                                            }
                                            final step =
                                                (report.trendBuckets.length / 6)
                                                    .ceil()
                                                    .clamp(1, 10);
                                            if (i % step != 0) {
                                              return const SizedBox.shrink();
                                            }
                                            return Text(
                                              report.trendBuckets[i].label,
                                              style: theme.textTheme.labelSmall
                                                  ?.copyWith(
                                                color: theme.colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    barGroups: [
                                      for (var i = 0;
                                          i < report.trendBuckets.length;
                                          i++)
                                        BarChartGroupData(
                                          x: i,
                                          barRods: [
                                            BarChartRodData(
                                              toY: report.trendBuckets[i]
                                                      .incomePaisa /
                                                  100.0,
                                              color: semantic.income,
                                              width: 6,
                                              borderRadius:
                                                  BorderRadius.circular(3),
                                            ),
                                            BarChartRodData(
                                              toY: report.trendBuckets[i]
                                                      .expensePaisa /
                                                  100.0,
                                              color: semantic.expense,
                                              width: 6,
                                              borderRadius:
                                                  BorderRadius.circular(3),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Income by category
                    if (report.incomeByCategory.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Income by Category',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              for (final c in report.incomeByCategory)
                                ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(c.name),
                                  subtitle: Text(
                                    '${c.percent.toStringAsFixed(1)}%',
                                  ),
                                  trailing: Text(
                                    MoneyFormatter.format(
                                      c.amountPaisa,
                                      numberLocale: locale,
                                    ),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: semantic.income,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],

                    // Transport Insights
                    if (report.transportByMethod.isNotEmpty ||
                        report.transportRoutes.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.directions_bus_rounded,
                                      size: 20),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Transport Insights',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              if (report.transportByMethod.isNotEmpty) ...[
                                const SizedBox(height: 10),
                                Text(
                                  'Spend by Method',
                                  style: theme.textTheme.labelLarge,
                                ),
                                for (final m in report.transportByMethod)
                                  ListTile(
                                    dense: true,
                                    contentPadding: EdgeInsets.zero,
                                    title: Text(m.methodName),
                                    subtitle: Text('${m.tripCount} trips'),
                                    trailing: Text(
                                      MoneyFormatter.format(
                                        m.totalPaisa,
                                        numberLocale: locale,
                                      ),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                              ],
                              if (report.transportRoutes.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(
                                  'Frequent Routes & Avg Cost',
                                  style: theme.textTheme.labelLarge,
                                ),
                                for (final r
                                    in report.transportRoutes.take(5))
                                  ListTile(
                                    dense: true,
                                    contentPadding: EdgeInsets.zero,
                                    title: Text(r.routeLabel),
                                    subtitle: Text(
                                      '${r.tripCount} trips • avg ${MoneyFormatter.format(r.avgCostPaisa, numberLocale: locale)}/trip',
                                    ),
                                    trailing: Text(
                                      MoneyFormatter.format(
                                        r.totalPaisa,
                                        numberLocale: locale,
                                      ),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],

                    // Per-Account Flow
                    if (report.perAccountFlow.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Per-Account Flow',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              for (final f in report.perAccountFlow)
                                ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    radius: 8,
                                    backgroundColor: AppTheme.adaptiveAccent(
                                      Color(f.colorHex),
                                      theme.brightness,
                                    ),
                                  ),
                                  title: Text(f.accountName),
                                  subtitle: Text(
                                    'In ${MoneyFormatter.format(f.inflowPaisa, numberLocale: locale)} • Out ${MoneyFormatter.format(f.outflowPaisa, numberLocale: locale)}',
                                  ),
                                  trailing: Text(
                                    MoneyFormatter.format(
                                      f.netPaisa,
                                      numberLocale: locale,
                                      showSign: true,
                                    ),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: f.netPaisa >= 0
                                          ? semantic.income
                                          : semantic.expense,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],

                    // Top Expenses
                    if (report.topExpenses.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Top Expenses',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              for (final tx in report.topExpenses.take(5))
                                ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(
                                    tx.transaction.description.isNotEmpty
                                        ? tx.transaction.description
                                        : (tx.category?.name ?? 'Expense'),
                                  ),
                                  subtitle: Text(
                                    '${tx.category?.name ?? ''} • ${DateFormat(datePattern).format(tx.transaction.dateTimeUtc.toLocal())}',
                                  ),
                                  trailing: Text(
                                    MoneyFormatter.format(
                                      tx.transaction.amountPaisa,
                                      numberLocale: locale,
                                    ),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: semantic.expense,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],

                    // Debt movements shown separately (excluded from P&L)
                    if (report.debtSummary.lentPaisa > 0 ||
                        report.debtSummary.collectedPaisa > 0 ||
                        report.debtSummary.borrowedPaisa > 0 ||
                        report.debtSummary.repaidPaisa > 0) ...[
                      const SizedBox(height: 14),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Debt Activity (Excluded from Income/Expense)',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 12,
                                runSpacing: 6,
                                children: [
                                  Text(
                                    'Lent: ${MoneyFormatter.format(report.debtSummary.lentPaisa, numberLocale: locale)}',
                                  ),
                                  Text(
                                    'Collected: ${MoneyFormatter.format(report.debtSummary.collectedPaisa, numberLocale: locale)}',
                                  ),
                                  Text(
                                    'Borrowed: ${MoneyFormatter.format(report.debtSummary.borrowedPaisa, numberLocale: locale)}',
                                  ),
                                  Text(
                                    'Repaid: ${MoneyFormatter.format(report.debtSummary.repaidPaisa, numberLocale: locale)}',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _presetLabel(AnalysisDatePreset p) {
    switch (p) {
      case AnalysisDatePreset.today:
        return 'Today';
      case AnalysisDatePreset.thisWeek:
        return 'This Week';
      case AnalysisDatePreset.thisMonth:
        return 'This Month';
      case AnalysisDatePreset.lastMonth:
        return 'Last Month';
      case AnalysisDatePreset.last3Months:
        return 'Last 3M';
      case AnalysisDatePreset.thisYear:
        return 'This Year';
      case AnalysisDatePreset.custom:
        return 'Custom';
    }
  }
}

class _ChartLegendDot extends StatelessWidget {
  const _ChartLegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
