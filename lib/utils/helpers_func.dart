import 'package:intl/intl.dart';

String formatSyriaCurrency(double amount) {
  const symbol = 'ل.س' ;
  final formatter = NumberFormat.currency( locale: 'ar_SY',   name: '', decimalDigits: 2, );
  final formattedNumber = formatter.format(amount);
  return '$formattedNumber $symbol';
}