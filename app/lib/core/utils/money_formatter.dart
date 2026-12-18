import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

/// Strict integer-paisa money formatter & parser.
/// Never uses `double` for financial values.
class MoneyFormatter {
  MoneyFormatter._();

  /// Formats integer [paisa] into a BDT string like `৳1,250.50` or `৳1,250`.
  /// [numberLocale] supports `'en_IN'` (South Asian 1,00,000 grouping) or `'en_US'` (100,000).
  static String format(
    int paisa, {
    String numberLocale = 'en_IN',
    bool showSign = false,
    bool alwaysShowPaisa = false,
    bool compact = false,
  }) {
    final isNegative = paisa < 0;
    final absPaisa = paisa.abs();
    final sign = isNegative ? '-' : (showSign && paisa > 0 ? '+' : '');

    if (compact) {
      return '$sign${AppConstants.currencySymbol}${_formatCompact(absPaisa)}';
    }

    final taka = absPaisa ~/ AppConstants.paisaPerBdt;
    final remPaisa = absPaisa % AppConstants.paisaPerBdt;

    final intFormatter = NumberFormat.decimalPattern(_safeLocale(numberLocale));
    final takaStr = intFormatter.format(taka);

    if (remPaisa == 0 && !alwaysShowPaisa) {
      return '$sign${AppConstants.currencySymbol}$takaStr';
    }
    final paisaStr = remPaisa.toString().padLeft(2, '0');
    return '$sign${AppConstants.currencySymbol}$takaStr.$paisaStr';
  }

  /// Formats integer [paisa] into a plain editable numeric string (e.g. `1250.50` or `1250`).
  static String toInputString(int paisa) {
    final absPaisa = paisa.abs();
    final taka = absPaisa ~/ AppConstants.paisaPerBdt;
    final rem = absPaisa % AppConstants.paisaPerBdt;
    if (rem == 0) return taka.toString();
    final paisaStr = rem.toString().padLeft(2, '0');
    return '$taka.$paisaStr';
  }

  /// Parses a user-entered BDT string into integer paisa without using `double`.
  /// Returns `null` if invalid or negative (unless [allowNegative] is true).
  static int? parseToPaisa(String raw, {bool allowNegative = false}) {
    var cleaned = raw
        .trim()
        .replaceAll(AppConstants.currencySymbol, '')
        .replaceAll(',', '')
        .replaceAll(' ', '');
    if (cleaned.isEmpty) return null;

    var isNegative = false;
    if (cleaned.startsWith('-')) {
      if (!allowNegative) return null;
      isNegative = true;
      cleaned = cleaned.substring(1);
    } else if (cleaned.startsWith('+')) {
      cleaned = cleaned.substring(1);
    }

    if (cleaned.isEmpty) return null;

    final parts = cleaned.split('.');
    if (parts.length > 2) return null;

    final takaPart = parts[0].isEmpty ? '0' : parts[0];
    if (!RegExp(r'^\d+$').hasMatch(takaPart)) return null;
    final taka = int.tryParse(takaPart);
    if (taka == null) return null;

    var paisa = 0;
    if (parts.length == 2 && parts[1].isNotEmpty) {
      final frac = parts[1];
      if (!RegExp(r'^\d+$').hasMatch(frac)) return null;
      if (frac.length == 1) {
        paisa = int.parse(frac) * 10;
      } else if (frac.length == 2) {
        paisa = int.parse(frac);
      } else {
        // Truncate/round beyond 2 decimal digits strictly with integers
        final firstTwo = int.parse(frac.substring(0, 2));
        final third = int.parse(frac.substring(2, 3));
        paisa = third >= 5 ? firstTwo + 1 : firstTwo;
      }
    }

    final total = taka * AppConstants.paisaPerBdt + paisa;
    return isNegative ? -total : total;
  }

  static String _formatCompact(int absPaisa) {
    final taka = absPaisa ~/ AppConstants.paisaPerBdt;
    if (taka >= 10000000) {
      final crWhole = taka ~/ 10000000;
      final crDec = (taka % 10000000) ~/ 1000000;
      return crDec == 0 ? '${crWhole}Cr' : '$crWhole.${crDec}Cr';
    }
    if (taka >= 100000) {
      final lWhole = taka ~/ 100000;
      final lDec = (taka % 100000) ~/ 10000;
      return lDec == 0 ? '${lWhole}L' : '$lWhole.${lDec}L';
    }
    if (taka >= 1000) {
      final kWhole = taka ~/ 1000;
      final kDec = (taka % 1000) ~/ 100;
      return kDec == 0 ? '${kWhole}k' : '$kWhole.${kDec}k';
    }
    return taka.toString();
  }

  static String _safeLocale(String locale) {
    if (locale == 'en_US' || locale == 'en_IN') return locale;
    return 'en_IN';
  }
}
