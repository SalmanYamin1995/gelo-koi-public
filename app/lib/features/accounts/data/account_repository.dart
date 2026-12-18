import 'package:drift/drift.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/id_generator.dart';
import '../domain/account_models.dart';

class AccountRepository {
  AccountRepository(this._db);

  final AppDatabase _db;

  /// Reactive stream of all non-deleted accounts with DERIVED current balances.
  /// Formula: initialBalancePaisa + SUM(tx effects) + SUM(debt effects).
  Stream<List<AccountWithBalance>> watchAccountsWithBalances({
    bool includeArchived = false,
  }) {
    final archivedFilter = includeArchived ? '' : 'AND a.is_archived = 0';
    final query = _db.customSelect(
      '''
      SELECT
        a.*,
        a.initial_balance_paisa
        + COALESCE((
            SELECT SUM(
              CASE
                WHEN t.type = 'income' AND t.account_id = a.id THEN t.amount_paisa
                WHEN t.type = 'expense' AND t.account_id = a.id THEN -t.amount_paisa
                WHEN t.type = 'transfer' AND t.account_id = a.id THEN -t.amount_paisa
                WHEN t.type = 'transfer' AND t.to_account_id = a.id THEN t.amount_paisa
                ELSE 0
              END
            )
            FROM transactions t
            WHERE t.deleted_at IS NULL
              AND (t.account_id = a.id OR t.to_account_id = a.id)
          ), 0)
        + COALESCE((
            SELECT SUM(
              CASE
                WHEN d.type IN ('collected', 'borrowed') THEN d.amount_paisa
                WHEN d.type IN ('lent', 'repaid') THEN -d.amount_paisa
                ELSE 0
              END
            )
            FROM debt_entries d
            WHERE d.deleted_at IS NULL
              AND d.affects_balance = 1
              AND d.account_id = a.id
          ), 0) AS derived_balance_paisa
      FROM accounts a
      WHERE a.deleted_at IS NULL $archivedFilter
      ORDER BY a.sort_order ASC, a.created_at ASC
      ''',
      readsFrom: {_db.accounts, _db.transactions, _db.debtEntries},
    );

    return query.watch().map((rows) {
      return rows.map((row) {
        final account = _db.accounts.map(row.data);
        final balance = row.read<int>('derived_balance_paisa');
        return AccountWithBalance(account: account, balancePaisa: balance);
      }).toList();
    });
  }

  Future<List<AccountWithBalance>> getAccountsWithBalances({
    bool includeArchived = false,
  }) {
    return watchAccountsWithBalances(includeArchived: includeArchived).first;
  }

  /// Computes an account's derived balance up to [upToUtcExclusive] (or current if null).
  Future<int> computeBalancePaisa(
    String accountId, {
    DateTime? upToUtcExclusive,
  }) async {
    final acc = await (_db.select(_db.accounts)
          ..where((t) => t.id.equals(accountId) & t.deletedAt.isNull()))
        .getSingleOrNull();
    if (acc == null) return 0;

    final variables = <Variable<Object>>[
      Variable.withString(accountId),
      Variable.withString(accountId),
      Variable.withString(accountId),
      Variable.withString(accountId),
      Variable.withString(accountId),
      Variable.withString(accountId),
    ];

    String txTimeClause = '';
    if (upToUtcExclusive != null) {
      txTimeClause = 'AND t.date_time_utc < ?';
      variables.add(Variable.withDateTime(upToUtcExclusive.toUtc()));
    }

    final txRow = await _db.customSelect(
      '''
      SELECT COALESCE(SUM(
        CASE
          WHEN t.type = 'income' AND t.account_id = ? THEN t.amount_paisa
          WHEN t.type = 'expense' AND t.account_id = ? THEN -t.amount_paisa
          WHEN t.type = 'transfer' AND t.account_id = ? THEN -t.amount_paisa
          WHEN t.type = 'transfer' AND t.to_account_id = ? THEN t.amount_paisa
          ELSE 0
        END
      ), 0) AS tx_delta
      FROM transactions t
      WHERE t.deleted_at IS NULL
        AND (t.account_id = ? OR t.to_account_id = ?)
        $txTimeClause
      ''',
      variables: variables,
    ).getSingle();

    final debtVars = <Variable<Object>>[Variable.withString(accountId)];
    String debtTimeClause = '';
    if (upToUtcExclusive != null) {
      debtTimeClause = 'AND d.date_time_utc < ?';
      debtVars.add(Variable.withDateTime(upToUtcExclusive.toUtc()));
    }

    final debtRow = await _db.customSelect(
      '''
      SELECT COALESCE(SUM(
        CASE
          WHEN d.type IN ('collected', 'borrowed') THEN d.amount_paisa
          WHEN d.type IN ('lent', 'repaid') THEN -d.amount_paisa
          ELSE 0
        END
      ), 0) AS debt_delta
      FROM debt_entries d
      WHERE d.deleted_at IS NULL
        AND d.affects_balance = 1
        AND d.account_id = ?
        $debtTimeClause
      ''',
      variables: debtVars,
    ).getSingle();

    return acc.initialBalancePaisa +
        txRow.read<int>('tx_delta') +
        debtRow.read<int>('debt_delta');
  }

  /// Computes total balance across all active accounts up to [upToUtcExclusive].
  Future<int> computeTotalBalancePaisa({DateTime? upToUtcExclusive}) async {
    final accs = await (_db.select(_db.accounts)
          ..where((t) => t.deletedAt.isNull()))
        .get();
    var sum = 0;
    for (final acc in accs) {
      sum += await computeBalancePaisa(
        acc.id,
        upToUtcExclusive: upToUtcExclusive,
      );
    }
    return sum;
  }

  Future<String> createAccount({
    required String name,
    required String type,
    required int initialBalancePaisa,
    String icon = 'wallet',
    int colorHex = 0xFF0D9488,
  }) async {
    final now = DateTime.now().toUtc();
    final id = generateId();
    final count = await _db.accounts.count().getSingle();
    await _db.into(_db.accounts).insert(
          AccountsCompanion.insert(
            id: id,
            name: name.trim(),
            type: type,
            initialBalancePaisa: Value(initialBalancePaisa),
            icon: Value(icon),
            colorHex: Value(colorHex),
            sortOrder: Value(count),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> updateAccount({
    required String id,
    String? name,
    String? type,
    int? initialBalancePaisa,
    String? icon,
    int? colorHex,
    bool? isArchived,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.accounts)..where((t) => t.id.equals(id))).write(
      AccountsCompanion(
        name: name != null ? Value(name.trim()) : const Value.absent(),
        type: type != null ? Value(type) : const Value.absent(),
        initialBalancePaisa: initialBalancePaisa != null
            ? Value(initialBalancePaisa)
            : const Value.absent(),
        icon: icon != null ? Value(icon) : const Value.absent(),
        colorHex: colorHex != null ? Value(colorHex) : const Value.absent(),
        isArchived:
            isArchived != null ? Value(isArchived) : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
  }

  /// Creates an adjustment transaction so the derived balance matches [actualBalancePaisa]
  /// without mutating historical transactions or initial balance.
  Future<String?> createBalanceAdjustment({
    required String accountId,
    required int actualBalancePaisa,
    String? note,
  }) async {
    return _db.transaction(() async {
      final current = await computeBalancePaisa(accountId);
      final delta = actualBalancePaisa - current;
      if (delta == 0) return null;

      final now = DateTime.now().toUtc();
      final id = generateId();
      final type = delta > 0 ? AppConstants.txIncome : AppConstants.txExpense;
      final desc = (note == null || note.trim().isEmpty)
          ? 'Balance adjustment'
          : 'Balance adjustment: ${note.trim()}';

      await _db.into(_db.transactions).insert(
            TransactionsCompanion.insert(
              id: id,
              type: type,
              amountPaisa: delta.abs(),
              accountId: accountId,
              description: Value(desc),
              dateTimeUtc: now,
              isAdjustment: const Value(true),
              createdAt: now,
              updatedAt: now,
            ),
          );
      return id;
    });
  }

  /// Safely deletes an account: archives if referenced by active transactions or debts,
  /// otherwise soft-deletes.
  Future<SafeDeleteResult> safeDeleteAccount(String id) async {
    return _db.transaction(() async {
      final txCount = await (_db.selectOnly(_db.transactions)
            ..addColumns([_db.transactions.id.count()])
            ..where(
              _db.transactions.deletedAt.isNull() &
                  (_db.transactions.accountId.equals(id) |
                      _db.transactions.toAccountId.equals(id)),
            ))
          .map((row) => row.read(_db.transactions.id.count()) ?? 0)
          .getSingle();

      final debtCount = await (_db.selectOnly(_db.debtEntries)
            ..addColumns([_db.debtEntries.id.count()])
            ..where(
              _db.debtEntries.deletedAt.isNull() &
                  _db.debtEntries.affectsBalance.equals(true) &
                  _db.debtEntries.accountId.equals(id),
            ))
          .map((row) => row.read(_db.debtEntries.id.count()) ?? 0)
          .getSingle();

      final now = DateTime.now().toUtc();
      if (txCount > 0 || debtCount > 0) {
        await (_db.update(_db.accounts)..where((t) => t.id.equals(id))).write(
          AccountsCompanion(
            isArchived: const Value(true),
            updatedAt: Value(now),
          ),
        );
        return SafeDeleteResult.archived;
      }

      await (_db.update(_db.accounts)..where((t) => t.id.equals(id))).write(
        AccountsCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      return SafeDeleteResult.deleted;
    });
  }

  Future<void> restoreAccount(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.accounts)..where((t) => t.id.equals(id))).write(
      AccountsCompanion(
        deletedAt: const Value(null),
        isArchived: const Value(false),
        updatedAt: Value(now),
      ),
    );
  }
}
