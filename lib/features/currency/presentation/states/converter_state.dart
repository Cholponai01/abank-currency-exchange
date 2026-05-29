import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/conversion_result.dart';
import '../../domain/entities/currency_code.dart';

part 'converter_state.freezed.dart';

@freezed
sealed class ConverterState with _$ConverterState {
  const factory ConverterState({
    @Default(CurrencyCode.usd) CurrencyCode sourceCurrency,
    @Default(CurrencyCode.eur) CurrencyCode targetCurrency,
    @Default('') String amountInput,
    @Default('') String convertedAmount,
    @Default(false) bool isConverting,
    String? validationMessage,
    String? errorMessage,
    ConversionResult? lastResult,
  }) = _ConverterState;
}
