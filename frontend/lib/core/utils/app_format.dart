import 'package:intl/intl.dart';

/// MandiMitra — Format utilities
/// Centralised formatting for prices, distances, and dates.
class AppFormat {
  AppFormat._();

  static final NumberFormat _rupeeFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static final NumberFormat _compactFormat = NumberFormat.compact(
    locale: 'en_IN',
  );

  /// Format a price as ₹ with Indian locale (e.g. ₹2,180)
  static String price(double amount) => _rupeeFormat.format(amount);

  /// Format a price per quintal (e.g. ₹2,180 / qtl)
  static String pricePerQuintal(double amount) =>
      '${_rupeeFormat.format(amount)} / qtl';

  /// Format a compact number (e.g. 21,300 → ₹21.3K)
  static String compact(double amount) =>
      '₹${_compactFormat.format(amount)}';

  /// Format distance (e.g. 28.0 → "28 km")
  static String distance(double km) {
    if (km < 1) return '${(km * 1000).round()} m';
    return '${km.round()} km';
  }

  /// Format quantity in quintals (e.g. 10 → "10 Quintal")
  static String quantity(double qtl) =>
      '${qtl % 1 == 0 ? qtl.round() : qtl} Quintal';

  /// Format a percentage change (e.g. 2.3 → "+2.3%", -1.5 → "-1.5%")
  static String percentChange(double pct) {
    final sign = pct >= 0 ? '+' : '';
    return '$sign${pct.toStringAsFixed(1)}%';
  }
}
