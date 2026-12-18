import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../data/account_repository.dart';
import '../domain/account_models.dart';

final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  return AccountRepository(ref.watch(appDatabaseProvider));
});

final accountsWithBalancesProvider =
    StreamProvider<List<AccountWithBalance>>((ref) {
  return ref.watch(accountRepositoryProvider).watchAccountsWithBalances();
});

final allAccountsWithBalancesProvider =
    StreamProvider<List<AccountWithBalance>>((ref) {
  return ref
      .watch(accountRepositoryProvider)
      .watchAccountsWithBalances(includeArchived: true);
});
