import 'package:intl/intl.dart';

class AppFormatter {
  AppFormatter._();

  static final NumberFormat _birrFormatter = NumberFormat.currency(
    locale: 'en_ET',
    symbol: 'Br ',
    decimalDigits: 2,
  );

  static String formatCurrency(num amount) {
    return _birrFormatter.format(amount);
  }
}
