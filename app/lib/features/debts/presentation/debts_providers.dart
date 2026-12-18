import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../data/debt_repository.dart';
import '../domain/debt_models.dart';

final debtRepositoryProvider = Provider<DebtRepository>((ref) {
  return DebtRepository(ref.watch(appDatabaseProvider));
});

final peopleProvider = StreamProvider<List<Person>>((ref) {
  return ref.watch(debtRepositoryProvider).watchPeople();
});

final debtDashboardProvider = StreamProvider<DebtDashboardSummary>((ref) {
  return ref.watch(debtRepositoryProvider).watchDebtDashboard();
});

final personDebtEntriesProvider =
    StreamProvider.family<List<DebtEntryDetail>, String>((ref, personId) {
  return ref
      .watch(debtRepositoryProvider)
      .watchDebtEntries(personId: personId);
});

final allDebtEntriesProvider = StreamProvider<List<DebtEntryDetail>>((ref) {
  return ref.watch(debtRepositoryProvider).watchDebtEntries();
});
