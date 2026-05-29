import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversion_history_model.freezed.dart';
part 'conversion_history_model.g.dart';

@freezed
abstract class ConversionHistoryModel with _$ConversionHistoryModel {
  const factory ConversionHistoryModel({
    required String id,
    required String sourceCurrency,
    required String targetCurrency,
    required double sourceAmount,
    required double targetAmount,
    required String timestamp,
  }) = _ConversionHistoryModel;

  factory ConversionHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$ConversionHistoryModelFromJson(json);
}
