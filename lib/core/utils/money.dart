import 'package:intl/intl.dart';

/// Helpers for presenting money / numbers in a consistent, brand-aware way.
class Money {
  Money._();

  /// Symbol used across the storefront.
  static const String symbol = 'GH₵';

  /// e.g. GH₵ 249.00
  static String format(double value) =>
      '$symbol ${_price.format(value)}';

  /// e.g. GH₵ 249
  static String formatCompact(double value) =>
      '$symbol ${_priceCompact.format(value)}';

  /// e.g. 4.6
  static String rating(double value) => value.toStringAsFixed(1);

  static String intWithCommas(int value) => _int.format(value);

  static final NumberFormat _price = NumberFormat.currency(
    name: 'GHS',
    symbol: '',
    decimalDigits: 2,
  );

  static final NumberFormat _priceCompact = NumberFormat('#,##0');
  static final NumberFormat _int = NumberFormat('#,##0');
}
