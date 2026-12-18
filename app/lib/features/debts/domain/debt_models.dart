import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';

class PersonDebtSummary {
  const PersonDebtSummary({
    required this.person,
    required this.totalLentPaisa,
    required this.totalCollectedPaisa,
    required this.totalBorrowedPaisa,
    required this.totalRepaidPaisa,
    this.lastActivityUtc,
  });

  final Person person;
  final int totalLentPaisa;
  final int totalCollectedPaisa;
  final int totalBorrowedPaisa;
  final int totalRepaidPaisa;
  final DateTime? lastActivityUtc;

  /// Positive => they owe me. Negative => I owe them. Zero => settled.
  int get netOwedToMePaisa =>
      (totalLentPaisa - totalCollectedPaisa) -
      (totalBorrowedPaisa - totalRepaidPaisa);

  bool get isSettled => netOwedToMePaisa == 0;
}

class DebtDashboardSummary {
  const DebtDashboardSummary({
    required this.totalOwedToMePaisa,
    required this.totalIOwePaisa,
    required this.people,
  });

  final int totalOwedToMePaisa;
  final int totalIOwePaisa;
  final List<PersonDebtSummary> people;

  int get netPositionPaisa => totalOwedToMePaisa - totalIOwePaisa;
}

class DebtEntryDetail {
  const DebtEntryDetail({
    required this.entry,
    required this.person,
    required this.account,
  });

  final DebtEntry entry;
  final Person person;
  final Account account;

  /// True when this debt entry increases the account balance (collected or borrowed).
  bool get isInflow =>
      entry.type == AppConstants.debtCollected ||
      entry.type == AppConstants.debtBorrowed;

  /// Signed balance impact in paisa (+ for collected/borrowed, - for lent/repaid).
  int get signedAmountPaisa =>
      isInflow ? entry.amountPaisa : -entry.amountPaisa;

  /// Human-readable title including the person's name.
  String get displayTitle {
    switch (entry.type) {
      case AppConstants.debtLent:
        return 'Lent to ${person.name}';
      case AppConstants.debtCollected:
        return 'Collected from ${person.name}';
      case AppConstants.debtBorrowed:
        return 'Borrowed from ${person.name}';
      case AppConstants.debtRepaid:
        return 'Repaid to ${person.name}';
      default:
        return '${entry.type} • ${person.name}';
    }
  }
}
