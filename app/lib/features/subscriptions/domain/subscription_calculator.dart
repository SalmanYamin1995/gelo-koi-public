import '../../../core/utils/date_utils.dart';

class PricePoint {
  const PricePoint({
    required this.effectiveYear,
    required this.effectiveMonth,
    required this.amountPaisa,
  });

  final int effectiveYear;
  final int effectiveMonth;
  final int amountPaisa;

  int get ymKey => effectiveYear * 12 + effectiveMonth;
}

class MonthlyProjectionPoint {
  const MonthlyProjectionPoint({
    required this.year,
    required this.month,
    required this.totalCommitmentPaisa,
    required this.myNetCostPaisa,
  });

  final int year;
  final int month;
  final int totalCommitmentPaisa;
  final int myNetCostPaisa;
}

/// Pure-Dart subscription calculation engine (unit-tested).
class SubscriptionCalculator {
  SubscriptionCalculator._();

  /// Computes equal integer-paisa shares for [memberCount] members.
  /// Any remainder paisa (e.g. 1000 / 3 = 334, 333, 333) is distributed
  /// to the first `remainder` members so the sum ALWAYS equals [totalPaisa].
  static List<int> computeEqualShares(int totalPaisa, int memberCount) {
    if (memberCount <= 0) return const [];
    if (totalPaisa <= 0) return List.filled(memberCount, 0);
    final base = totalPaisa ~/ memberCount;
    final rem = totalPaisa % memberCount;
    return List.generate(memberCount, (i) => i < rem ? base + 1 : base);
  }

  /// Validates that shares are non-negative and sum to at least [totalPaisa].
  /// A sum greater than [totalPaisa] is allowed so an owner can collect extra
  /// money above the actual subscription price.
  static bool validateShares(int totalPaisa, List<int> shares) {
    if (shares.isEmpty || totalPaisa < 0) return false;
    var sum = 0;
    for (final s in shares) {
      if (s < 0) return false;
      sum += s;
    }
    return sum >= totalPaisa;
  }

  /// Clamps [billingDay] to the last day of `(year, month)` in local time.
  static DateTime billingDateForMonth(int year, int month, int billingDay) {
    return AppDateUtils.clampedBillingDateLocal(year, month, billingDay);
  }

  /// Returns the effective monthly price for `(year, month)` from [history].
  /// Applies the latest price change whose `(effectiveYear, effectiveMonth) <= (year, month)`.
  static int effectivePriceForMonth({
    required List<PricePoint> history,
    required int year,
    required int month,
    required int fallbackAmountPaisa,
  }) {
    if (history.isEmpty) return fallbackAmountPaisa;
    final targetKey = year * 12 + month;
    PricePoint? best;
    for (final p in history) {
      if (p.ymKey <= targetKey) {
        if (best == null || p.ymKey >= best.ymKey) {
          best = p;
        }
      }
    }
    return best?.amountPaisa ?? fallbackAmountPaisa;
  }

  /// Generates all `(year, month)` cycles from `(startYear, startMonth)` up to
  /// [upToLocal] (inclusive of its month), respecting optional [endDateLocal].
  static List<(int year, int month)> generateCycleMonths({
    required int startYear,
    required int startMonth,
    required DateTime upToLocal,
    DateTime? endDateLocal,
  }) {
    final result = <(int, int)>[];
    var y = startYear;
    var m = startMonth;

    final endYear = endDateLocal != null &&
            (endDateLocal.year < upToLocal.year ||
                (endDateLocal.year == upToLocal.year &&
                    endDateLocal.month < upToLocal.month))
        ? endDateLocal.year
        : upToLocal.year;
    final endMonth = endDateLocal != null &&
            (endDateLocal.year < upToLocal.year ||
                (endDateLocal.year == upToLocal.year &&
                    endDateLocal.month < upToLocal.month))
        ? endDateLocal.month
        : upToLocal.month;

    while (y < endYear || (y == endYear && m <= endMonth)) {
      result.add((y, m));
      m++;
      if (m > 12) {
        m = 1;
        y++;
      }
      if (result.length > 240) break; // safety cap (20 years)
    }
    return result;
  }

  /// Scales custom member shares proportionally when total subscription price changes.
  /// If the old shares summed to more than [oldTotalPaisa], the proportional surplus
  /// is preserved and the scaled shares are guaranteed to sum to at least [newTotalPaisa].
  static List<int> scaleSharesForNewPrice({
    required List<int> oldShares,
    required int oldTotalPaisa,
    required int newTotalPaisa,
  }) {
    if (oldShares.isEmpty) return const [];
    final oldSum = oldShares.fold<int>(0, (a, b) => a + b);
    if (oldTotalPaisa <= 0 || oldSum <= 0) {
      return computeEqualShares(newTotalPaisa, oldShares.length);
    }
    var targetSum = oldSum <= oldTotalPaisa
        ? newTotalPaisa
        : (oldSum * newTotalPaisa) ~/ oldTotalPaisa;
    if (targetSum < newTotalPaisa) {
      targetSum = newTotalPaisa;
    }
    final scaled = <int>[];
    var sum = 0;
    for (var i = 0; i < oldShares.length; i++) {
      if (i == oldShares.length - 1) {
        scaled.add(targetSum - sum);
      } else {
        final s = (oldShares[i] * targetSum) ~/ oldSum;
        scaled.add(s);
        sum += s;
      }
    }
    return scaled;
  }
}
