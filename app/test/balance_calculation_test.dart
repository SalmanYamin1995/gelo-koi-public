import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gelo_koi/core/constants/app_constants.dart';
import 'package:gelo_koi/core/database/app_database.dart';
import 'package:gelo_koi/core/database/seed_data.dart';
import 'package:gelo_koi/core/utils/money_formatter.dart';
import 'package:gelo_koi/features/accounts/data/account_repository.dart';
import 'package:gelo_koi/features/accounts/domain/account_models.dart';
import 'package:gelo_koi/features/transactions/data/transaction_repository.dart';

void main() {
  late AppDatabase db;
  late AccountRepository accountRepo;
  late TransactionRepository txRepo;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureSeeded(db);
    accountRepo = AccountRepository(db);
    txRepo = TransactionRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('MoneyFormatter parses and formats strictly as integer paisa', () {
    expect(MoneyFormatter.parseToPaisa('1250.50'), 125050);
    expect(MoneyFormatter.parseToPaisa('৳ 1,00,000.05'), 10000005);
    expect(MoneyFormatter.parseToPaisa('0'), 0);
    expect(MoneyFormatter.parseToPaisa('-50', allowNegative: false), isNull);
    expect(MoneyFormatter.parseToPaisa('-50.25', allowNegative: true), -5025);
    expect(MoneyFormatter.format(125050, numberLocale: 'en_IN'), '৳1,250.50');
    expect(MoneyFormatter.format(10000000, numberLocale: 'en_IN'), '৳1,00,000');
  });

  test('Derived balances handle income, expense, transfer + fee, soft delete & undo', () async {
    final accounts = await accountRepo.getAccountsWithBalances();
    final cash = accounts.firstWhere((a) => a.account.name == 'Cash').account;
    final bkash = accounts.firstWhere((a) => a.account.name == 'bKash').account;

    // Set Cash initial balance = ৳1,000.00 (100000 paisa)
    await accountRepo.updateAccount(id: cash.id, initialBalancePaisa: 100000);

    // Income +৳500.00 to Cash
    await txRepo.createTransaction(
      type: AppConstants.txIncome,
      amountPaisa: 50000,
      accountId: cash.id,
      dateTimeLocal: DateTime(2026, 11, 10, 10, 0),
    );

    // Expense -৳200.50 from Cash
    await txRepo.createTransaction(
      type: AppConstants.txExpense,
      amountPaisa: 20050,
      accountId: cash.id,
      dateTimeLocal: DateTime(2026, 11, 10, 12, 0),
    );

    // Transfer ৳300.00 Cash -> bKash with ৳5.50 fee (recorded as linked expense)
    final transferId = await txRepo.createTransaction(
      type: AppConstants.txTransfer,
      amountPaisa: 30000,
      feePaisa: 550,
      accountId: cash.id,
      toAccountId: bkash.id,
      dateTimeLocal: DateTime(2026, 11, 10, 14, 0),
    );

    // Cash = 100000 + 50000 - 20050 - 30000 - 550 = 99400
    // bKash = 0 + 30000 = 30000
    expect(await accountRepo.computeBalancePaisa(cash.id), 99400);
    expect(await accountRepo.computeBalancePaisa(bkash.id), 30000);

    // Soft delete transfer -> reverses both transfer and linked fee
    await txRepo.softDeleteTransaction(transferId);
    expect(await accountRepo.computeBalancePaisa(cash.id), 129950);
    expect(await accountRepo.computeBalancePaisa(bkash.id), 0);

    // Undo restore -> restores both transfer and linked fee
    await txRepo.restoreTransaction(transferId);
    expect(await accountRepo.computeBalancePaisa(cash.id), 99400);
    expect(await accountRepo.computeBalancePaisa(bkash.id), 30000);
  });

  test('Balance adjustment creates adjustment transaction without editing history', () async {
    final accounts = await accountRepo.getAccountsWithBalances();
    final cash = accounts.firstWhere((a) => a.account.name == 'Cash').account;

    await accountRepo.updateAccount(id: cash.id, initialBalancePaisa: 50000);
    expect(await accountRepo.computeBalancePaisa(cash.id), 50000);

    // Real balance is ৳450 -> creates ৳50 expense adjustment
    await accountRepo.createBalanceAdjustment(
      accountId: cash.id,
      actualBalancePaisa: 45000,
      note: 'Wallet recount',
    );
    expect(await accountRepo.computeBalancePaisa(cash.id), 45000);

    // Real balance is ৳600 -> creates ৳150 income adjustment
    await accountRepo.createBalanceAdjustment(
      accountId: cash.id,
      actualBalancePaisa: 60000,
    );
    expect(await accountRepo.computeBalancePaisa(cash.id), 60000);

    // Account in use is archived safely instead of deleted
    final deleteRes = await accountRepo.safeDeleteAccount(cash.id);
    expect(deleteRes, SafeDeleteResult.archived);
  });
}
