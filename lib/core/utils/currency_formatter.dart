import 'package:intl/intl.dart';

import '../constants/app_constants.dart';
import '../../features/currency/domain/entities/currency_code.dart';

abstract final class CurrencyFormatter {
  static const String _locale = 'ru';

  static String formatAmount(double amount, {int? decimalPlaces}) {
    final places = decimalPlaces ?? AppConstants.displayDecimalPlaces;
    final formatter = NumberFormat.currency(
      symbol: '',
      decimalDigits: places,
      locale: _locale,
    );
    return formatter.format(amount).trim();
  }

  static String formatWithCode(double amount, CurrencyCode code) {
    return '${formatAmount(amount)} ${code.code}';
  }

  static String formatRate(double rate) {
    return NumberFormat('#,##0.####', _locale).format(rate);
  }

  static String formatDate(DateTime date) {
    return DateFormat('d MMM y, HH:mm', _locale).format(date.toLocal());
  }
}
