import 'package:injectable/injectable.dart';

import '../../../../core/utils/typedefs.dart';
import '../entities/conversion_history_item.dart';
import '../repositories/conversion_history_repository.dart';

@injectable
class GetConversionHistoryUseCase {
  const GetConversionHistoryUseCase(this._repository);

  final ConversionHistoryRepository _repository;

  ResultFuture<List<ConversionHistoryItem>> call() => _repository.getHistory();
}
