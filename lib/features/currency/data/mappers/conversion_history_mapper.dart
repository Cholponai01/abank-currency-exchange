import '../../domain/entities/conversion_history_item.dart';
import '../../domain/entities/conversion_result.dart';
import '../../domain/entities/currency_code.dart';
import '../models/conversion_history_model.dart';

abstract final class ConversionHistoryMapper {
  static ConversionHistoryItem toEntity(ConversionHistoryModel model) {
    return ConversionHistoryItem(
      id: model.id,
      sourceCurrency: CurrencyCode.fromCode(model.sourceCurrency),
      targetCurrency: CurrencyCode.fromCode(model.targetCurrency),
      sourceAmount: model.sourceAmount,
      targetAmount: model.targetAmount,
      timestamp: DateTime.parse(model.timestamp),
    );
  }

  static ConversionHistoryModel fromResult(ConversionResult result) {
    return ConversionHistoryModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      sourceCurrency: result.sourceCurrency.code,
      targetCurrency: result.targetCurrency.code,
      sourceAmount: result.sourceAmount,
      targetAmount: result.targetAmount,
      timestamp: DateTime.now().toIso8601String(),
    );
  }
}
