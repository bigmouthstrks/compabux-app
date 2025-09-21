import 'package:intl/intl.dart';

class PriceFormatter {
  static String formatPrice(int price) {
    final currencyFormat = NumberFormat.currency(
      locale: 'es_CL',
      symbol: '\$',
      decimalDigits: 0,
    );
    return currencyFormat.format(price);
  }
}
