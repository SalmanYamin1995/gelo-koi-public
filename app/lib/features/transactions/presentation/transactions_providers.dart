import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../debts/domain/debt_models.dart';
import '../../debts/presentation/debts_providers.dart';
import '../data/transaction_repository.dart';
import '../domain/transaction_models.dart';

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepository(ref.watch(appDatabaseProvider));
});

final transactionFilterProvider = StateProvider<TransactionFilter>((ref) {
  return const TransactionFilter();
});

final filteredTransactionsProvider =
    StreamProvider<List<TransactionDetail>>((ref) {
  final filter = ref.watch(transactionFilterProvider);
  return ref.watch(transactionRepositoryProvider).watchTransactions(filter);
});

final filteredLedgerEntriesProvider =
    Provider<AsyncValue<List<LedgerEntry>>>((ref) {
  final filter = ref.watch(transactionFilterProvider);
  final txAsync = ref.watch(filteredTransactionsProvider);
  final debtsAsync = ref.watch(allDebtEntriesProvider);

  if ((txAsync.isLoading && !txAsync.hasValue) ||
      (debtsAsync.isLoading && !debtsAsync.hasValue)) {
    return const AsyncValue.loading();
  }
  if (txAsync.hasError && !txAsync.hasValue) {
    return AsyncValue.error(txAsync.error!, txAsync.stackTrace!);
  }
  if (debtsAsync.hasError && !debtsAsync.hasValue) {
    return AsyncValue.error(debtsAsync.error!, debtsAsync.stackTrace!);
  }

  final txs = txAsync.valueOrNull ?? const <TransactionDetail>[];
  final debts = debtsAsync.valueOrNull ?? const <DebtEntryDetail>[];

  return AsyncValue.data(
    mergeAndFilterLedgerEntries(
      transactions: txs,
      debtEntries: debts,
      filter: filter,
    ),
  );
});

final allTransactionsProvider = StreamProvider<List<TransactionDetail>>((ref) {
  return ref.watch(transactionRepositoryProvider).watchTransactions();
});
