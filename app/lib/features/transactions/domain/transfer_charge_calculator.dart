import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';

/// Represents a per-1,000 BDT transfer charge rule using exact integer arithmetic.
///
/// [ratePer10k] expresses the rate in parts per 10,000:
/// - `185` = 18.5 / 1,000 (1.85%)
/// - `110` = 11 / 1,000 (1.10%)
class TransferChargeRule {
  const TransferChargeRule({
    required this.ratePer10k,
    required this.rateLabel,
    required this.routeLabel,
  });

  final int ratePer10k;
  final String rateLabel;
  final String routeLabel;

  /// Computes the charge in integer paisa with half-up rounding.
  int computeChargePaisa(int amountPaisa) {
    if (amountPaisa <= 0 || ratePer10k <= 0) return 0;
    return (amountPaisa * ratePer10k + 5000) ~/ 10000;
  }
}

/// Pure-Dart calculator for standard account-to-account transfer charges.
///
/// Standard BDT transfer charge rules:
/// - bKash -> Cash: 18.5 / 1,000 BDT
/// - bKash -> Bank: 11 / 1,000 BDT
/// - Cash <-> Bank: 0 (free)
/// - Bank -> bKash: 0 (free)
/// - Cash -> bKash: 0 (free)
class TransferChargeCalculator {
  TransferChargeCalculator._();

  static const TransferChargeRule bkashToCash = TransferChargeRule(
    ratePer10k: 185,
    rateLabel: '৳18.5/1,000',
    routeLabel: 'bKash to Cash',
  );

  static const TransferChargeRule bkashToBank = TransferChargeRule(
    ratePer10k: 110,
    rateLabel: '৳11/1,000',
    routeLabel: 'bKash to Bank',
  );

  static bool isBkashAccount(Account account) {
    return account.name.toLowerCase().contains('bkash');
  }

  static bool isCashAccount(Account account) {
    return account.type == AppConstants.accCash;
  }

  static bool isBankAccount(Account account) {
    return account.type == AppConstants.accBank;
  }

  /// Returns the applicable standard charge rule for transferring from [from]
  /// to [to], or `null` if the transfer has no standard charge.
  static TransferChargeRule? ruleFor(Account? from, Account? to) {
    if (from == null || to == null || from.id == to.id) return null;

    if (isBkashAccount(from)) {
      if (isCashAccount(to)) return bkashToCash;
      if (isBankAccount(to)) return bkashToBank;
    }

    return null;
  }

  /// Computes the standard transfer charge in integer paisa for [amountPaisa]
  /// transferred from [from] to [to]. Returns `0` when no standard rule applies.
  static int calculateChargePaisa({
    required int amountPaisa,
    required Account? from,
    required Account? to,
  }) {
    final rule = ruleFor(from, to);
    if (rule == null) return 0;
    return rule.computeChargePaisa(amountPaisa);
  }
}
