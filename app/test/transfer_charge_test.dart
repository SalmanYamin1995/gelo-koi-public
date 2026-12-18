import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gelo_koi/core/constants/app_constants.dart';
import 'package:gelo_koi/core/database/app_database.dart';
import 'package:gelo_koi/core/database/seed_data.dart';
import 'package:gelo_koi/features/accounts/data/account_repository.dart';
import 'package:gelo_koi/features/transactions/data/transaction_repository.dart';
import 'package:gelo_koi/features/transactions/domain/transfer_charge_calculator.dart';

Account _makeAccount({
  required String id,
  required String name,
  required String type,
}) {
  final now = DateTime.utc(2026, 11, 29);
  return Account(
    id: id,
    name: name,
    type: type,
    initialBalancePaisa: 0,
    icon: 'wallet',
    colorHex: 0xFF0D9488,
    sortOrder: 0,
    isArchived: false,
    createdAt: now,
    updatedAt: now,
    deletedAt: null,
  );
}

void main() {
  final cash = _makeAccount(id: 'cash', name: 'Cash', type: AppConstants.accCash);
  final bkash = _makeAccount(
    id: 'bkash',
    name: 'bKash',
    type: AppConstants.accMobileBanking,
  );
  final bkashPersonal = _makeAccount(
    id: 'bkash2',
    name: 'bKash Personal',
    type: AppConstants.accMobileBanking,
  );
  final nagad = _makeAccount(
    id: 'nagad',
    name: 'Nagad',
    type: AppConstants.accMobileBanking,
  );
  final bank = _makeAccount(id: 'bank', name: 'Bank', type: AppConstants.accBank);

  group('TransferChargeCalculator', () {
    test('bKash to Cash charges 18.5/1,000 BDT', () {
      final rule = TransferChargeCalculator.ruleFor(bkash, cash);
      expect(rule, isNotNull);
      expect(rule!.ratePer10k, 185);

      // ৳1,000 -> ৳18.50 (1850 paisa)
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 100000,
          from: bkash,
          to: cash,
        ),
        1850,
      );

      // ৳500 -> ৳9.25 (925 paisa)
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 50000,
          from: bkash,
          to: cash,
        ),
        925,
      );

      // ৳50 -> ৳0.925 rounds half-up to ৳0.93 (93 paisa)
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 5000,
          from: bkashPersonal,
          to: cash,
        ),
        93,
      );
    });

    test('bKash to Bank charges 11/1,000 BDT', () {
      final rule = TransferChargeCalculator.ruleFor(bkash, bank);
      expect(rule, isNotNull);
      expect(rule!.ratePer10k, 110);

      // ৳1,000 -> ৳11.00 (1100 paisa)
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 100000,
          from: bkash,
          to: bank,
        ),
        1100,
      );

      // ৳500 -> ৳5.50 (550 paisa)
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 50000,
          from: bkash,
          to: bank,
        ),
        550,
      );

      // ৳10,000 -> ৳110.00 (11000 paisa)
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 1000000,
          from: bkashPersonal,
          to: bank,
        ),
        11000,
      );
    });

    test('Cash <-> Bank, Bank -> bKash, Cash -> bKash, and Nagad cost nothing by default', () {
      expect(TransferChargeCalculator.ruleFor(cash, bank), isNull);
      expect(TransferChargeCalculator.ruleFor(bank, cash), isNull);
      expect(TransferChargeCalculator.ruleFor(bank, bkash), isNull);
      expect(TransferChargeCalculator.ruleFor(cash, bkash), isNull);
      expect(TransferChargeCalculator.ruleFor(nagad, cash), isNull);
      expect(TransferChargeCalculator.ruleFor(bkash, bkash), isNull);

      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 100000,
          from: cash,
          to: bank,
        ),
        0,
      );
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 100000,
          from: bank,
          to: cash,
        ),
        0,
      );
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 100000,
          from: bank,
          to: bkash,
        ),
        0,
      );
    });

    test('zero or negative amount returns 0 charge', () {
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: 0,
          from: bkash,
          to: cash,
        ),
        0,
      );
      expect(
        TransferChargeCalculator.calculateChargePaisa(
          amountPaisa: -1000,
          from: bkash,
          to: bank,
        ),
        0,
      );
    });
  });

  group('Transfer charges persistence & balance updates', () {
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

    test('toggling transfer charge on and off updates balances cleanly', () async {
      final accounts = await accountRepo.getAccountsWithBalances();
      final cashAcc = accounts.firstWhere((a) => a.account.name == 'Cash').account;
      final bkashAcc = accounts.firstWhere((a) => a.account.name == 'bKash').account;
      final bankAcc = accounts.firstWhere((a) => a.account.name == 'Bank').account;

      await accountRepo.updateAccount(id: bkashAcc.id, initialBalancePaisa: 500000);

      // bKash -> Cash ৳1,000 with standard ৳18.50 charge
      final feeCash = TransferChargeCalculator.calculateChargePaisa(
        amountPaisa: 100000,
        from: bkashAcc,
        to: cashAcc,
      );
      expect(feeCash, 1850);

      final txId = await txRepo.createTransaction(
        type: AppConstants.txTransfer,
        amountPaisa: 100000,
        feePaisa: feeCash,
        accountId: bkashAcc.id,
        toAccountId: cashAcc.id,
        description: 'ATM cash out',
        dateTimeLocal: DateTime(2026, 11, 29, 9, 0),
      );

      // bKash: 500000 - 100000 - 1850 = 398150, Cash: +100000
      expect(await accountRepo.computeBalancePaisa(bkashAcc.id), 398150);
      expect(await accountRepo.computeBalancePaisa(cashAcc.id), 100000);

      // Edit transfer to disable charge (feePaisa = 0)
      await txRepo.updateTransaction(
        id: txId,
        type: AppConstants.txTransfer,
        amountPaisa: 100000,
        feePaisa: 0,
        accountId: bkashAcc.id,
        toAccountId: cashAcc.id,
        description: 'Free cash out',
        dateTimeLocal: DateTime(2026, 11, 29, 9, 0),
      );

      // bKash: 500000 - 100000 = 400000
      expect(await accountRepo.computeBalancePaisa(bkashAcc.id), 400000);

      // bKash -> Bank ৳2,000 with standard ৳22.00 charge (11/1,000)
      final feeBank = TransferChargeCalculator.calculateChargePaisa(
        amountPaisa: 200000,
        from: bkashAcc,
        to: bankAcc,
      );
      expect(feeBank, 2200);

      await txRepo.createTransaction(
        type: AppConstants.txTransfer,
        amountPaisa: 200000,
        feePaisa: feeBank,
        accountId: bkashAcc.id,
        toAccountId: bankAcc.id,
        dateTimeLocal: DateTime(2026, 11, 29, 10, 0),
      );

      // bKash: 400000 - 200000 - 2200 = 197800, Bank: +200000
      expect(await accountRepo.computeBalancePaisa(bkashAcc.id), 197800);
      expect(await accountRepo.computeBalancePaisa(bankAcc.id), 200000);
    });
  });
}
