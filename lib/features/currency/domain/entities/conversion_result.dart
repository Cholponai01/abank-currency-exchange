import 'package:equatable/equatable.dart';

import 'currency_code.dart';

class ConversionResult extends Equatable {
  const ConversionResult({
    required this.sourceCurrency,
    required this.targetCurrency,
    required this.sourceAmount,
    required this.targetAmount,
    required this.rate,
  });

  final CurrencyCode sourceCurrency;
  final CurrencyCode targetCurrency;
  final double sourceAmount;
  final double targetAmount;
  final double rate;

  @override
  List<Object?> get props => [
        sourceCurrency,
        targetCurrency,
        sourceAmount,
        targetAmount,
        rate,
      ];
}
