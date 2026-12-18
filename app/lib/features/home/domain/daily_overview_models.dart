import '../../../core/constants/app_constants.dart';
import '../../../core/utils/date_utils.dart';
import '../../accounts/domain/account_models.dart';
import '../../debts/domain/debt_models.dart';
import '../../transactions/domain/transaction_models.dart';

enum HomePeriodMode { day, week, month }

class AccountDayDelta {
  const AccountDayDelta({
    required this.accountId,
    required this.accountName,
    required this.colorHex,
    required this.netDeltaPaisa,
  });

  final String accountId;
  final String accountName;
  final int colorHex;
  final int netDeltaPaisa;
}

class DailyOverviewSummary {
  const DailyOverviewSummary({
    required this.localDay,
    required this.incomePaisa,
    required this.expensePaisa,
    required this.closingBalancePaisa,
    required this.accountDeltas,
    required this.transactions,
    this.debtEntries = const [],
  });

  final DateTime localDay;
  final int incomePaisa;
  final int expensePaisa;
  final int closingBalancePaisa;
  final List<AccountDayDelta> accountDeltas;
  final List<TransactionDetail> transactions;
  final List<DebtEntryDetail> debtEntries;

  /// Net change (income - expense, transfers excluded).
  int get netChangePaisa => incomePaisa - expensePaisa;

  bool get hasActivity =>
      transactions.isNotEmpty ||
      debtEntries.isNotEmpty ||
      accountDeltas.isNotEmpty;
}

class DailyOverviewBuilder {
  DailyOverviewBuilder._();

  /// Computes per-day summaries (with end-of-day closing balance and per-account
  /// net change breakdown) for all days in `[startLocal, endExclusiveLocal)`.
  static List<DailyOverviewSummary> build({
    required List<AccountWithBalance> accounts,
    required List<TransactionDetail> allTransactions,
    required List<DebtEntryDetail> allDebts,
    required DateTime startLocal,
    required DateTime endExclusiveLocal,
  }) {
    final accMap = {for (final a in accounts) a.account.id: a.account};

    // Total opening balance before startLocal
    var runningBalance = accounts.fold<int>(
      0,
      (sum, a) => sum + a.account.initialBalancePaisa,
    );

    final startUtc = AppDateUtils.localDayStartUtc(startLocal);
    final endUtc = AppDateUtils.localDayStartUtc(endExclusiveLocal);

    // Group in-range transactions & debts by local day
    final txByDay = <DateTime, List<TransactionDetail>>{};
    final debtByDay = <DateTime, List<DebtEntryDetail>>{};

    for (final d in allTransactions) {
      final dt = d.transaction.dateTimeUtc;
      if (dt.isBefore(startUtc)) {
        // Apply effect to opening balance (transfers net to 0 across total balance)
        if (d.transaction.type == AppConstants.txIncome) {
          runningBalance += d.transaction.amountPaisa;
        } else if (d.transaction.type == AppConstants.txExpense) {
          runningBalance -= d.transaction.amountPaisa;
        }
      } else if (dt.isBefore(endUtc)) {
        final day = AppDateUtils.toLocalDay(dt);
        txByDay.putIfAbsent(day, () => []).add(d);
      }
    }

    for (final de in allDebts) {
      if (!de.entry.affectsBalance) continue;
      final dt = de.entry.dateTimeUtc;
      final signed = (de.entry.type == AppConstants.debtCollected ||
              de.entry.type == AppConstants.debtBorrowed)
          ? de.entry.amountPaisa
          : -de.entry.amountPaisa;
      if (dt.isBefore(startUtc)) {
        runningBalance += signed;
      } else if (dt.isBefore(endUtc)) {
        final day = AppDateUtils.toLocalDay(dt);
        debtByDay.putIfAbsent(day, () => []).add(de);
      }
    }

    final summaries = <DailyOverviewSummary>[];
    var cur = DateTime(startLocal.year, startLocal.month, startLocal.day);
    while (cur.isBefore(endExclusiveLocal)) {
      final dayTxs = txByDay[cur] ?? const [];
      final dayDebts = debtByDay[cur] ?? const [];

      var income = 0;
      var expense = 0;
      final perAccDelta = <String, int>{};

      for (final d in dayTxs) {
        final tx = d.transaction;
        if (tx.type == AppConstants.txIncome) {
          income += tx.amountPaisa;
          runningBalance += tx.amountPaisa;
          perAccDelta[tx.accountId] =
              (perAccDelta[tx.accountId] ?? 0) + tx.amountPaisa;
        } else if (tx.type == AppConstants.txExpense) {
          expense += tx.amountPaisa;
          runningBalance -= tx.amountPaisa;
          perAccDelta[tx.accountId] =
              (perAccDelta[tx.accountId] ?? 0) - tx.amountPaisa;
        } else if (tx.type == AppConstants.txTransfer) {
          perAccDelta[tx.accountId] =
              (perAccDelta[tx.accountId] ?? 0) - tx.amountPaisa;
          if (tx.toAccountId != null) {
            perAccDelta[tx.toAccountId!] =
                (perAccDelta[tx.toAccountId!] ?? 0) + tx.amountPaisa;
          }
        }
      }

      for (final de in dayDebts) {
        final signed = (de.entry.type == AppConstants.debtCollected ||
                de.entry.type == AppConstants.debtBorrowed)
            ? de.entry.amountPaisa
            : -de.entry.amountPaisa;
        runningBalance += signed;
        perAccDelta[de.entry.accountId] =
            (perAccDelta[de.entry.accountId] ?? 0) + signed;
      }

      final accountDeltas = perAccDelta.entries.where((e) => e.value != 0).map(
        (e) {
          final acc = accMap[e.key];
          return AccountDayDelta(
            accountId: e.key,
            accountName: acc?.name ?? 'Account',
            colorHex: acc?.colorHex ?? 0xFF475569,
            netDeltaPaisa: e.value,
          );
        },
      ).toList();

      summaries.add(
        DailyOverviewSummary(
          localDay: cur,
          incomePaisa: income,
          expensePaisa: expense,
          closingBalancePaisa: runningBalance,
          accountDeltas: accountDeltas,
          transactions: dayTxs,
          debtEntries: dayDebts,
        ),
      );

      cur = DateTime(cur.year, cur.month, cur.day + 1);
    }

    return summaries.reversed.toList();
  }
}
