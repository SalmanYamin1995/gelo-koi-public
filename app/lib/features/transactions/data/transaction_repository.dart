import 'package:drift/drift.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/id_generator.dart';
import '../domain/transaction_models.dart';

class TransactionRepository {
  TransactionRepository(this._db);

  final AppDatabase _db;

  Stream<List<TransactionDetail>> watchTransactions([
    TransactionFilter filter = const TransactionFilter(),
  ]) {
    final fromAcc = _db.alias(_db.accounts, 'from_acc');
    final toAcc = _db.alias(_db.accounts, 'to_acc');
    final cat = _db.categories;
    final fromLoc = _db.alias(_db.transportLocations, 'from_loc');
    final toLoc = _db.alias(_db.transportLocations, 'to_loc');
    final method = _db.transportMethods;

    final query = _db.select(_db.transactions).join([
      innerJoin(fromAcc, fromAcc.id.equalsExp(_db.transactions.accountId)),
      leftOuterJoin(toAcc, toAcc.id.equalsExp(_db.transactions.toAccountId)),
      leftOuterJoin(cat, cat.id.equalsExp(_db.transactions.categoryId)),
      leftOuterJoin(
        fromLoc,
        fromLoc.id.equalsExp(_db.transactions.transportFromLocationId),
      ),
      leftOuterJoin(
        toLoc,
        toLoc.id.equalsExp(_db.transactions.transportToLocationId),
      ),
      leftOuterJoin(
        method,
        method.id.equalsExp(_db.transactions.transportMethodId),
      ),
    ]);

    Expression<bool> cond = _db.transactions.deletedAt.isNull();
    if (filter.type != null) {
      cond = cond & _db.transactions.type.equals(filter.type!);
    }
    if (filter.accountId != null) {
      cond = cond &
          (_db.transactions.accountId.equals(filter.accountId!) |
              _db.transactions.toAccountId.equals(filter.accountId!));
    }
    if (filter.categoryId != null) {
      cond = cond & _db.transactions.categoryId.equals(filter.categoryId!);
    }
    if (filter.startUtc != null) {
      cond = cond &
          _db.transactions.dateTimeUtc
              .isBiggerOrEqualValue(filter.startUtc!.toUtc());
    }
    if (filter.endExclusiveUtc != null) {
      cond = cond &
          _db.transactions.dateTimeUtc
              .isSmallerThanValue(filter.endExclusiveUtc!.toUtc());
    }

    query
      ..where(cond)
      ..orderBy([
        OrderingTerm.desc(_db.transactions.dateTimeUtc),
        OrderingTerm.desc(_db.transactions.createdAt),
      ]);

    final searchLower = filter.searchQuery.trim().toLowerCase();

    return query.watch().map((rows) {
      final list = rows.map((row) {
        return TransactionDetail(
          transaction: row.readTable(_db.transactions),
          account: row.readTable(fromAcc),
          toAccount: row.readTableOrNull(toAcc),
          category: row.readTableOrNull(cat),
          fromLocation: row.readTableOrNull(fromLoc),
          toLocation: row.readTableOrNull(toLoc),
          transportMethod: row.readTableOrNull(method),
        );
      });

      if (searchLower.isEmpty) return list.toList();

      return list.where((d) {
        return d.transaction.description.toLowerCase().contains(searchLower) ||
            d.account.name.toLowerCase().contains(searchLower) ||
            (d.toAccount?.name.toLowerCase().contains(searchLower) ?? false) ||
            (d.category?.name.toLowerCase().contains(searchLower) ?? false) ||
            (d.fromLocation?.name.toLowerCase().contains(searchLower) ??
                false) ||
            (d.toLocation?.name.toLowerCase().contains(searchLower) ?? false) ||
            (d.transportMethod?.name.toLowerCase().contains(searchLower) ??
                false);
      }).toList();
    });
  }

  /// Creates an expense, income, or transfer (plus optional linked transfer fee expense)
  /// inside a single atomic DB transaction.
  Future<String> createTransaction({
    required String type,
    required int amountPaisa,
    required String accountId,
    String? toAccountId,
    String? categoryId,
    int feePaisa = 0,
    String description = '',
    required DateTime dateTimeLocal,
    String? transportFromLocationId,
    String? transportToLocationId,
    String? transportMethodId,
    bool isAdjustment = false,
  }) async {
    assert(amountPaisa > 0, 'Amount must be positive');
    assert(feePaisa >= 0, 'Fee must be non-negative');
    if (type == AppConstants.txTransfer) {
      assert(
        toAccountId != null && toAccountId != accountId,
        'Transfer requires a different destination account',
      );
    }

    return _db.transaction(() async {
      final now = DateTime.now().toUtc();
      final id = generateId();
      final dtUtc = dateTimeLocal.toUtc();

      await _db.into(_db.transactions).insert(
            TransactionsCompanion.insert(
              id: id,
              type: type,
              amountPaisa: amountPaisa,
              feePaisa: Value(type == AppConstants.txTransfer ? feePaisa : 0),
              accountId: accountId,
              toAccountId: Value(
                type == AppConstants.txTransfer ? toAccountId : null,
              ),
              categoryId: Value(
                type == AppConstants.txTransfer ? null : categoryId,
              ),
              description: Value(description.trim()),
              dateTimeUtc: dtUtc,
              isAdjustment: Value(isAdjustment),
              transportFromLocationId: Value(transportFromLocationId),
              transportToLocationId: Value(transportToLocationId),
              transportMethodId: Value(transportMethodId),
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Record optional transfer fee as a linked expense transaction
      if (type == AppConstants.txTransfer && feePaisa > 0) {
        final feeCatId = await _findFeeCategoryId();
        await _db.into(_db.transactions).insert(
              TransactionsCompanion.insert(
                id: generateId(),
                type: AppConstants.txExpense,
                amountPaisa: feePaisa,
                accountId: accountId,
                categoryId: Value(feeCatId),
                description: Value(
                  description.trim().isEmpty
                      ? 'Transfer fee'
                      : 'Transfer fee (${description.trim()})',
                ),
                dateTimeUtc: dtUtc,
                relatedTransactionId: Value(id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      // Remember last used account for quick-add
      await (_db.update(_db.appSettingsTable)
            ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
          .write(
        AppSettingsTableCompanion(
          lastUsedAccountId: Value(accountId),
          updatedAt: Value(now),
        ),
      );

      return id;
    });
  }

  Future<void> updateTransaction({
    required String id,
    required String type,
    required int amountPaisa,
    required String accountId,
    String? toAccountId,
    String? categoryId,
    int feePaisa = 0,
    String description = '',
    required DateTime dateTimeLocal,
    String? transportFromLocationId,
    String? transportToLocationId,
    String? transportMethodId,
  }) async {
    await _db.transaction(() async {
      final now = DateTime.now().toUtc();
      final dtUtc = dateTimeLocal.toUtc();

      await (_db.update(_db.transactions)..where((t) => t.id.equals(id))).write(
        TransactionsCompanion(
          type: Value(type),
          amountPaisa: Value(amountPaisa),
          feePaisa: Value(type == AppConstants.txTransfer ? feePaisa : 0),
          accountId: Value(accountId),
          toAccountId: Value(
            type == AppConstants.txTransfer ? toAccountId : null,
          ),
          categoryId: Value(
            type == AppConstants.txTransfer ? null : categoryId,
          ),
          description: Value(description.trim()),
          dateTimeUtc: Value(dtUtc),
          transportFromLocationId: Value(transportFromLocationId),
          transportToLocationId: Value(transportToLocationId),
          transportMethodId: Value(transportMethodId),
          updatedAt: Value(now),
        ),
      );

      // Sync linked fee transaction
      final existingFee = await (_db.select(_db.transactions)
            ..where(
              (t) => t.relatedTransactionId.equals(id) & t.deletedAt.isNull(),
            ))
          .getSingleOrNull();

      if (type == AppConstants.txTransfer && feePaisa > 0) {
        final feeDescription = description.trim().isEmpty
            ? 'Transfer fee'
            : 'Transfer fee (${description.trim()})';
        if (existingFee != null) {
          await (_db.update(_db.transactions)
                ..where((t) => t.id.equals(existingFee.id)))
              .write(
            TransactionsCompanion(
              amountPaisa: Value(feePaisa),
              accountId: Value(accountId),
              description: Value(feeDescription),
              dateTimeUtc: Value(dtUtc),
              updatedAt: Value(now),
            ),
          );
        } else {
          final feeCatId = await _findFeeCategoryId();
          await _db.into(_db.transactions).insert(
                TransactionsCompanion.insert(
                  id: generateId(),
                  type: AppConstants.txExpense,
                  amountPaisa: feePaisa,
                  accountId: accountId,
                  categoryId: Value(feeCatId),
                  description: Value(feeDescription),
                  dateTimeUtc: dtUtc,
                  relatedTransactionId: Value(id),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      } else if (existingFee != null) {
        await (_db.update(_db.transactions)
              ..where((t) => t.id.equals(existingFee.id)))
            .write(
          TransactionsCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  /// Soft-deletes the transaction and any linked transfer fee atomically.
  Future<void> softDeleteTransaction(String id) async {
    await _db.transaction(() async {
      final now = DateTime.now().toUtc();
      await (_db.update(_db.transactions)
            ..where(
              (t) => t.id.equals(id) | t.relatedTransactionId.equals(id),
            ))
          .write(
        TransactionsCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );
    });
  }

  /// Restores a soft-deleted transaction and its linked transfer fee (Undo).
  Future<void> restoreTransaction(String id) async {
    await _db.transaction(() async {
      final now = DateTime.now().toUtc();
      await (_db.update(_db.transactions)
            ..where(
              (t) => t.id.equals(id) | t.relatedTransactionId.equals(id),
            ))
          .write(
        TransactionsCompanion(
          deletedAt: const Value(null),
          updatedAt: Value(now),
        ),
      );
    });
  }

  Future<String?> _findFeeCategoryId() async {
    final bills = await (_db.select(_db.categories)
          ..where(
            (t) =>
                t.type.equals(AppConstants.catExpense) &
                t.name.equals('Bills') &
                t.deletedAt.isNull(),
          ))
        .getSingleOrNull();
    if (bills != null) return bills.id;
    final other = await (_db.select(_db.categories)
          ..where(
            (t) =>
                t.type.equals(AppConstants.catExpense) &
                t.deletedAt.isNull(),
          )
          ..limit(1))
        .getSingleOrNull();
    return other?.id;
  }
}
