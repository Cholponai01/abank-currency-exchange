import 'package:injectable/injectable.dart';

import '../../../../core/utils/typedefs.dart';
import '../repositories/conversion_history_repository.dart';

@injectable
class ClearConversionHistoryUseCase {
  const ClearConversionHistoryUseCase(this._repository);

  final ConversionHistoryRepository _repository;

  ResultFuture<void> call() => _repository.clearHistory();
}
