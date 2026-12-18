import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../debts/domain/debt_models.dart';

class TransactionDetail {
  const TransactionDetail({
    required this.transaction,
    required this.account,
    this.toAccount,
    this.category,
    this.fromLocation,
    this.toLocation,
    this.transportMethod,
  });

  final Transaction transaction;
  final Account account;
  final Account? toAccount;
  final Category? category;
  final TransportLocation? fromLocation;
  final TransportLocation? toLocation;
  final TransportMethod? transportMethod;
}

class TransactionFilter {
  const TransactionFilter({
    this.searchQuery = '',
    this.accountId,
    this.categoryId,
    this.type,
    this.startUtc,
    this.endExclusiveUtc,
  });

  final String searchQuery;
  final String? accountId;
  final String? categoryId;
  final String? type;
  final DateTime? startUtc;
  final DateTime? endExclusiveUtc;

  TransactionFilter copyWith({
    String? searchQuery,
    String? Function()? accountId,
    String? Function()? categoryId,
    String? Function()? type,
    DateTime? Function()? startUtc,
    DateTime? Function()? endExclusiveUtc,
  }) {
    return TransactionFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      accountId: accountId != null ? accountId() : this.accountId,
      categoryId: categoryId != null ? categoryId() : this.categoryId,
      type: type != null ? type() : this.type,
      startUtc: startUtc != null ? startUtc() : this.startUtc,
      endExclusiveUtc:
          endExclusiveUtc != null ? endExclusiveUtc() : this.endExclusiveUtc,
    );
  }

  bool get hasActiveFilters =>
      searchQuery.trim().isNotEmpty ||
      accountId != null ||
      categoryId != null ||
      type != null ||
      startUtc != null ||
      endExclusiveUtc != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionFilter &&
          searchQuery == other.searchQuery &&
          accountId == other.accountId &&
          categoryId == other.categoryId &&
          type == other.type &&
          startUtc == other.startUtc &&
          endExclusiveUtc == other.endExclusiveUtc;

  @override
  int get hashCode => Object.hash(
        searchQuery,
        accountId,
        categoryId,
        type,
        startUtc,
        endExclusiveUtc,
      );
}

/// A unified feed item shown in Home and Transactions screens: either a
/// regular transaction or a balance-affecting debt entry ("Add with transaction").
sealed class LedgerEntry {
  const LedgerEntry();

  DateTime get dateTimeUtc;
  DateTime get createdAt;
}

class TransactionLedgerEntry extends LedgerEntry {
  const TransactionLedgerEntry(this.detail);

  final TransactionDetail detail;

  @override
  DateTime get dateTimeUtc => detail.transaction.dateTimeUtc;

  @override
  DateTime get createdAt => detail.transaction.createdAt;
}

class DebtLedgerEntry extends LedgerEntry {
  const DebtLedgerEntry(this.detail);

  final DebtEntryDetail detail;

  @override
  DateTime get dateTimeUtc => detail.entry.dateTimeUtc;

  @override
  DateTime get createdAt => detail.entry.createdAt;
}

/// Merges [transactions] (already filtered by [filter]) with balance-affecting
/// [debtEntries] matching [filter], sorted newest-first.
List<LedgerEntry> mergeAndFilterLedgerEntries({
  required List<TransactionDetail> transactions,
  required List<DebtEntryDetail> debtEntries,
  TransactionFilter filter = const TransactionFilter(),
}) {
  final merged = <LedgerEntry>[
    for (final tx in transactions) TransactionLedgerEntry(tx),
  ];

  // Include balance-affecting debt entries when filter allows them.
  final allowDebts =
      (filter.type == null || filter.type == AppConstants.txDebt) &&
          filter.categoryId == null;

  if (allowDebts) {
    final searchLower = filter.searchQuery.trim().toLowerCase();
    final startUtc = filter.startUtc?.toUtc();
    final endUtc = filter.endExclusiveUtc?.toUtc();

    for (final de in debtEntries) {
      if (!de.entry.affectsBalance) continue;
      if (filter.accountId != null && de.entry.accountId != filter.accountId) {
        continue;
      }
      if (startUtc != null && de.entry.dateTimeUtc.isBefore(startUtc)) {
        continue;
      }
      if (endUtc != null && !de.entry.dateTimeUtc.isBefore(endUtc)) {
        continue;
      }
      if (searchLower.isNotEmpty) {
        final matches = de.displayTitle.toLowerCase().contains(searchLower) ||
            de.person.name.toLowerCase().contains(searchLower) ||
            de.account.name.toLowerCase().contains(searchLower) ||
            (de.entry.note?.toLowerCase().contains(searchLower) ?? false) ||
            'debt'.contains(searchLower);
        if (!matches) continue;
      }
      merged.add(DebtLedgerEntry(de));
    }
  }

  merged.sort((a, b) {
    final cmp = b.dateTimeUtc.compareTo(a.dateTimeUtc);
    if (cmp != 0) return cmp;
    return b.createdAt.compareTo(a.createdAt);
  });

  return merged;
}
