import '../../../../core/utils/typedefs.dart';
import '../entities/conversion_history_item.dart';
import '../entities/conversion_result.dart';

abstract interface class ConversionHistoryRepository {
  ResultFuture<List<ConversionHistoryItem>> getHistory();

  ResultFuture<void> saveConversion(ConversionResult result);

  ResultFuture<void> clearHistory();
}
