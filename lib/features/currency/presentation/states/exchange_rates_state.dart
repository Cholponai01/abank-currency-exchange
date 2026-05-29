import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/currency_code.dart';
import '../../domain/entities/exchange_rate.dart';

part 'exchange_rates_state.freezed.dart';

@freezed
sealed class ExchangeRatesState with _$ExchangeRatesState {
  const factory ExchangeRatesState.initial() = ExchangeRatesInitial;

  /// Full-screen loading — only on the very first app load.
  const factory ExchangeRatesState.loading({
    CurrencyCode? baseCurrency,
  }) = ExchangeRatesLoading;

  const factory ExchangeRatesState.success({
    required CurrencyCode baseCurrency,
    ExchangeRateSnapshot? snapshot,
    @Default(false) bool isListLoading,
    @Default(false) bool isRefreshing,
    String? listError,
  }) = ExchangeRatesSuccess;

  const factory ExchangeRatesState.error({
    required String message,
    CurrencyCode? baseCurrency,
  }) = ExchangeRatesError;
}
