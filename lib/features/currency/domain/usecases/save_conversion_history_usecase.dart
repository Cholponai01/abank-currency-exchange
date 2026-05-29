import 'package:injectable/injectable.dart';

import '../../../../core/utils/typedefs.dart';
import '../entities/conversion_result.dart';
import '../repositories/conversion_history_repository.dart';

@injectable
class SaveConversionHistoryUseCase {
  const SaveConversionHistoryUseCase(this._repository);

  final ConversionHistoryRepository _repository;

  ResultFuture<void> call(ConversionResult result) {
    return _repository.saveConversion(result);
  }
}
