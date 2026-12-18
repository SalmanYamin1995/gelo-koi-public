import '../../../core/constants/app_constants.dart';
import '../../../core/utils/date_utils.dart';
import '../../debts/domain/debt_models.dart';
import '../../transactions/domain/transaction_models.dart';

enum AnalysisDatePreset {
  today,
  thisWeek,
  thisMonth,
  lastMonth,
  last3Months,
  thisYear,
  custom,
}

class CategoryBreakdownItem {
  const CategoryBreakdownItem({
    required this.categoryId,
    required this.name,
    required this.icon,
    required this.colorHex,
    required this.amountPaisa,
    required this.percentBasisPoints,
    required this.transactionCount,
  });

  final String? categoryId;
  final String name;
  final String icon;
  final int colorHex;
  final int amountPaisa;
  /// Percentage stored as basis points (e.g. 2550 = 25.50%) for integer precision.
  final int percentBasisPoints;
  final int transactionCount;

  double get percent => percentBasisPoints / 100.0;
}

class TrendBucket {
  const TrendBucket({
    required this.label,
    required this.startLocal,
    required this.incomePaisa,
    required this.expensePaisa,
  });

  final String label;
  final DateTime startLocal;
  final int incomePaisa;
  final int expensePaisa;
}

class AccountFlowSummary {
  const AccountFlowSummary({
    required this.accountId,
    required this.accountName,
    required this.colorHex,
    required this.inflowPaisa,
    required this.outflowPaisa,
  });

  final String accountId;
  final String accountName;
  final int colorHex;
  final int inflowPaisa;
  final int outflowPaisa;

  int get netPaisa => inflowPaisa - outflowPaisa;
}

class TransportMethodSpend {
  const TransportMethodSpend({
    required this.methodId,
    required this.methodName,
    required this.totalPaisa,
    required this.tripCount,
  });

  final String methodId;
  final String methodName;
  final int totalPaisa;
  final int tripCount;
}

class TransportRouteInsight {
  const TransportRouteInsight({
    required this.routeLabel,
    required this.tripCount,
    required this.totalPaisa,
    required this.avgCostPaisa,
  });

  final String routeLabel;
  final int tripCount;
  final int totalPaisa;
  final int avgCostPaisa;
}

class DebtRangeSummary {
  const DebtRangeSummary({
    required this.lentPaisa,
    required this.collectedPaisa,
    required this.borrowedPaisa,
    required this.repaidPaisa,
  });

  final int lentPaisa;
  final int collectedPaisa;
  final int borrowedPaisa;
  final int repaidPaisa;
}

class AnalysisReport {
  const AnalysisReport({
    required this.startLocal,
    required this.endExclusiveLocal,
    required this.totalIncomePaisa,
    required this.totalExpensePaisa,
    required this.netPaisa,
    required this.savingsRateBasisPoints,
    required this.expenseByCategory,
    required this.incomeByCategory,
    required this.trendBuckets,
    required this.topExpenses,
    required this.averageDailySpendPaisa,
    required this.biggestSpendingDay,
    required this.perAccountFlow,
    required this.transportByMethod,
    required this.transportRoutes,
    required this.debtSummary,
  });

  final DateTime startLocal;
  final DateTime endExclusiveLocal;
  final int totalIncomePaisa;
  final int totalExpensePaisa;
  final int netPaisa;
  /// Null if income == 0. Otherwise integer basis points (e.g. 2500 = 25.00%).
  final int? savingsRateBasisPoints;
  final List<CategoryBreakdownItem> expenseByCategory;
  final List<CategoryBreakdownItem> incomeByCategory;
  final List<TrendBucket> trendBuckets;
  final List<TransactionDetail> topExpenses;
  final int averageDailySpendPaisa;
  final (DateTime localDay, int amountPaisa)? biggestSpendingDay;
  final List<AccountFlowSummary> perAccountFlow;
  final List<TransportMethodSpend> transportByMethod;
  final List<TransportRouteInsight> transportRoutes;
  final DebtRangeSummary debtSummary;
}

/// Pure-Dart analytics engine (unit-tested).
class AnalysisCalculator {
  AnalysisCalculator._();

  static (DateTime startLocal, DateTime endExclusiveLocal) resolveDateRange({
    required AnalysisDatePreset preset,
    required DateTime nowLocal,
    int weekStartDay = DateTime.saturday,
    DateTime? customStartLocal,
    DateTime? customEndInclusiveLocal,
  }) {
    final today = DateTime(nowLocal.year, nowLocal.month, nowLocal.day);
    switch (preset) {
      case AnalysisDatePreset.today:
        return (today, DateTime(today.year, today.month, today.day + 1));
      case AnalysisDatePreset.thisWeek:
        return AppDateUtils.weekRangeLocal(today, weekStartDay: weekStartDay);
      case AnalysisDatePreset.thisMonth:
        return AppDateUtils.monthRangeLocal(today.year, today.month);
      case AnalysisDatePreset.lastMonth:
        final prev = DateTime(today.year, today.month - 1, 1);
        return AppDateUtils.monthRangeLocal(prev.year, prev.month);
      case AnalysisDatePreset.last3Months:
        final start = DateTime(today.year, today.month - 2, 1);
        final end = DateTime(today.year, today.month + 1, 1);
        return (start, end);
      case AnalysisDatePreset.thisYear:
        return (DateTime(today.year, 1, 1), DateTime(today.year + 1, 1, 1));
      case AnalysisDatePreset.custom:
        final s = customStartLocal != null
            ? DateTime(
                customStartLocal.year,
                customStartLocal.month,
                customStartLocal.day,
              )
            : today;
        final e = customEndInclusiveLocal != null
            ? DateTime(
                customEndInclusiveLocal.year,
                customEndInclusiveLocal.month,
                customEndInclusiveLocal.day + 1,
              )
            : DateTime(s.year, s.month, s.day + 1);
        return (s, e.isAfter(s) ? e : DateTime(s.year, s.month, s.day + 1));
    }
  }

  static AnalysisReport compute({
    required List<TransactionDetail> transactions,
    required List<DebtEntryDetail> debtEntries,
    required DateTime startLocal,
    required DateTime endExclusiveLocal,
  }) {
    var totalIncome = 0;
    var totalExpense = 0;

    final expenseCatMap = <String, _CatAcc>{};
    final incomeCatMap = <String, _CatAcc>{};
    final dailySpendMap = <DateTime, int>{};
    final accountFlowMap = <String, _AccFlowAcc>{};
    final transportMethodMap = <String, _MethodAcc>{};
    final transportRouteMap = <String, _RouteAcc>{};
    final expenseList = <TransactionDetail>[];

    for (final d in transactions) {
      final tx = d.transaction;
      final amt = tx.amountPaisa;

      // Per-account flow includes transfers so users see real account movement
      if (tx.type == AppConstants.txIncome) {
        totalIncome += amt;
        _addCat(incomeCatMap, d, amt);
        _addFlow(accountFlowMap, d.account.id, d.account.name, d.account.colorHex,
            inflow: amt);
      } else if (tx.type == AppConstants.txExpense) {
        totalExpense += amt;
        expenseList.add(d);
        _addCat(expenseCatMap, d, amt);
        _addFlow(accountFlowMap, d.account.id, d.account.name, d.account.colorHex,
            outflow: amt);

        final dayKey = AppDateUtils.toLocalDay(tx.dateTimeUtc);
        dailySpendMap[dayKey] = (dailySpendMap[dayKey] ?? 0) + amt;

        // Transport insights
        if (d.transportMethod != null) {
          final m = d.transportMethod!;
          final acc = transportMethodMap.putIfAbsent(
            m.id,
            () => _MethodAcc(m.id, m.name),
          );
          acc.total += amt;
          acc.count += 1;
        }
        if (d.fromLocation != null && d.toLocation != null) {
          final route = '${d.fromLocation!.name} → ${d.toLocation!.name}';
          final acc = transportRouteMap.putIfAbsent(
            route,
            () => _RouteAcc(route),
          );
          acc.total += amt;
          acc.count += 1;
        }
      } else if (tx.type == AppConstants.txTransfer) {
        // Excluded from income/expense totals, included in per-account flow
        _addFlow(accountFlowMap, d.account.id, d.account.name, d.account.colorHex,
            outflow: amt);
        if (d.toAccount != null) {
          _addFlow(
            accountFlowMap,
            d.toAccount!.id,
            d.toAccount!.name,
            d.toAccount!.colorHex,
            inflow: amt,
          );
        }
      }
    }

    // Debt movements shown separately, excluded from income/expense
    var lent = 0;
    var collected = 0;
    var borrowed = 0;
    var repaid = 0;
    for (final de in debtEntries) {
      switch (de.entry.type) {
        case AppConstants.debtLent:
          lent += de.entry.amountPaisa;
        case AppConstants.debtCollected:
          collected += de.entry.amountPaisa;
        case AppConstants.debtBorrowed:
          borrowed += de.entry.amountPaisa;
        case AppConstants.debtRepaid:
          repaid += de.entry.amountPaisa;
      }
    }

    final net = totalIncome - totalExpense;
    final savingsRateBp = totalIncome > 0
        ? ((net * 10000) ~/ totalIncome)
        : null;

    final daySpan = endExclusiveLocal.difference(startLocal).inDays.clamp(1, 3660);
    final avgDailySpend = totalExpense ~/ daySpan;

    (DateTime, int)? biggestDay;
    for (final e in dailySpendMap.entries) {
      if (biggestDay == null || e.value > biggestDay.$2) {
        biggestDay = (e.key, e.value);
      }
    }

    expenseList.sort(
      (a, b) => b.transaction.amountPaisa.compareTo(a.transaction.amountPaisa),
    );

    final trendBuckets = _buildTrendBuckets(
      transactions: transactions,
      startLocal: startLocal,
      endExclusiveLocal: endExclusiveLocal,
    );

    return AnalysisReport(
      startLocal: startLocal,
      endExclusiveLocal: endExclusiveLocal,
      totalIncomePaisa: totalIncome,
      totalExpensePaisa: totalExpense,
      netPaisa: net,
      savingsRateBasisPoints: savingsRateBp,
      expenseByCategory: _finalizeCats(expenseCatMap, totalExpense),
      incomeByCategory: _finalizeCats(incomeCatMap, totalIncome),
      trendBuckets: trendBuckets,
      topExpenses: expenseList.take(10).toList(),
      averageDailySpendPaisa: avgDailySpend,
      biggestSpendingDay: biggestDay,
      perAccountFlow: accountFlowMap.values
          .map(
            (a) => AccountFlowSummary(
              accountId: a.id,
              accountName: a.name,
              colorHex: a.colorHex,
              inflowPaisa: a.inflow,
              outflowPaisa: a.outflow,
            ),
          )
          .toList()
        ..sort((a, b) => b.outflowPaisa.compareTo(a.outflowPaisa)),
      transportByMethod: transportMethodMap.values
          .map(
            (m) => TransportMethodSpend(
              methodId: m.id,
              methodName: m.name,
              totalPaisa: m.total,
              tripCount: m.count,
            ),
          )
          .toList()
        ..sort((a, b) => b.totalPaisa.compareTo(a.totalPaisa)),
      transportRoutes: transportRouteMap.values
          .map(
            (r) => TransportRouteInsight(
              routeLabel: r.label,
              tripCount: r.count,
              totalPaisa: r.total,
              avgCostPaisa: r.count > 0 ? r.total ~/ r.count : 0,
            ),
          )
          .toList()
        ..sort((a, b) => b.tripCount.compareTo(a.tripCount)),
      debtSummary: DebtRangeSummary(
        lentPaisa: lent,
        collectedPaisa: collected,
        borrowedPaisa: borrowed,
        repaidPaisa: repaid,
      ),
    );
  }

  static void _addCat(Map<String, _CatAcc> map, TransactionDetail d, int amt) {
    final key = d.category?.id ?? '_uncategorized';
    final acc = map.putIfAbsent(
      key,
      () => _CatAcc(
        id: d.category?.id,
        name: d.category?.name ??
            (d.transaction.isAdjustment ? 'Adjustment' : 'Uncategorized'),
        icon: d.category?.icon ?? 'category',
        colorHex: d.category?.colorHex ?? 0xFF475569,
      ),
    );
    acc.amount += amt;
    acc.count += 1;
  }

  static List<CategoryBreakdownItem> _finalizeCats(
    Map<String, _CatAcc> map,
    int total,
  ) {
    final list = map.values.map((c) {
      final bp = total > 0 ? (c.amount * 10000) ~/ total : 0;
      return CategoryBreakdownItem(
        categoryId: c.id,
        name: c.name,
        icon: c.icon,
        colorHex: c.colorHex,
        amountPaisa: c.amount,
        percentBasisPoints: bp,
        transactionCount: c.count,
      );
    }).toList();
    list.sort((a, b) => b.amountPaisa.compareTo(a.amountPaisa));
    return list;
  }

  static void _addFlow(
    Map<String, _AccFlowAcc> map,
    String id,
    String name,
    int colorHex, {
    int inflow = 0,
    int outflow = 0,
  }) {
    final acc = map.putIfAbsent(id, () => _AccFlowAcc(id, name, colorHex));
    acc.inflow += inflow;
    acc.outflow += outflow;
  }

  static List<TrendBucket> _buildTrendBuckets({
    required List<TransactionDetail> transactions,
    required DateTime startLocal,
    required DateTime endExclusiveLocal,
  }) {
    final totalDays = endExclusiveLocal.difference(startLocal).inDays;
    final buckets = <TrendBucket>[];

    if (totalDays <= 35) {
      // Group by day
      var cur = startLocal;
      while (cur.isBefore(endExclusiveLocal)) {
        final next = DateTime(cur.year, cur.month, cur.day + 1);
        var inc = 0;
        var exp = 0;
        for (final d in transactions) {
          final local = d.transaction.dateTimeUtc.toLocal();
          if (!local.isBefore(cur) && local.isBefore(next)) {
            if (d.transaction.type == AppConstants.txIncome) {
              inc += d.transaction.amountPaisa;
            } else if (d.transaction.type == AppConstants.txExpense) {
              exp += d.transaction.amountPaisa;
            }
          }
        }
        buckets.add(
          TrendBucket(
            label: '${cur.day}/${cur.month}',
            startLocal: cur,
            incomePaisa: inc,
            expensePaisa: exp,
          ),
        );
        cur = next;
      }
    } else if (totalDays <= 110) {
      // Group by week
      var cur = startLocal;
      while (cur.isBefore(endExclusiveLocal)) {
        final next = DateTime(cur.year, cur.month, cur.day + 7);
        final bound = next.isAfter(endExclusiveLocal) ? endExclusiveLocal : next;
        var inc = 0;
        var exp = 0;
        for (final d in transactions) {
          final local = d.transaction.dateTimeUtc.toLocal();
          if (!local.isBefore(cur) && local.isBefore(bound)) {
            if (d.transaction.type == AppConstants.txIncome) {
              inc += d.transaction.amountPaisa;
            } else if (d.transaction.type == AppConstants.txExpense) {
              exp += d.transaction.amountPaisa;
            }
          }
        }
        buckets.add(
          TrendBucket(
            label: '${cur.day}/${cur.month}',
            startLocal: cur,
            incomePaisa: inc,
            expensePaisa: exp,
          ),
        );
        cur = next;
      }
    } else {
      // Group by month
      var y = startLocal.year;
      var m = startLocal.month;
      const monthNames = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      while (DateTime(y, m, 1).isBefore(endExclusiveLocal)) {
        final cur = DateTime(y, m, 1);
        final next = DateTime(y, m + 1, 1);
        var inc = 0;
        var exp = 0;
        for (final d in transactions) {
          final local = d.transaction.dateTimeUtc.toLocal();
          if (!local.isBefore(cur) && local.isBefore(next)) {
            if (d.transaction.type == AppConstants.txIncome) {
              inc += d.transaction.amountPaisa;
            } else if (d.transaction.type == AppConstants.txExpense) {
              exp += d.transaction.amountPaisa;
            }
          }
        }
        buckets.add(
          TrendBucket(
            label: monthNames[m - 1],
            startLocal: cur,
            incomePaisa: inc,
            expensePaisa: exp,
          ),
        );
        m++;
        if (m > 12) {
          m = 1;
          y++;
        }
      }
    }
    return buckets;
  }
}

class _CatAcc {
  _CatAcc({
    required this.id,
    required this.name,
    required this.icon,
    required this.colorHex,
  });

  final String? id;
  final String name;
  final String icon;
  final int colorHex;
  int amount = 0;
  int count = 0;
}

class _AccFlowAcc {
  _AccFlowAcc(this.id, this.name, this.colorHex);
  final String id;
  final String name;
  final int colorHex;
  int inflow = 0;
  int outflow = 0;
}

class _MethodAcc {
  _MethodAcc(this.id, this.name);
  final String id;
  final String name;
  int total = 0;
  int count = 0;
}

class _RouteAcc {
  _RouteAcc(this.label);
  final String label;
  int total = 0;
  int count = 0;
}
