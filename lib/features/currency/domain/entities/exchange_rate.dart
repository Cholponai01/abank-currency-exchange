import 'package:equatable/equatable.dart';

import 'currency_code.dart';

class ExchangeRateSnapshot extends Equatable {
  const ExchangeRateSnapshot({
    required this.baseCurrency,
    required this.rates,
    required this.updatedAt,
  });

  final CurrencyCode baseCurrency;
  final Map<CurrencyCode, double> rates;
  final DateTime updatedAt;

  double? rateFor(CurrencyCode target) => rates[target];

  List<MapEntry<CurrencyCode, double>> get sortedRates {
    final entries = rates.entries.toList()
      ..sort((a, b) => a.key.code.compareTo(b.key.code));
    return entries;
  }

  @override
  List<Object?> get props => [baseCurrency, rates, updatedAt];
}
