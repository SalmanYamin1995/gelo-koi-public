/// Timezone-safe date utilities.
/// Dates are stored in UTC in SQLite and converted to local timezone for
/// day/week/month boundaries and UI display.
class AppDateUtils {
  AppDateUtils._();

  /// Returns the local midnight `DateTime(y, m, d)` for a given [dateTime] (UTC or local).
  static DateTime toLocalDay(DateTime dateTime) {
    final local = dateTime.toLocal();
    return DateTime(local.year, local.month, local.day);
  }

  /// Returns UTC timestamp of local 00:00:00.000 for [localDate].
  static DateTime localDayStartUtc(DateTime localDate) {
    final d = DateTime(localDate.year, localDate.month, localDate.day);
    return d.toUtc();
  }

  /// Returns UTC timestamp of the next local day's 00:00:00.000 (exclusive upper bound).
  static DateTime localDayEndExclusiveUtc(DateTime localDate) {
    final next = DateTime(localDate.year, localDate.month, localDate.day + 1);
    return next.toUtc();
  }

  /// Returns `(startLocal, endExclusiveLocal)` for the week containing [anchorLocal].
  /// [weekStartDay] follows Dart's `DateTime.monday` (1) .. `DateTime.sunday` (7).
  static (DateTime, DateTime) weekRangeLocal(
    DateTime anchorLocal, {
    int weekStartDay = DateTime.saturday,
  }) {
    final day = DateTime(anchorLocal.year, anchorLocal.month, anchorLocal.day);
    final diff = (day.weekday - weekStartDay + 7) % 7;
    final start = DateTime(day.year, day.month, day.day - diff);
    final endExclusive = DateTime(start.year, start.month, start.day + 7);
    return (start, endExclusive);
  }

  /// Returns `(startLocal, endExclusiveLocal)` for the calendar month.
  static (DateTime, DateTime) monthRangeLocal(int year, int month) {
    final start = DateTime(year, month, 1);
    final endExclusive = DateTime(year, month + 1, 1);
    return (start, endExclusive);
  }

  /// Returns number of days in `(year, month)` (handles leap years).
  static int daysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  /// Computes a local billing date for `(year, month)` by clamping [billingDay]
  /// to the last day of that month (e.g., billingDay=31 in Feb -> Feb 28/29).
  static DateTime clampedBillingDateLocal(int year, int month, int billingDay) {
    final maxDay = daysInMonth(year, month);
    final clamped = billingDay < 1 ? 1 : (billingDay > maxDay ? maxDay : billingDay);
    return DateTime(year, month, clamped);
  }

  /// Checks if two DateTimes fall on the same local calendar day.
  static bool isSameLocalDay(DateTime a, DateTime b) {
    final la = a.toLocal();
    final lb = b.toLocal();
    return la.year == lb.year && la.month == lb.month && la.day == lb.day;
  }
}
