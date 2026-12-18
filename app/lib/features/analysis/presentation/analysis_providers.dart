import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/date_utils.dart';
import '../../debts/presentation/debts_providers.dart';
import '../../settings/presentation/settings_providers.dart';
import '../../transactions/domain/transaction_models.dart';
import '../../transactions/presentation/transactions_providers.dart';
import '../domain/analysis_calculator.dart';

class AnalysisFilterState {
  const AnalysisFilterState({
    this.preset = AnalysisDatePreset.thisMonth,
    this.customStartLocal,
    this.customEndInclusiveLocal,
    this.accountId,
    this.categoryId,
    this.type,
  });

  final AnalysisDatePreset preset;
  final DateTime? customStartLocal;
  final DateTime? customEndInclusiveLocal;
  final String? accountId;
  final String? categoryId;
  final String? type;

  AnalysisFilterState copyWith({
    AnalysisDatePreset? preset,
    DateTime? Function()? customStartLocal,
    DateTime? Function()? customEndInclusiveLocal,
    String? Function()? accountId,
    String? Function()? categoryId,
    String? Function()? type,
  }) {
    return AnalysisFilterState(
      preset: preset ?? this.preset,
      customStartLocal: customStartLocal != null
          ? customStartLocal()
          : this.customStartLocal,
      customEndInclusiveLocal: customEndInclusiveLocal != null
          ? customEndInclusiveLocal()
          : this.customEndInclusiveLocal,
      accountId: accountId != null ? accountId() : this.accountId,
      categoryId: categoryId != null ? categoryId() : this.categoryId,
      type: type != null ? type() : this.type,
    );
  }
}

final analysisFilterProvider = StateProvider<AnalysisFilterState>((ref) {
  return const AnalysisFilterState();
});

final analysisReportProvider = Provider<AsyncValue<AnalysisReport>>((ref) {
  final filter = ref.watch(analysisFilterProvider);
  final weekStart = ref.watch(weekStartDayProvider);
  final allTxAsync = ref.watch(allTransactionsProvider);
  final allDebtsAsync = ref.watch(allDebtEntriesProvider);

  return allTxAsync.whenData((allTxs) {
    final (startLocal, endExclusiveLocal) = AnalysisCalculator.resolveDateRange(
      preset: filter.preset,
      nowLocal: DateTime.now(),
      weekStartDay: weekStart,
      customStartLocal: filter.customStartLocal,
      customEndInclusiveLocal: filter.customEndInclusiveLocal,
    );
    final startUtc = AppDateUtils.localDayStartUtc(startLocal);
    final endUtc = AppDateUtils.localDayStartUtc(endExclusiveLocal);

    final filteredTxs = allTxs.where((d) {
      final dt = d.transaction.dateTimeUtc;
      if (dt.isBefore(startUtc) || !dt.isBefore(endUtc)) return false;
      if (filter.accountId != null &&
          d.transaction.accountId != filter.accountId &&
          d.transaction.toAccountId != filter.accountId) {
        return false;
      }
      if (filter.categoryId != null &&
          d.transaction.categoryId != filter.categoryId) {
        return false;
      }
      if (filter.type != null && d.transaction.type != filter.type) {
        return false;
      }
      return true;
    }).toList();

    final allDebts = allDebtsAsync.valueOrNull ?? const [];
    final filteredDebts = allDebts.where((de) {
      final dt = de.entry.dateTimeUtc;
      if (dt.isBefore(startUtc) || !dt.isBefore(endUtc)) return false;
      if (filter.accountId != null && de.entry.accountId != filter.accountId) {
        return false;
      }
      return true;
    }).toList();

    return AnalysisCalculator.compute(
      transactions: filteredTxs,
      debtEntries: filteredDebts,
      startLocal: startLocal,
      endExclusiveLocal: endExclusiveLocal,
    );
  });
});

/// Helper to drill down from an Analysis segment into the Transactions tab.
void drillIntoTransactions(
  WidgetRef ref, {
  required DateTime startLocal,
  required DateTime endExclusiveLocal,
  String? categoryId,
  String? accountId,
  String? type,
}) {
  ref.read(transactionFilterProvider.notifier).state = TransactionFilter(
    startUtc: AppDateUtils.localDayStartUtc(startLocal),
    endExclusiveUtc: AppDateUtils.localDayStartUtc(endExclusiveLocal),
    categoryId: categoryId,
    accountId: accountId,
    type: type,
  );
}
