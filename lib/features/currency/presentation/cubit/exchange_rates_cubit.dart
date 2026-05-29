import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/currency_code.dart';
import '../../domain/entities/exchange_rate.dart';
import '../../domain/usecases/get_exchange_rates_usecase.dart';
import '../states/exchange_rates_state.dart';

@lazySingleton
class ExchangeRatesCubit extends Cubit<ExchangeRatesState> {
  ExchangeRatesCubit(this._getExchangeRatesUseCase)
      : super(const ExchangeRatesState.initial());

  final GetExchangeRatesUseCase _getExchangeRatesUseCase;

  CurrencyCode _baseCurrency = CurrencyCode.usd;

  CurrencyCode get baseCurrency => _baseCurrency;

  Future<void> loadRatesIfNeeded() async {
    if (state is! ExchangeRatesInitial) {
      return;
    }
    await loadRates();
  }

  Future<void> loadRates({
    bool isPullToRefresh = false,
    bool isBaseCurrencyChange = false,
  }) async {
    final isFirstLoad = state is ExchangeRatesInitial;

    if (isFirstLoad) {
      emit(ExchangeRatesState.loading(baseCurrency: _baseCurrency));
    } else if (isPullToRefresh) {
      final current = state;
      if (current is ExchangeRatesSuccess && current.snapshot != null) {
        emit(
          current.copyWith(
            isRefreshing: true,
            isListLoading: false,
            listError: null,
          ),
        );
      }
    } else {
      emit(
        ExchangeRatesState.success(
          baseCurrency: _baseCurrency,
          snapshot: isBaseCurrencyChange ? null : _currentSnapshot(),
          isListLoading: true,
          listError: null,
        ),
      );
    }

    final result = await _getExchangeRatesUseCase(baseCurrency: _baseCurrency);

    result.fold(
      (failure) {
        if (isFirstLoad) {
          emit(
            ExchangeRatesState.error(
              message: failure.message,
              baseCurrency: _baseCurrency,
            ),
          );
        } else {
          emit(
            ExchangeRatesState.success(
              baseCurrency: _baseCurrency,
              snapshot: _currentSnapshot(),
              isListLoading: false,
              listError: failure.message,
            ),
          );
        }
      },
      (snapshot) => emit(
        ExchangeRatesState.success(
          snapshot: snapshot,
          baseCurrency: _baseCurrency,
        ),
      ),
    );
  }

  Future<void> changeBaseCurrency(CurrencyCode currency) async {
    if (currency == _baseCurrency) {
      return;
    }
    _baseCurrency = currency;
    await loadRates(isBaseCurrencyChange: true);
  }

  Future<void> refresh() => loadRates(isPullToRefresh: true);

  Future<void> retry() => loadRates();

  ExchangeRateSnapshot? _currentSnapshot() {
    return switch (state) {
      ExchangeRatesSuccess(:final snapshot) => snapshot,
      _ => null,
    };
  }
}
