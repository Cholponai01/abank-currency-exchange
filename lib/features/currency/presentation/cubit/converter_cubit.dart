import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/utils/amount_validator.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/currency_code.dart';
import '../../domain/usecases/convert_currency_usecase.dart';
import '../../domain/usecases/save_conversion_history_usecase.dart';
import '../states/converter_state.dart';
import 'history_cubit.dart';

@lazySingleton
class ConverterCubit extends Cubit<ConverterState> {
  ConverterCubit(
    this._convertCurrencyUseCase,
    this._saveConversionHistoryUseCase,
    this._historyCubit,
  ) : super(const ConverterState());

  final ConvertCurrencyUseCase _convertCurrencyUseCase;
  final SaveConversionHistoryUseCase _saveConversionHistoryUseCase;
  final HistoryCubit _historyCubit;

  int _conversionRequestId = 0;

  void onSourceCurrencyChanged(CurrencyCode currency) {
    if (currency == state.sourceCurrency) {
      return;
    }
    emit(
      state.copyWith(
        sourceCurrency: currency,
        convertedAmount: '',
        validationMessage: null,
        errorMessage: null,
      ),
    );
    _convertInstantly();
  }

  void onTargetCurrencyChanged(CurrencyCode currency) {
    if (currency == state.targetCurrency) {
      return;
    }
    emit(
      state.copyWith(
        targetCurrency: currency,
        convertedAmount: '',
        validationMessage: null,
        errorMessage: null,
      ),
    );
    _convertInstantly();
  }

  void onAmountChanged(String value) {
    emit(
      state.copyWith(
        amountInput: value,
        validationMessage: null,
        errorMessage: null,
      ),
    );
    _convertInstantly();
  }

  void swapCurrencies() {
    emit(
      state.copyWith(
        sourceCurrency: state.targetCurrency,
        targetCurrency: state.sourceCurrency,
        convertedAmount: '',
        validationMessage: null,
        errorMessage: null,
      ),
    );
    _convertInstantly();
  }

  Future<void> convert() async {
    await _convertInstantly(saveToHistory: true);
  }

  Future<void> _convertInstantly({bool saveToHistory = false}) async {
    final current = state;

    if (current.amountInput.trim().isEmpty) {
      emit(
        current.copyWith(
          convertedAmount: '',
          isConverting: false,
          validationMessage: null,
          errorMessage: null,
        ),
      );
      return;
    }

    final validation = AmountValidator.validate(current.amountInput);
    if (validation != null) {
      emit(
        current.copyWith(
          convertedAmount: '',
          isConverting: false,
          validationMessage: validation.message,
          errorMessage: null,
        ),
      );
      return;
    }

    final amount = AmountValidator.parse(current.amountInput)!;
    final requestId = ++_conversionRequestId;

    emit(
      current.copyWith(
        isConverting: true,
        validationMessage: null,
        errorMessage: null,
      ),
    );

    final result = await _convertCurrencyUseCase(
      sourceCurrency: current.sourceCurrency,
      targetCurrency: current.targetCurrency,
      amount: amount,
    );

    if (requestId != _conversionRequestId) {
      return;
    }

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            isConverting: false,
            convertedAmount: '',
            errorMessage: failure.message,
          ),
        );
      },
      (conversion) async {
        final formatted = CurrencyFormatter.formatAmount(conversion.targetAmount);
        emit(
          state.copyWith(
            isConverting: false,
            convertedAmount: formatted,
            errorMessage: null,
            lastResult: conversion,
          ),
        );

        if (saveToHistory) {
          await _saveConversionHistoryUseCase(conversion);
          await _historyCubit.refreshHistory();
        }
      },
    );
  }
}
