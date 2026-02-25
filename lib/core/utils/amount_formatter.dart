import 'package:intl/intl.dart';

class AmountFormatter {
  static String format(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    if (amount >= 0) {
      return "+${formatter.format(amount)}";
    } else {
      return formatter.format(amount);
    }
  }
}
