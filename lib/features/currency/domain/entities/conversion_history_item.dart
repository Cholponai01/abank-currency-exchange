import 'package:equatable/equatable.dart';

import 'currency_code.dart';

class ConversionHistoryItem extends Equatable {
  const ConversionHistoryItem({
    required this.id,
    required this.sourceCurrency,
    required this.targetCurrency,
    required this.sourceAmount,
    required this.targetAmount,
    required this.timestamp,
  });

  final String id;
  final CurrencyCode sourceCurrency;
  final CurrencyCode targetCurrency;
  final double sourceAmount;
  final double targetAmount;
  final DateTime timestamp;

  @override
  List<Object?> get props => [
        id,
        sourceCurrency,
        targetCurrency,
        sourceAmount,
        targetAmount,
        timestamp,
      ];
}
