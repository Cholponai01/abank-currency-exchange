import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/clear_conversion_history_usecase.dart';
import '../../domain/usecases/get_conversion_history_usecase.dart';
import '../states/history_state.dart';

@lazySingleton
class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit(
    this._getConversionHistoryUseCase,
    this._clearConversionHistoryUseCase,
  ) : super(const HistoryState.initial());

  final GetConversionHistoryUseCase _getConversionHistoryUseCase;
  final ClearConversionHistoryUseCase _clearConversionHistoryUseCase;

  Future<void> loadHistoryIfNeeded() async {
    if (state is! HistoryInitial) {
      return;
    }
    await loadHistory();
  }

  /// Reloads history when returning from converter after a new conversion.
  Future<void> refreshHistory() async {
    if (state is HistoryInitial) {
      await loadHistory();
      return;
    }

    final previousItems = switch (state) {
      HistorySuccess(:final items) => items,
      _ => null,
    };

    final result = await _getConversionHistoryUseCase();
    result.fold(
      (failure) {
        if (previousItems != null) {
          emit(HistoryState.success(items: previousItems));
        } else {
          emit(HistoryState.error(message: failure.message));
        }
      },
      (items) => emit(HistoryState.success(items: items)),
    );
  }

  Future<void> loadHistory() async {
    emit(const HistoryState.loading());

    final result = await _getConversionHistoryUseCase();

    result.fold(
      (failure) => emit(HistoryState.error(message: failure.message)),
      (items) => emit(HistoryState.success(items: items)),
    );
  }

  Future<void> clearHistory() async {
    final result = await _clearConversionHistoryUseCase();
    result.fold(
      (failure) => emit(HistoryState.error(message: failure.message)),
      (_) => emit(const HistoryState.success(items: [])),
    );
  }
}
