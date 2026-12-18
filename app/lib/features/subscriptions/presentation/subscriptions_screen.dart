import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/icon_catalog.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../settings/presentation/settings_providers.dart';
import 'subscription_form_screen.dart';
import 'subscriptions_providers.dart';

class SubscriptionsScreen extends ConsumerStatefulWidget {
  const SubscriptionsScreen({super.key});

  @override
  ConsumerState<SubscriptionsScreen> createState() =>
      _SubscriptionsScreenState();
}

class _SubscriptionsScreenState extends ConsumerState<SubscriptionsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await ref.read(subscriptionRepositoryProvider).ensureAllCyclesGenerated();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashAsync = ref.watch(subscriptionDashboardProvider);
    final locale = ref.watch(numberFormatLocaleProvider);
    final datePattern = ref.watch(dateFormatPatternProvider);
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    // Sync local notification reminders when dashboard updates
    ref.listen(subscriptionDashboardProvider, (_, next) {
      final subs = next.valueOrNull?.subscriptions;
      if (subs != null) {
        ref.read(notificationServiceProvider).syncSubscriptionReminders(subs);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscriptions'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'sub_fab',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const SubscriptionFormScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add'),
      ),
      body: dashAsync.when(
        loading: () => const AsyncLoadingView(),
        error: (e, _) => AsyncErrorView(error: e),
        data: (dash) {
          final isNetProfit = dash.myMonthlyNetCostPaisa < 0;
          final yearlyProjection = dash.myMonthlyNetCostPaisa.abs() * 12;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isNetProfit
                                  ? 'My Monthly Profit'
                                  : 'My Monthly Cost',
                              style: theme.textTheme.labelMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              isNetProfit
                                  ? '+${MoneyFormatter.format(-dash.myMonthlyNetCostPaisa, numberLocale: locale)}'
                                  : MoneyFormatter.format(
                                      dash.myMonthlyNetCostPaisa,
                                      numberLocale: locale,
                                    ),
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: isNetProfit
                                    ? semantic.income
                                    : theme.colorScheme.primary,
                              ),
                            ),
                            Text(
                              'Yearly: ${isNetProfit ? '+' : ''}${MoneyFormatter.format(yearlyProjection, numberLocale: locale)}',
                              style: theme.textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Others Owe Me',
                              style: theme.textTheme.labelMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              MoneyFormatter.format(
                                dash.othersOweMePaisa,
                                numberLocale: locale,
                              ),
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: semantic.income,
                              ),
                            ),
                            Text(
                              'Commitment: ${MoneyFormatter.format(dash.totalMonthlyCommitmentPaisa, numberLocale: locale)}',
                              style: theme.textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (dash.overdueCount > 0) ...[
                const SizedBox(height: 10),
                Card(
                  color: theme.colorScheme.errorContainer,
                  child: ListTile(
                    leading: Icon(
                      Icons.warning_amber_rounded,
                      color: theme.colorScheme.onErrorContainer,
                    ),
                    title: Text(
                      '${dash.overdueCount} overdue billing cycle(s)',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              if (dash.subscriptions.isEmpty)
                EmptyStateWidget(
                  icon: Icons.subscriptions_outlined,
                  title: 'No subscriptions yet',
                  subtitle:
                      'Track solo or shared plans (Netflix, Spotify, WiFi), split costs, and get due date reminders.',
                  actionLabel: 'Add Subscription',
                  onAction: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SubscriptionFormScreen(),
                      ),
                    );
                  },
                )
              else
                for (final s in dash.subscriptions) ...[
                  Card(
                    child: ListTile(
                      onTap: () =>
                          context.push('/subscriptions/${s.subscription.id}'),
                      leading: CircleAvatar(
                        backgroundColor: AppTheme.adaptiveAccent(
                          Color(s.subscription.colorHex),
                          theme.brightness,
                        ).withValues(alpha: 0.16),
                        child: Icon(
                          IconCatalog.fromKey(s.subscription.icon),
                          color: AppTheme.adaptiveAccent(
                            Color(s.subscription.colorHex),
                            theme.brightness,
                          ),
                        ),
                      ),
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(
                              s.subscription.name,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                          if (s.latestCycle?.isOverdue == true)
                            Icon(
                              Icons.error_rounded,
                              size: 16,
                              color: theme.colorScheme.error,
                            ),
                        ],
                      ),
                      subtitle: Text(
                        '${s.isOwnedByMe && s.myMonthlyNetCostPaisa < 0 ? 'Net profit: +${MoneyFormatter.format(-s.myMonthlyNetCostPaisa, numberLocale: locale)}' : s.isOwnedByMe && s.monthlySurplusPaisa > 0 ? 'My net: ${MoneyFormatter.format(s.myMonthlyNetCostPaisa, numberLocale: locale)} (+${MoneyFormatter.format(s.monthlySurplusPaisa, numberLocale: locale)} extra)' : 'My share: ${MoneyFormatter.format(s.myMonthlySharePaisa, numberLocale: locale)}'} • ${s.latestCycle != null ? 'Due ${DateFormat(datePattern).format(s.latestCycle!.cycle.dueDateUtc.toLocal())}' : 'Day ${s.subscription.billingDay}'}',
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            MoneyFormatter.format(
                              s.subscription.totalAmountPaisa,
                              numberLocale: locale,
                            ),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            s.subscription.status,
                            style: theme.textTheme.labelSmall,
                          ),
                        ],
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
}
