import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/conversion_history_item.dart';

part 'history_state.freezed.dart';

@freezed
sealed class HistoryState with _$HistoryState {
  const factory HistoryState.initial() = HistoryInitial;

  const factory HistoryState.loading() = HistoryLoading;

  const factory HistoryState.success({
    required List<ConversionHistoryItem> items,
  }) = HistorySuccess;

  const factory HistoryState.error({
    required String message,
  }) = HistoryError;
}
