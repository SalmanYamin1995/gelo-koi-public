import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gelo_koi/core/constants/app_constants.dart';
import 'package:gelo_koi/core/database/app_database.dart';
import 'package:gelo_koi/core/database/seed_data.dart';
import 'package:gelo_koi/features/accounts/data/account_repository.dart';
import 'package:gelo_koi/features/analysis/domain/analysis_calculator.dart';
import 'package:gelo_koi/features/debts/data/debt_repository.dart';
import 'package:gelo_koi/features/home/domain/daily_overview_models.dart';
import 'package:gelo_koi/features/transactions/data/transaction_repository.dart';
import 'package:gelo_koi/features/transactions/domain/transaction_models.dart';

void main() {
  late AppDatabase db;
  late AccountRepository accountRepo;
  late DebtRepository debtRepo;
  late TransactionRepository txRepo;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureSeeded(db);
    accountRepo = AccountRepository(db);
    debtRepo = DebtRepository(db);
    txRepo = TransactionRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('Bidirectional debts with same person net correctly and update account balances', () async {
    final accounts = await accountRepo.getAccountsWithBalances();
    final cash = accounts.firstWhere((a) => a.account.name == 'Cash').account;
    await accountRepo.updateAccount(id: cash.id, initialBalancePaisa: 200000); // ৳2000

    final rahimId = await debtRepo.createPerson(name: 'Rahim');
    final karimId = await debtRepo.createPerson(name: 'Karim');

    // Lent ৳1000 to Rahim (Cash -1000)
    await debtRepo.createDebtEntry(
      personId: rahimId,
      accountId: cash.id,
      type: AppConstants.debtLent,
      amountPaisa: 100000,
      dateTimeLocal: DateTime(2026, 11, 1),
    );
    // Collected ৳300 from Rahim (Cash +300)
    await debtRepo.createDebtEntry(
      personId: rahimId,
      accountId: cash.id,
      type: AppConstants.debtCollected,
      amountPaisa: 30000,
      dateTimeLocal: DateTime(2026, 11, 2),
    );
    // Borrowed ৳500 from Rahim (Cash +500)
    await debtRepo.createDebtEntry(
      personId: rahimId,
      accountId: cash.id,
      type: AppConstants.debtBorrowed,
      amountPaisa: 50000,
      dateTimeLocal: DateTime(2026, 11, 3),
    );
    // Repaid ৳100 to Rahim (Cash -100)
    await debtRepo.createDebtEntry(
      personId: rahimId,
      accountId: cash.id,
      type: AppConstants.debtRepaid,
      amountPaisa: 10000,
      dateTimeLocal: DateTime(2026, 11, 4),
    );

    // Borrowed ৳800 from Karim (Cash +800)
    await debtRepo.createDebtEntry(
      personId: karimId,
      accountId: cash.id,
      type: AppConstants.debtBorrowed,
      amountPaisa: 80000,
      dateTimeLocal: DateTime(2026, 11, 5),
    );

    // Cash = 200000 - 100000 + 30000 + 50000 - 10000 + 80000 = 250000
    expect(await accountRepo.computeBalancePaisa(cash.id), 250000);

    final dash = await debtRepo.watchDebtDashboard().first;
    // Rahim net = (1000 - 300) - (500 - 100) = +300 (30000 paisa owed to me)
    // Karim net = -800 (-80000 paisa I owe)
    expect(dash.totalOwedToMePaisa, 30000);
    expect(dash.totalIOwePaisa, 80000);
    // Sorted by absolute amount descending: Karim (800) first, Rahim (300) second
    expect(dash.people.first.person.name, 'Karim');
    expect(dash.people.first.netOwedToMePaisa, -80000);
    expect(dash.people[1].person.name, 'Rahim');
    expect(dash.people[1].netOwedToMePaisa, 30000);

    // Debt movements are excluded from income/expense analysis
    final txs = await txRepo.watchTransactions().first;
    final debts = await debtRepo.watchDebtEntries().first;
    final report = AnalysisCalculator.compute(
      transactions: txs,
      debtEntries: debts,
      startLocal: DateTime(2026, 11, 1),
      endExclusiveLocal: DateTime(2026, 12, 1),
    );
    expect(report.totalIncomePaisa, 0);
    expect(report.totalExpensePaisa, 0);
    expect(report.debtSummary.lentPaisa, 100000);
    expect(report.debtSummary.borrowedPaisa, 130000);
  });

  test('History-only debt entries (affectsBalance: false) track debt without changing account balances', () async {
    final accounts = await accountRepo.getAccountsWithBalances();
    final cash = accounts.firstWhere((a) => a.account.name == 'Cash').account;
    await accountRepo.updateAccount(id: cash.id, initialBalancePaisa: 100000); // ৳1000

    final rahimId = await debtRepo.createPerson(name: 'Rahim');

    // Add a history-only lent debt of ৳400 (balance already reflects it)
    final entryId = await debtRepo.createDebtEntry(
      personId: rahimId,
      accountId: cash.id,
      type: AppConstants.debtLent,
      amountPaisa: 40000,
      dateTimeLocal: DateTime(2026, 11, 10),
      affectsBalance: false,
    );

    // Account balance remains unchanged at ৳1000 (both direct & stream queries)
    expect(await accountRepo.computeBalancePaisa(cash.id), 100000);
    final updatedAccounts = await accountRepo.getAccountsWithBalances();
    final cashBalance = updatedAccounts
        .firstWhere((a) => a.account.id == cash.id)
        .balancePaisa;
    expect(cashBalance, 100000);

    // Debt dashboard still reflects Rahim owes ৳400
    final dash = await debtRepo.watchDebtDashboard().first;
    expect(dash.totalOwedToMePaisa, 40000);
    expect(dash.people.first.netOwedToMePaisa, 40000);

    // Toggling affectsBalance to true updates account balance to ৳600
    await debtRepo.updateDebtEntry(
      id: entryId,
      personId: rahimId,
      accountId: cash.id,
      type: AppConstants.debtLent,
      amountPaisa: 40000,
      dateTimeLocal: DateTime(2026, 11, 10),
      affectsBalance: true,
    );
    expect(await accountRepo.computeBalancePaisa(cash.id), 60000);
  });

  test('Balance-affecting debt entries appear in Home daily overview and Transactions ledger', () async {
    final accounts = await accountRepo.getAccountsWithBalances();
    final cash = accounts.firstWhere((a) => a.account.name == 'Cash').account;
    final bkash = accounts.firstWhere((a) => a.account.name == 'bKash').account;
    final rahimId = await debtRepo.createPerson(name: 'Rahim');

    // Regular expense on Nov 12 at 10:00
    await txRepo.createTransaction(
      type: AppConstants.txExpense,
      amountPaisa: 15000,
      accountId: cash.id,
      description: 'Lunch',
      dateTimeLocal: DateTime(2026, 11, 12, 10, 0),
    );

    // Balance-affecting debt on Nov 12 at 14:00
    await debtRepo.createDebtEntry(
      personId: rahimId,
      accountId: bkash.id,
      type: AppConstants.debtLent,
      amountPaisa: 50000,
      dateTimeLocal: DateTime(2026, 11, 12, 14, 0),
      affectsBalance: true,
      note: 'Emergency loan',
    );

    // History-only debt on Nov 12 at 16:00 (must NOT appear in Home or Txns)
    await debtRepo.createDebtEntry(
      personId: rahimId,
      accountId: cash.id,
      type: AppConstants.debtBorrowed,
      amountPaisa: 20000,
      dateTimeLocal: DateTime(2026, 11, 12, 16, 0),
      affectsBalance: false,
      note: 'Old record',
    );

    final updatedAccounts = await accountRepo.getAccountsWithBalances();
    final allTxs = await txRepo.watchTransactions().first;
    final allDebts = await debtRepo.watchDebtEntries().first;

    // Home daily overview should only include the balance-affecting debt entry
    final summaries = DailyOverviewBuilder.build(
      accounts: updatedAccounts,
      allTransactions: allTxs,
      allDebts: allDebts,
      startLocal: DateTime(2026, 11, 12),
      endExclusiveLocal: DateTime(2026, 11, 13),
    );
    expect(summaries, hasLength(1));
    final nov12 = summaries.first;
    expect(nov12.hasActivity, isTrue);
    expect(nov12.transactions, hasLength(1));
    expect(nov12.debtEntries, hasLength(1));
    expect(nov12.debtEntries.first.displayTitle, 'Lent to Rahim');
    expect(nov12.debtEntries.first.signedAmountPaisa, -50000);

    // Transactions ledger merges & sorts newest-first, skipping history-only debt
    final mergedAll = mergeAndFilterLedgerEntries(
      transactions: allTxs,
      debtEntries: allDebts,
    );
    expect(mergedAll, hasLength(2));
    expect(mergedAll[0], isA<DebtLedgerEntry>());
    expect(mergedAll[1], isA<TransactionLedgerEntry>());

    // Debt type filter returns only the balance-affecting debt
    final debtFilter = const TransactionFilter(type: AppConstants.txDebt);
    final debtFilteredTxs = await txRepo.watchTransactions(debtFilter).first;
    final onlyDebts = mergeAndFilterLedgerEntries(
      transactions: debtFilteredTxs,
      debtEntries: allDebts,
      filter: debtFilter,
    );
    expect(onlyDebts, hasLength(1));
    expect(onlyDebts.first, isA<DebtLedgerEntry>());

    // Search query matches debt entries
    final searchFilter = const TransactionFilter(searchQuery: 'rahim');
    final searchTxs = await txRepo.watchTransactions(searchFilter).first;
    final searchResults = mergeAndFilterLedgerEntries(
      transactions: searchTxs,
      debtEntries: allDebts,
      filter: searchFilter,
    );
    expect(searchResults, hasLength(1));
    expect(searchResults.first, isA<DebtLedgerEntry>());

    final accFilter = TransactionFilter(accountId: cash.id);
    final accTxs = await txRepo.watchTransactions(accFilter).first;
    final accResults = mergeAndFilterLedgerEntries(
      transactions: accTxs,
      debtEntries: allDebts,
      filter: accFilter,
    );
    expect(accResults, hasLength(1));
    expect(accResults.first, isA<TransactionLedgerEntry>());
  });
}
