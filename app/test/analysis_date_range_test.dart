import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gelo_koi/core/constants/app_constants.dart';
import 'package:gelo_koi/core/database/app_database.dart';
import 'package:gelo_koi/core/database/seed_data.dart';
import 'package:gelo_koi/core/services/backup_service.dart';
import 'package:gelo_koi/features/accounts/data/account_repository.dart';
import 'package:gelo_koi/features/analysis/domain/analysis_calculator.dart';
import 'package:gelo_koi/features/categories/data/category_repository.dart';
import 'package:gelo_koi/features/transactions/data/transaction_repository.dart';
import 'package:gelo_koi/features/transport/data/transport_repository.dart';

void main() {
  test('Date range presets resolve accurately with custom week start day', () {
    // 2026-11-28 is a Saturday
    final anchor = DateTime(2026, 11, 28, 14, 30);

    final (satStart, satEnd) = AnalysisCalculator.resolveDateRange(
      preset: AnalysisDatePreset.thisWeek,
      nowLocal: anchor,
      weekStartDay: DateTime.saturday,
    );
    expect(satStart, DateTime(2026, 11, 28));
    expect(satEnd, DateTime(2026, 12, 5));

    final (monStart, monEnd) = AnalysisCalculator.resolveDateRange(
      preset: AnalysisDatePreset.thisWeek,
      nowLocal: anchor,
      weekStartDay: DateTime.monday,
    );
    expect(monStart, DateTime(2026, 11, 23));
    expect(monEnd, DateTime(2026, 11, 30));

    final (lastMStart, lastMEnd) = AnalysisCalculator.resolveDateRange(
      preset: AnalysisDatePreset.lastMonth,
      nowLocal: anchor,
    );
    expect(lastMStart, DateTime(2026, 10, 1));
    expect(lastMEnd, DateTime(2026, 11, 1));
  });

  test('Analysis computes totals, savings rate, transport insights, and excludes transfers', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureSeeded(db);

    final accRepo = AccountRepository(db);
    final catRepo = CategoryRepository(db);
    final txRepo = TransactionRepository(db);
    final transportRepo = TransportRepository(db);

    final accounts = await accRepo.getAccountsWithBalances();
    final cash = accounts.firstWhere((a) => a.account.name == 'Cash').account;
    final bank = accounts.firstWhere((a) => a.account.name == 'Bank').account;
    final transportCat =
        (await catRepo.getBySystemKey(AppConstants.sysKeyTransport))!;
    final methods = await transportRepo.watchMethods().first;
    final rickshaw = methods.firstWhere((m) => m.name == 'Rickshaw');
    final locations = await transportRepo.watchLocations().first;
    final home = locations.firstWhere((l) => l.name == 'Home');
    final uni = locations.firstWhere((l) => l.name == 'University');

    // Income ৳1000
    await txRepo.createTransaction(
      type: AppConstants.txIncome,
      amountPaisa: 100000,
      accountId: bank.id,
      dateTimeLocal: DateTime(2026, 11, 5, 9, 0),
    );
    // Transport trip 1: ৳60
    await txRepo.createTransaction(
      type: AppConstants.txExpense,
      amountPaisa: 6000,
      accountId: cash.id,
      categoryId: transportCat.id,
      transportFromLocationId: home.id,
      transportToLocationId: uni.id,
      transportMethodId: rickshaw.id,
      dateTimeLocal: DateTime(2026, 11, 6, 8, 30),
    );
    // Transport trip 2: ৳80
    await txRepo.createTransaction(
      type: AppConstants.txExpense,
      amountPaisa: 8000,
      accountId: cash.id,
      categoryId: transportCat.id,
      transportFromLocationId: home.id,
      transportToLocationId: uni.id,
      transportMethodId: rickshaw.id,
      dateTimeLocal: DateTime(2026, 11, 7, 8, 30),
    );
    // Transfer ৳500 Bank -> Cash (excluded from income/expense)
    await txRepo.createTransaction(
      type: AppConstants.txTransfer,
      amountPaisa: 50000,
      accountId: bank.id,
      toAccountId: cash.id,
      dateTimeLocal: DateTime(2026, 11, 7, 12, 0),
    );

    final allTx = await txRepo.watchTransactions().first;
    final report = AnalysisCalculator.compute(
      transactions: allTx,
      debtEntries: const [],
      startLocal: DateTime(2026, 11, 1),
      endExclusiveLocal: DateTime(2026, 12, 1),
    );

    expect(report.totalIncomePaisa, 100000);
    expect(report.totalExpensePaisa, 14000);
    expect(report.netPaisa, 86000);
    expect(report.savingsRateBasisPoints, 8600); // 86.00%
    expect(report.biggestSpendingDay?.$2, 8000);
    expect(report.transportByMethod.single.methodName, 'Rickshaw');
    expect(report.transportByMethod.single.totalPaisa, 14000);
    expect(report.transportRoutes.single.routeLabel, 'Home → University');
    expect(report.transportRoutes.single.avgCostPaisa, 7000);

    // Verify JSON backup export + idempotent import (0 duplicates)
    final backup = BackupService(db);
    final jsonStr = await backup.exportFullJsonString();
    final importSummary = await backup.importFullJsonString(jsonStr);
    expect(importSummary.insertedCount, 0);
    expect(importSummary.skippedCount, greaterThan(0));

    await db.close();
  });
}
